<?php
/**
 * Sinh xmls.txt (zip XML của client) theo lịch ActivityMgr: sửa thuộc tính thời gian / gate / thưởng của
 * các hoạt động trong ActivityRegistryConf, giữ nguyên từng byte nén của mọi mục khác.
 *
 * Chỉ sửa hoạt động đã có cấu hình trong t_activity_cfg (hoặc client['always']); còn lại giữ nguyên XML gốc.
 * Dùng bởi www/activity_xmls.php (nginx vht-web chuyển /T9NuoYa/assets/xmls/xmls.txt tới đó).
 */
class ActivityXml
{
	/** Ngày đã qua dùng để ẩn hoạt động bị tắt. */
	const PAST = 946656000;	// 2000-01-01

	/** Số ngày Thương nhân sinh trước. */
	const OUTLET_DAYS = 60;

	/**
	 * Các mục XML cần thay: tên file => nội dung mới. $read($name) trả nội dung gốc của mục (hoặc null).
	 */
	public static function patches($read, $now = 0)
	{
		if ($now == 0)
		{
			$now = Util::getTime();
		}
		$files = array();
		$get = function ($name) use (&$files, $read)
		{
			if (!isset($files[$name]))
			{
				$files[$name] = call_user_func($read, $name);
			}
			return $files[$name];
		};
		$changed = array();
		foreach (ActivityRegistryConf::$ITEMS as $key => $item)
		{
			if (empty($item['client']) || empty($item['hooked']))
			{
				continue;
			}
			$c = $item['client'];
			if (empty($c['always']) && !ActivityMgr::isOverridden($key))
			{
				continue;
			}
			$cfg = ActivityMgr::get($key);
			$occ = ActivityMgr::occurrenceAt($cfg, $now);
			if ($occ === null)
			{
				$occ = array(self::PAST, self::PAST);
			}
			if (isset($c['file']))
			{
				$xml = $get($c['file']);
				if ($xml === null)
				{
					continue;
				}
				$files[$c['file']] = self::patchRows($xml, $c, $cfg, $occ);
				$changed[$c['file']] = true;
			}
			if (isset($c['gen']))
			{
				foreach (call_user_func(array('ActivityXml', $c['gen']), $get, $cfg, $occ, $now) as $f => $body)
				{
					$files[$f] = $body;
					$changed[$f] = true;
				}
			}
		}
		$ret = array();
		foreach ($changed as $f => $v)
		{
			$ret[$f] = $files[$f];
		}
		return $ret;
	}

	/** Định dạng mốc thời gian theo kiểu của file XML. */
	public static function fmt($ts, $fmt)
	{
		if ($fmt == 'dash')
		{
			return date('Y-m-d-H-i-s', $ts);
		}
		if ($fmt == 'pipe')
		{
			return date('Y|m|d|H|i|s', $ts);
		}
		return date('YmdHis', $ts);
	}

	/** Đọc mốc thời gian theo kiểu của file XML (0 nếu không đọc được). */
	public static function parse($v, $fmt)
	{
		$d = preg_replace('/\D/', '', $v);
		if (strlen($d) != 14)
		{
			return 0;
		}
		$t = strtotime(substr($d, 0, 8) . ' ' . substr($d, 8, 2) . ':' . substr($d, 10, 2) . ':' . substr($d, 12, 2));
		return $t === false ? 0 : $t;
	}

	/** Mốc mở server (gate của client so với mốc này). */
	public static function serverOpen()
	{
		// trang quản trị / activity_xmls.php boot bằng initExtern: chưa nạp cấu hình nhóm (GameConf)
		if (!class_exists('GameConf', false))
		{
			$group = RPCContext::getInstance()->getFramework()->getGroup();
			$f = CONF_ROOT . '/gsc/' . $group . '/index.php';
			if ($group != '' && is_file($f))
			{
				require_once $f;
			}
			if (!class_exists('GameConf', false))
			{
				return 0;
			}
		}
		$t = strtotime(GameConf::SERVER_OPEN_YMD . ' '
			. (defined('GameConf::SERVER_OPEN_TIME') ? implode(':', str_split(GameConf::SERVER_OPEN_TIME, 2)) : '00:00:00'));
		return $t === false ? 0 : $t;
	}

