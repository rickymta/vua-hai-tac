<?php
/**
 * Đại tác chiến NV (task_activity.xml / task_activity_info.xml).
 *
 * Nhiệm vụ ngày N mở lúc 4h ngày (start + N-1). Làm lần lượt: chỉ nhiệm vụ đang làm (cur_day) được
 * tính tiến độ, và chỉ khi ngày của nó đã mở. Đủ số lần thì xong (finished[N] = 0, chờ lĩnh) và
 * chuyển sang nhiệm vụ sau. finished[N] = 1: đã lĩnh. Có thể trả vàng (gold_cost) để xong ngay.
 */
class TaskFightLogic
{
	/** Thời điểm mở của nhiệm vụ ngày $day (giống client: ngày bắt đầu + day-1, lúc 4h). */
	public static function dayOpenTime($start, $day)
	{
		return mktime(4, 0, 0, intval(date('n', $start)), intval(date('j', $start)) + $day - 1,
			intval(date('Y', $start)));
	}

	private static function load($uid, $win)
	{
		$row = TaskFightDao::get($uid);
		if (empty($row) || intval($row['aid']) != $win['aid'])
		{
			$row = array('aid' => $win['aid'], 'cur_day' => 1, 'cur_times' => 0, 'va_finished' => array());
		}
		if (!is_array($row['va_finished']))
		{
			$row['va_finished'] = array();
		}
		return $row;
	}

	private static function save($uid, $row)
	{
		TaskFightDao::save($uid, array(
			'aid' => $row['aid'], 'cur_day' => $row['cur_day'], 'cur_times' => $row['cur_times'],
			'va_finished' => $row['va_finished'], 'update_time' => Util::getTime()));
	}

	private static function out($row)
	{
		return array('curTaskDay' => intval($row['cur_day']), 'curTaskTimes' => intval($row['cur_times']),
			'finished' => $row['va_finished']);
	}

	/** Đánh dấu nhiệm vụ hiện tại đã xong và chuyển sang nhiệm vụ sau. */
	private static function complete(&$row)
	{
		$row['va_finished'][intval($row['cur_day'])] = 0;
		$row['cur_day'] = intval($row['cur_day']) + 1;
		$row['cur_times'] = 0;
	}

	private static function taskOfDay($cfg, $day)
	{
		if ($day < 1 || $day > count($cfg['tasks']))
		{
			return null;
		}
		$tid = intval($cfg['tasks'][$day - 1]);
		if (!isset(TaskFightConf::$TASKS[$tid]))
		{
			return null;
		}
		$t = TaskFightConf::$TASKS[$tid];
		$t['id'] = $tid;
		$t['times'] = intval($cfg['tasks_times'][$day - 1]);
		return $t;
	}

	public static function getInfo($uid)
	{
		$win = ActivityMgr::window('taskfight');
		if ($win === null)
		{
			return array('curTaskDay' => 0, 'curTaskTimes' => 0, 'finished' => array());
		}
		return self::out(self::load($uid, $win));
	}

	/** Hook: một hành động của người chơi. */
	public static function onAction($uid, $action, $num)
	{
		$win = ActivityMgr::window('taskfight');
		if ($win === null)
		{
			return;
		}
		$cfg = ActivityMgr::get('taskfight');
		$row = self::load($uid, $win);
		$day = intval($row['cur_day']);
		$t = self::taskOfDay($cfg, $day);
		if ($t === null || $t['type'] != $action)
		{
			return;
		}
		if (Util::getTime() < self::dayOpenTime($win['start'], $day))
		{
			return;
		}
		$row['cur_times'] = intval($row['cur_times']) + $num;
		if ($row['cur_times'] >= $t['times'])
		{
			self::complete($row);
			Logger::info('taskfight: day %d done', $day);
		}
		self::save($uid, $row);
	}

	public static function reward($uid, $day)
	{
		$day = intval($day);
		$win = ActivityMgr::window('taskfight');
		if ($win === null)
		{
			return 'err';
		}
		$cfg = ActivityMgr::get('taskfight');
		$row = self::load($uid, $win);
		$t = self::taskOfDay($cfg, $day);
		if ($t === null || !isset($row['va_finished'][$day]) || intval($row['va_finished'][$day]) != 0)
		{
			Logger::warning('taskfight reward: day %d not claimable', $day);
			return 'err';
		}
		$user = EnUser::getUserObj($uid);
		$grid = array();
		switch ($t['reward'])
		{
			case 1:
				$user->addBelly($t['belly']);
				break;
			case 2:
				$user->addExperience($t['experience']);
				break;
			case 3:
				$user->addGold($t['gold']);
				break;
			default:
				$grid = ActivityRewardUtil::giveItems($t['item']);
				if ($grid === false)
				{
					return 'err';
				}
		}
		$user->update();
		$row['va_finished'][$day] = 1;
		self::save($uid, $row);
		Logger::info('taskfight reward: day %d task %d', $day, $t['id']);
		return array('ret' => 'ok', 'baginfo' => $grid);
	}

	public static function finishByGold($uid, $day)
	{
		$day = intval($day);
		$win = ActivityMgr::window('taskfight');
		if ($win === null)
		{
			return 'err';
		}
		$cfg = ActivityMgr::get('taskfight');
		$row = self::load($uid, $win);
		$t = self::taskOfDay($cfg, $day);
		if ($t === null || $day != intval($row['cur_day'])
			|| Util::getTime() < self::dayOpenTime($win['start'], $day))
		{
			Logger::warning('taskfight finishByGold: day %d is not the current open task (cur %d)',
				$day, $row['cur_day']);
			return 'err';
		}
		$user = EnUser::getUserObj($uid);
		if (!$user->subGold($t['gold_cost']))
		{
			Logger::warning('taskfight finishByGold: not enough gold, need:%d', $t['gold_cost']);
			return 'err';
		}
		$user->update();
		// subGold có thể đã gọi hook tiêu vàng và lưu tiến độ: đọc lại trước khi ghi.
		$row = self::load($uid, $win);
		if (intval($row['cur_day']) == $day)
		{
			self::complete($row);
			self::save($uid, $row);
		}
		Logger::info('taskfight finishByGold: day %d cost %d', $day, $t['gold_cost']);
		return self::out($row);
	}
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
