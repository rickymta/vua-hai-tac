<?php
/**
 * Thử module turntable (docs/activities-events/b3-turntable.md).
 *
 *   php turntable_test.php <uid> state                  lượt đã dùng, vòng, vàng / Beri, hũ Beri (chỉ đọc)
 *   php turntable_test.php <uid> setlevel <level>       vhtadmin.setLevel main_hero (qua luồng người chơi)
 *   php turntable_test.php <uid> info|pond              turntable.getInfo / getBellyPond
 *   php turntable_test.php <uid> refresh <type>         turntable.refresh
 *   php turntable_test.php <uid> roll <type> <num>      turntable.roll
 *   php turntable_test.php <uid> sim <type> <n>         quay thử n lần trên vòng hiện tại, không ghi gì (thống kê)
 *
 * Người chơi online: lệnh ghi chạy bằng asyncExecuteRequest trong luồng lcserver của họ (không ghi SQL trực tiếp),
 * kết quả xem lại bằng state. Offline: gọi lớp Turntable trực tiếp, in kết quả.
 */
require '/home/pirate/admin/lib/Rpcfw.php';
Rpcfw::boot();
$uid = intval($argv[1]);
$cmd = $argv[2];

function q($table, $fields, $where)
{
	$data = new CData();
	$data->select($fields)->from($table);
	foreach ($where as $w) $data->where($w);
	$r = $data->noCache()->query();
	return is_array($r) ? $r : array();
}

$proxy = new ServerProxy();
$online = $proxy->checkUser($uid, false);

if ($cmd == 'state')
{
	$u = q('t_user', array('uname', 'vip', 'gold_num', 'belly_num', 'master_hid'), array(array('uid', '=', $uid)));
	$h = q('t_hero', array('level'), array(array('hid', '=', $u[0]['master_hid'])));
	echo 'online=' . ($online ? 1 : 0) . ' level=' . $h[0]['level'] . ' vip=' . $u[0]['vip'] . ' gold=' . $u[0]['gold_num']
		. ' belly=' . $u[0]['belly_num'] . "\n";
	$t = q('t_turntable', array('aid', 'day', 'free_roll', 'free_refresh', 'gold_roll', 'gold_refresh', 'last_prior',
		'last_minor', 'va_wheel', 'update_time'), array(array('uid', '=', $uid)));
	echo 't_turntable=' . json_encode($t) . "\n";
	echo 't_turntable_pond=' . json_encode(q('t_turntable_pond', array('aid', 'belly', 'va_winners'), array(array('aid', '>', 0)))) . "\n";
	exit;
}
if ($cmd == 'sim')
{
	$t = q('t_turntable', array('va_wheel'), array(array('uid', '=', $uid)));
	$type = intval($argv[3]);
	$wheel = $t[0]['va_wheel'][$type];
	$cnt = array();
	for ($i = 0; $i < intval($argv[4]); $i++)
	{
		$id = TurntableLogic::pickWin($type, $wheel);
		$cnt[$id] = (isset($cnt[$id]) ? $cnt[$id] : 0) + 1;
	}
	arsort($cnt);
	echo json_encode($cnt) . "\n";
	exit;
}
if ($cmd == 'setlevel')
{
	echo $proxy->asyncExecuteRequest($uid, 'vhtadmin.setLevel', array($uid, 'main_hero', intval($argv[3]))) . "\n";
	exit;
}

$map = array('info' => array('getInfo', array()), 'pond' => array('getBellyPond', array()),
	'refresh' => array('refresh', array(intval(@$argv[3]))),
	'roll' => array('roll', array(intval(@$argv[3]), intval(@$argv[4]))));
if (!isset($map[$cmd]))
{
	die("unknown cmd\n");
}
list($m, $args) = $map[$cmd];
if ($online)
{
	echo 'online -> async: ' . $proxy->asyncExecuteRequest($uid, 'turntable.' . $m, $args) . "\n";
	exit;
}
RPCContext::getInstance()->setSession('global.uid', $uid);
$o = new Turntable();
echo 'gold_before=' . EnUser::getUserObj($uid)->getGold() . ' ';
$r = call_user_func_array(array($o, $m), $args);
if (is_array($r) && isset($r['baginfo']))
{
	$r['baginfo'] = count($r['baginfo']) . ' grids';
}
echo json_encode($r) . "\n";