	/** Đặt giá trị thuộc tính $attr trong thẻ $tag (thêm nếu chưa có). */
	public static function setAttr($tag, $attr, $value)
	{
		$value = htmlspecialchars((string)$value, ENT_QUOTES, 'UTF-8');
		$re = '/(\s' . preg_quote($attr, '/') . '\s*=\s*)("[^"]*"|\'[^\']*\')/';
		if (preg_match($re, $tag))
		{
			return preg_replace_callback($re, function ($m) use ($value)
			{
				return $m[1] . '"' . $value . '"';
			}, $tag, 1);
		}
		return preg_replace('/\s*(\/?>)$/', ' ' . $attr . '="' . $value . '"$1', $tag, 1);
	}

	public static function getAttr($tag, $attr)
	{
		if (preg_match('/\s' . preg_quote($attr, '/') . '\s*=\s*"([^"]*)"/', $tag, $m))
		{
			return html_entity_decode($m[1], ENT_QUOTES, 'UTF-8');
		}
		return null;
	}

	/** "id|n,id|n" từ array(id => n). */
	public static function itemsStr($items)
	{
		$out = array();
		foreach ($items as $id => $n)
		{
			$out[] = intval($id) . '|' . intval($n);
		}
		return implode(',', $out);
	}

	/** Sửa các dòng <tag ...> của một file XML theo cấu hình. */
	public static function patchRows($xml, $c, $cfg, $occ)
	{
		$fmt = isset($c['fmt']) ? $c['fmt'] : 'ymdhis';
		$rows = isset($c['rows']) ? $c['rows'] : 'all';
		$types = null;
		if (strpos($rows, 'type:') === 0)
		{
			$types = explode(',', substr($rows, 5));
		}
		$open = self::serverOpen();
		$first = true;
		$re = '/<' . preg_quote($c['tag'], '/') . '\b[^>]*>/';
		// 'last': chỉ sửa dòng cuối (turntable.xml: client bản mới duyệt từ cuối lên)
		$total = $rows == 'last' ? preg_match_all($re, $xml, $tmp) : 0;
		$idx = 0;
		return preg_replace_callback($re,
			function ($m) use ($c, $cfg, $occ, $fmt, $rows, $types, $open, &$first, $total, &$idx)
			{
				$tag = $m[0];
				$idx++;
				if ($rows == 'first' && !$first)
				{
					return $tag;
				}
				if ($rows == 'last' && $idx != $total)
				{
					return $tag;
				}
				$first = false;

				if ($types !== null && !in_array(ActivityXml::getAttr($tag, 'type'), $types))
				{
					return $tag;
				}
				if (isset($c['start']))
				{
					$tag = ActivityXml::setAttr($tag, $c['start'], ActivityXml::fmt($occ[0], $fmt));
				}
				if (isset($c['start2']))
				{
					$tag = ActivityXml::setAttr($tag, $c['start2'], ActivityXml::fmt($occ[0], $fmt));
				}
				if (isset($c['end']))
				{
					$tag = ActivityXml::setAttr($tag, $c['end'], ActivityXml::fmt($occ[1], $fmt));
				}
				if (isset($c['gate']))
				{
					if (!empty($c['gate_end']))
					{
						$gate = $occ[1];
					}
					else
					{
						// client chỉ hiện nút khi ngày mở server <= gate: nâng gate lên nếu đang chặn
						$gate = max(ActivityXml::parse((string)ActivityXml::getAttr($tag, $c['gate']), $fmt), $open);
					}
					$tag = ActivityXml::setAttr($tag, $c['gate'], ActivityXml::fmt($gate, $fmt));
				}
				if (isset($c['timeinfo']))
				{
					$tag = ActivityXml::setAttr($tag, $c['timeinfo'],
						date('Y/n/j H:i', $occ[0]) . '-' . date('Y/n/j H:i', $occ[1]));
				}
				if (isset($c['attrs']))
				{
					foreach ($c['attrs'] as $key => $attr)
					{
						if (!isset($cfg[$key]))
						{
							continue;
						}
						$v = is_array($cfg[$key]) ? ActivityXml::itemsStr($cfg[$key]) : $cfg[$key];
						$tag = ActivityXml::setAttr($tag, $attr, $v);
					}
				}
				return $tag;
			}, $xml);
	}

