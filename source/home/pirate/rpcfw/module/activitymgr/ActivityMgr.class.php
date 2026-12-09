<?php
/**
 * Lịch dùng chung của mọi hoạt động / event (docs/superpowers/specs/2026-12-07-activity-manager-design.md).
 *
 * Cấu hình một hoạt động = mặc định (ActivityRegistryConf: 'start'/'end' và các khoá khác; ActivityMgrConf::$DEFAULTS)
 * + ghi đè trong bảng t_activity_cfg (trang quản trị ghi qua save()). Chưa có dòng trong bảng thì hành vi y như cũ.
 *
 * Cấu hình: enabled, start, end (YmdHis hoặc timestamp), cycle (none|weekly|monthly), duration (giây mỗi kỳ),
 * until (ngừng lặp sau mốc này), rewards (tuỳ hoạt động).
 *
 * window() trả về kỳ đang diễn ra array('start','end','aid') hoặc null (tắt / ngoài giờ). aid = giây bắt đầu kỳ,
 * dùng làm khoá kỳ cho dữ liệu người chơi.
 */
class ActivityMgr
{
	const TBL = 't_activity_cfg';
	const TBL_SETTLE = 't_activity_settle';

	/** Giá trị ghi đè đọc từ DB, nạp một lần mỗi request. */
	private static $over = null;

	/** Bỏ bộ nhớ đệm (sau khi lưu, hoặc trong test). */
	public static function clearCache()
	{
		self::$over = null;
	}

	/** name => array('cfg' => array, 'version' => int, 'update_time' => int, 'update_by' => string) */
	public static function overrides()
	{
		if (self::$over !== null)
		{
			return self::$over;
		}
		self::$over = array();
		try
		{
			$data = new CData();
			$rows = $data->select(array('name', 'va_cfg', 'version', 'update_time', 'update_by'))
				->from(self::TBL)->where('name', '!==', '')->query();
			foreach ($rows as $r)
			{
				// dòng có cfg rỗng = đã "khôi phục mặc định" (dataproxy không cho DELETE)
				if (!is_array($r['va_cfg']) || empty($r['va_cfg']))
				{
					continue;
				}
				self::$over[$r['name']] = array('cfg' => is_array($r['va_cfg']) ? $r['va_cfg'] : array(),
					'version' => intval($r['version']), 'update_time' => intval($r['update_time']),
					'update_by' => $r['update_by']);
			}
		}
		catch (Exception $e)
		{
			Logger::warning('activitymgr: cannot read %s: %s', self::TBL, $e->getMessage());
		}
		return self::$over;
	}

	/** Mặc định của hoạt động (không có ghi đè). */
	public static function defaults($name)
	{
		$cfg = array('enabled' => true, 'cycle' => 'none');
		if (isset(ActivityRegistryConf::$ITEMS[$name]))
		{
			foreach (array('start', 'end') as $k)
			{
				if (isset(ActivityRegistryConf::$ITEMS[$name][$k]))
				{
					$cfg[$k] = ActivityRegistryConf::$ITEMS[$name][$k];
				}
			}
		}
		if (isset(ActivityMgrConf::$DEFAULTS[$name]))
		{
			foreach (ActivityMgrConf::$DEFAULTS[$name] as $k => $v)
			{
				$cfg[$k] = $v;
			}
		}
		return $cfg;
	}

	/** Cấu hình đã gộp của một hoạt động. */
	public static function get($name)
	{
		$cfg = self::defaults($name);
		$over = self::overrides();
		if (isset($over[$name]))
		{
			foreach ($over[$name]['cfg'] as $k => $v)
			{
				$cfg[$k] = $v;
			}
		}
		return $cfg;
	}

	/** Có cấu hình ghi đè trong DB không. */
	public static function isOverridden($name)
	{
		$over = self::overrides();
		return isset($over[$name]);
	}

	/** 'YmdHis' / 'Y-m-d H:i:s' / số giây -> timestamp (0 nếu rỗng). */
	public static function toTime($v)
	{
		if ($v === null || $v === '' || $v === false)
		{
			return 0;
		}
		// Số tối đa 11 chữ số = timestamp; số dài hơn (btstore lưu YmdHis dạng int) = chuỗi ngày.
		if (is_numeric($v) && strlen((string)$v) <= 11)
		{
			return intval($v);
		}
		$t = strtotime((string)$v);
		return $t === false ? 0 : $t;
	}

	/**
	 * Kỳ đang diễn ra của hoạt động $name, hoặc null.
	 * $defStart/$defEnd: mốc mặc định của module (dùng khi registry/DB không đặt start/end).
	 */
	public static function window($name, $defStart = null, $defEnd = null, $now = 0)
	{
		if ($now == 0)
		{
			$now = Util::getTime();
		}
		$cfg = self::get($name);
		if ($defStart !== null && !self::hasOwn($name, 'start'))
		{
			$cfg['start'] = $defStart;
		}
		if ($defEnd !== null && !self::hasOwn($name, 'end'))
		{
			$cfg['end'] = $defEnd;
		}
		$occ = self::occurrenceAt($cfg, $now);
		if ($occ === null || $now < $occ[0] || $now > $occ[1])
		{
			return null;
		}
		return array('start' => $occ[0], 'end' => $occ[1], 'aid' => $occ[0]);
	}

	/** true nếu khoá $k do DB đặt (ghi đè), để mốc của DB thắng mốc truyền vào. */
	private static function hasOwn($name, $k)
	{
		$over = self::overrides();
		return isset($over[$name]['cfg'][$k]) && $over[$name]['cfg'][$k] !== '';
	}

	public static function isOpen($name, $defStart = null, $defEnd = null, $now = 0)
	{
		return self::window($name, $defStart, $defEnd, $now) !== null;
	}

	/**
	 * Kỳ chứa $now, hoặc kỳ sắp tới gần nhất nếu đang ở giữa hai kỳ (để client hiện lịch); null nếu tắt
	 * hoặc không còn kỳ nào.
	 * @return array(start, end) | null
	 */
	public static function occurrenceAt($cfg, $now)
	{
		if (empty($cfg['enabled']))
		{
			return null;
		}
		$first = self::toTime(isset($cfg['start']) ? $cfg['start'] : 0);
		$end = self::toTime(isset($cfg['end']) ? $cfg['end'] : 0);
		$cycle = isset($cfg['cycle']) ? $cfg['cycle'] : 'none';
		if ($cycle != 'weekly' && $cycle != 'monthly')
		{
			if ($end > 0 && $now > $end)
			{
				return null;
			}
			return array($first, $end > 0 ? $end : 4102415999);
		}
		$duration = isset($cfg['duration']) ? intval($cfg['duration']) : 0;
		if ($duration <= 0)
		{
			$duration = $end > $first ? $end - $first : 86400;
		}
		$until = self::toTime(isset($cfg['until']) ? $cfg['until'] : 0);
		$k = self::periodIndex($cycle, $first, $now);
		for ($i = max(0, $k); $i <= max(0, $k) + 1; $i++)
		{
			$s = self::periodStart($cycle, $first, $i);
			if ($until > 0 && $s > $until)
			{
				return null;
			}
			if ($now <= $s + $duration)
			{
				return array($s, $s + $duration);
			}
		}
		return null;
	}

	/** Số thứ tự kỳ (0..) có thời điểm bắt đầu <= $now (âm nếu $now trước kỳ đầu). */
	private static function periodIndex($cycle, $first, $now)
	{
		if ($now < $first)
		{
			return -1;
		}
		if ($cycle == 'weekly')
		{
			$k = intval(floor(($now - $first) / (7 * 86400)));
		}
		else
		{
			$k = (intval(date('Y', $now)) - intval(date('Y', $first))) * 12
				+ intval(date('n', $now)) - intval(date('n', $first));
		}
		while ($k > 0 && self::periodStart($cycle, $first, $k) > $now)
		{
			$k--;
		}
		return $k;
	}

	/** Mốc bắt đầu kỳ thứ $i. Tháng thiếu ngày (vd 31) thì lấy ngày cuối tháng. */
	public static function periodStart($cycle, $first, $i)
	{
		if ($cycle == 'weekly')
		{
			return strtotime('+' . (7 * $i) . ' days', $first);
		}
		$y = intval(date('Y', $first));
		$m = intval(date('n', $first)) + $i;
		$y += intval(floor(($m - 1) / 12));
		$m = (($m - 1) % 12) + 1;
		$d = min(intval(date('j', $first)), intval(date('t', mktime(0, 0, 0, $m, 1, $y))));
		return mktime(intval(date('G', $first)), intval(date('i', $first)), intval(date('s', $first)), $m, $d, $y);
	}