	// ---------------- bộ sinh riêng ----------------

	/** Thương nhân: mỗi ngày một nút 10:00 -> 10:00 kể từ đầu kỳ, bộ hàng xoay vòng 7 bộ (giống OutletLogic). */
	public static function outletSchedule($get, $cfg, $occ, $now)
	{
		$start = $occ[0];
		$lines = array('<root>');
		if ($occ[0] != self::PAST)
		{
			$levels = implode('|', OutletConf::$LEVELS);
			$total = max(1, intval(ceil(($occ[1] - $start) / 86400)));
			$today = max(1, intval(floor(($now - $start) / 86400)) + 1);
			// Client tra dòng theo areaId ("đầu tuần,cuối tuần") để lấy giờ mở/đóng của đợt 7 ngày,
			// nên phải có đủ cả tuần chứa hôm qua và tuần chứa ngày cuối, không thì cửa sổ trống.
			$from = intval(floor((max(1, $today - 1) - 1) / 7)) * 7 + 1;
			$to = min($total, intval(floor(($today + self::OUTLET_DAYS - 1) / 7)) * 7 + 7);

			for ($i = $from; $i <= $to; $i++)
			{
				$st = $start + ($i - 1) * 86400;
				$wk = intval(floor(($i - 1) / 7)) * 7 + 1;
				$set = OutletConf::$SETS[($i - 1) % count(OutletConf::$SETS)];
				$lg = array();
				foreach ($set as $ids)
				{
					$lg[] = implode('|', $ids);
				}
				$lines[] = sprintf('  <discount_activity id="%d" startTime="%s" closeTime="%s" serverTime="%s" photo="" '
					. 'describe="" goodsId="" areaId="%d,%d" level="%s" levelGoods="%s"/>', $i, date('YmdHis', $st),
					date('YmdHis', min($st + 86400, $occ[1])), date('YmdHis', $start), $wk, min($wk + 6, $total),
					$levels, implode(',', $lg));
			}
		}
		$lines[] = '</root>';
		return array('discount_activity.xml' => implode("\n", $lines) . "\n");
	}

	/** Wanted: bảng thưởng xếp hạng bounty_reward.xml theo cfg['rewards'] (nếu có). */
	public static function bountyRewards($get, $cfg, $occ, $now)
	{
		if (empty($cfg['rewards']) || !is_array($cfg['rewards']))
		{
			return array();
		}
		$lines = array('<root>');
		foreach (array_values($cfg['rewards']) as $i => $t)
		{
			$lines[] = sprintf('  <bounty_reward id="%d" rank_top="%d" rank_bottom="%d" reward="%s"/>', $i + 1,
				$t['top'], $t['bottom'], self::itemsStr($t['items']));
		}
		$lines[] = '</root>';
		return array('bounty_reward.xml' => implode("\n", $lines) . "\n");
	}

	/** Phúc lợi Lễ tết: prize_N = gói thưởng ngày N theo cfg['rewards'] (nếu có). */
	public static function sprfestRewards($get, $cfg, $occ, $now)
	{
		if (empty($cfg['rewards']) || !is_array($cfg['rewards']))
		{
			return array();
		}
		$xml = call_user_func($get, 'festival_reward.xml');
		if ($xml === null)
		{
			return array();
		}
		$xml = preg_replace_callback('/<festival_reward\b[^>]*>/', function ($m) use ($cfg)
		{
			$tag = $m[0];
			foreach ($cfg['rewards'] as $day => $lib)
			{
				if (intval($lib) > 0)
				{
					$tag = ActivityXml::setAttr($tag, 'prize_' . intval($day), intval($lib));
				}
			}
			return $tag;
		}, $xml);
		return array('festival_reward.xml' => $xml);
	}

	// ---------------- zip ----------------

	/** Đọc các mục của zip (không có data descriptor): name => array(header info). */
	public static function zipEntries($raw)
	{
		$eocd = strrpos($raw, "PK\x05\x06");
		if ($eocd === false)
		{
			throw new Exception('xmls: no EOCD');
		}
		$e = unpack('vdisk/vcdisk/vn1/vn/Vsize/Voff', substr($raw, $eocd + 4, 16));
		$p = $e['off'];
		$ret = array();
		for ($i = 0; $i < $e['n']; $i++)
		{
			$h = unpack('Vsig/vmade/vver/vflag/vmeth/vmt/vmd/Vcrc/Vcsz/Vusz/vnlen/velen/vclen/vdisk/viattr/Vxattr/Voff',
				substr($raw, $p, 46));
			if ($h['sig'] != 0x02014b50)
			{
				throw new Exception('xmls: bad central header');
			}
			$h['name'] = substr($raw, $p + 46, $h['nlen']);
			$p += 46 + $h['nlen'] + $h['elen'] + $h['clen'];
			$ret[$h['name']] = $h;
		}
		return $ret;
	}

	/** Nội dung giải nén của một mục. */
	public static function zipRead($raw, $h)
	{
		$l = unpack('Vsig/vver/vflag/vmeth/vmt/vmd/Vcrc/Vcsz/Vusz/vnlen/velen', substr($raw, $h['off'], 30));
		$data = substr($raw, $h['off'] + 30 + $l['nlen'] + $l['elen'], $h['csz']);
		return $h['meth'] == 8 ? gzinflate($data) : $data;
	}

	/** Zip mới: các mục trong $repl được nén lại, mục khác chép nguyên byte. */
	public static function zipReplace($raw, $entries, $repl)
	{
		$out = '';
		$central = '';
		foreach ($entries as $name => $h)
		{
			$l = unpack('Vsig/vver/vflag/vmeth/vmt/vmd/Vcrc/Vcsz/Vusz/vnlen/velen', substr($raw, $h['off'], 30));
			$nameExtra = substr($raw, $h['off'] + 30, $l['nlen'] + $l['elen']);
			$data = substr($raw, $h['off'] + 30 + $l['nlen'] + $l['elen'], $h['csz']);
			$meth = $h['meth'];
			$crc = $h['crc'];
			$csz = $h['csz'];
			$usz = $h['usz'];
			if (isset($repl[$name]))
			{
				$body = $repl[$name];
				$data = gzdeflate($body, 9);
				$meth = 8;
				$crc = crc32($body);
				$csz = strlen($data);
				$usz = strlen($body);
			}
			$off = strlen($out);
			$out .= pack('VvvvvvVVVvv', 0x04034b50, $l['ver'], $l['flag'] & ~8, $meth, $l['mt'], $l['md'], $crc, $csz,
				$usz, $l['nlen'], $l['elen']) . $nameExtra . $data;
			$central .= pack('VvvvvvvVVVvvvvvVV', 0x02014b50, $h['made'], $h['ver'], $h['flag'] & ~8, $meth, $h['mt'],
				$h['md'], $crc, $csz, $usz, strlen($name), 0, 0, 0, 0, $h['xattr'], $off) . $name;
		}
		$cdOff = strlen($out);
		$n = count($entries);
		return $out . $central . pack('VvvvvVVv', 0x06054b50, 0, 0, $n, $n, strlen($central), $cdOff, 0);
	}

	/**
	 * xmls.txt đã sửa theo lịch hiện tại. $raw = bản gốc. Trả về bản gốc nếu không có gì cần sửa.
	 */
	public static function build($raw, $now = 0)
	{
		$entries = self::zipEntries($raw);
		$read = function ($name) use ($raw, $entries)
		{
			return isset($entries[$name]) ? ActivityXml::zipRead($raw, $entries[$name]) : null;
		};
		$repl = self::patches($read, $now);
		foreach (array_keys($repl) as $name)
		{
			if (!isset($entries[$name]))
			{
				unset($repl[$name]);
			}
		}
		return empty($repl) ? $raw : self::zipReplace($raw, $entries, $repl);
	}
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