	/** Kỳ đã kết thúc gần nhất (để chốt thưởng): array(start, end) | null. */
	public static function lastEnded($name, $now = 0)
	{
		if ($now == 0)
		{
			$now = Util::getTime();
		}
		$cfg = self::get($name);
		$first = self::toTime(isset($cfg['start']) ? $cfg['start'] : 0);
		$cycle = isset($cfg['cycle']) ? $cfg['cycle'] : 'none';
		if ($cycle != 'weekly' && $cycle != 'monthly')
		{
			$end = self::toTime(isset($cfg['end']) ? $cfg['end'] : 0);
			return ($end > 0 && $end < $now) ? array($first, $end) : null;
		}
		$duration = isset($cfg['duration']) ? intval($cfg['duration']) : 0;
		if ($duration <= 0)
		{
			return null;
		}
		$until = self::toTime(isset($cfg['until']) ? $cfg['until'] : 0);
		for ($i = self::periodIndex($cycle, $first, $now); $i >= 0; $i--)
		{
			$s = self::periodStart($cycle, $first, $i);
			if (($until == 0 || $s <= $until) && $s + $duration < $now)
			{
				return array($s, $s + $duration);
			}
		}
		return null;
	}

	/** Phần thưởng: giá trị ghi đè 'rewards' trong DB, hoặc $default. */
	public static function rewards($name, $default = null)
	{
		$cfg = self::get($name);
		return isset($cfg['rewards']) && $cfg['rewards'] !== null && $cfg['rewards'] !== array()
			? $cfg['rewards'] : $default;
	}

	/**
	 * Chốt kỳ lười: nếu kỳ đã kết thúc gần nhất của $name chưa chốt thì đánh dấu đã chốt (chỉ một request
	 * thắng nhờ khoá duy nhất) và gọi $fn(aid). Trả về aid đã chốt hoặc 0.
	 */
	public static function settleDue($name, $fn, $now = 0)
	{
		$last = self::lastEnded($name, $now);
		if ($last === null)
		{
			return 0;
		}
		return self::settle($name, $last[0], $fn);
	}

	/** Chốt kỳ $aid của $name (một lần duy nhất). */
	public static function settle($name, $aid, $fn)
	{
		$data = new CData();
		$ret = $data->insertIgnore(self::TBL_SETTLE)
			->values(array('name' => $name, 'aid' => intval($aid), 'settle_time' => Util::getTime()))->query();
		if (!isset($ret['affected_rows']) || $ret['affected_rows'] == 0)
		{
			return 0;
		}
		call_user_func($fn, intval($aid));
		Logger::info('activitymgr: settled %s aid:%d', $name, $aid);
		return intval($aid);
	}

	/** Các kỳ đã chốt của $name: aid => settle_time. */
	public static function settled($name)
	{
		$data = new CData();
		$rows = $data->select(array('aid', 'settle_time'))->from(self::TBL_SETTLE)
			->where('name', '==', $name)->query();
		$ret = array();
		foreach ($rows as $r)
		{
			$ret[intval($r['aid'])] = intval($r['settle_time']);
		}
		return $ret;
	}

	/** Lưu cấu hình ghi đè (gọi từ trang quản trị). $cfg = toàn bộ giá trị ghi đè. */
	public static function save($name, $cfg, $by = '')
	{
		$version = 1;
		$data = new CData();
		$rows = $data->select(array('version'))->from(self::TBL)->where('name', '==', $name)->query();
		if (!empty($rows))
		{
			$version = intval($rows[0]['version']) + 1;
		}
		$data = new CData();
		$data->insertOrUpdate(self::TBL)->values(array('name' => $name, 'va_cfg' => $cfg,
			'version' => $version, 'update_time' => Util::getTime(), 'update_by' => (string)$by))->query();
		self::clearCache();
		return $version;
	}

	/** Xoá ghi đè, trở về mặc định (ghi cfg rỗng: dataproxy không cho DELETE). */
	public static function reset($name, $by = '')
	{
		return self::save($name, array(), $by);
	}

	/** Số lần qua mốc 4 giờ sáng từ $from tới $now (0 = cùng ngày game). */
	public static function dayIndex($from, $now = 0)
	{
		if ($now == 0)
		{
			$now = Util::getTime();
		}
		$off = FrameworkConfig::FOUR_HOURS_SECOND;
		$a = strtotime(date('Y-m-d', $from - $off));
		$b = strtotime(date('Y-m-d', $now - $off));
		return intval(round(($b - $a) / 86400));
	}
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
