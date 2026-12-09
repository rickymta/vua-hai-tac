<?php
/**
 * Thử module exactivity (docs/activities-events/b3-exactivity.md). Chạy trong vht-logic:
 *   docker exec vht-logic su pirate -s /bin/sh -c "/home/pirate/programs/php/bin/php \
 *     -c /home/pirate/programs/php/lib/php.ini /tmp/exactivity_test.php <uid> <lệnh> ..."
 *
 *   state                        vàng, số vật phẩm HĐ trong túi, t_exactivity (chỉ đọc)
 *   info <type>                  exactivity.exchangeInfo
 *   ex <type> <id> [arg]         exactivity.exchange; arg là số hoặc JSON (vd [1,3,1])
 *   hist                         exactivity.exHistory(2)
 *   give <tpl> <num>             cho vật phẩm vào túi (chỉ khi offline)
 *   bless <lời chúc>             giả lập gửi loa thành công (EnExActivity::onBroadcast, chỉ khi offline)
 *   drop <n>                     rút thử n lần rơi phó bản (không ghi gì)
 *
 * Người chơi online: ex/info/hist chạy bằng asyncExecuteRequest trong luồng lcserver của họ (không ghi SQL
 * trực tiếp), kết quả xem lại bằng state. Offline: gọi lớp ExActivity trực tiếp, in kết quả.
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

function show($r)
{
	if (is_array($r) && isset($r['baginfo']) && is_array($r['baginfo']))
	{
		$r['baginfo'] = count($r['baginfo']) . ' grids';
	}
	echo json_encode($r) . "\n";
}

$proxy = new ServerProxy();
$online = $proxy->checkUser($uid, false);

if ($cmd == 'drop')
{
	$cnt = array();
	for ($i = 0; $i < intval($argv[3]); $i++)
	{
		foreach (ExActivityLogic::copyDrop() as $tpl => $n)
		{
			$cnt[$tpl] = (isset($cnt[$tpl]) ? $cnt[$tpl] : 0) + $n;
		}
	}
	echo json_encode($cnt) . "\n";
	exit;
}

RPCContext::getInstance()->setSession('global.uid', $uid);
if ($cmd == 'state')
{
	$u = q('t_user', array('uname', 'gold_num'), array(array('uid', '=', $uid)));
	echo 'online=' . ($online ? 1 : 0) . ' gold=' . $u[0]['gold_num'] . "\n";
	if (!$online)
	{
		$bag = BagManager::getInstance()->getBag();
		$n = array();
		foreach (array(120026, 120027, 120028, 2500001, 2500002, 2500003, 2500004, 60136, 60137, 60138) as $tpl)
		{
			$n[$tpl] = $bag->getItemNumByTemplateID($tpl);
		}
		echo 'bag=' . json_encode($n) . "\n";
	}
	echo 't_exactivity=' . json_encode(q('t_exactivity', array('type', 'aid', 'day_time', 'day_num', 'total_num'),
		array(array('uid', '=', $uid)))) . "\n";
	exit;
}
if ($cmd == 'give' || $cmd == 'bless')
{
	if ($online)
	{
		die("người chơi đang online: không ghi trực tiếp\n");
	}
	if ($cmd == 'give')
	{
		show(ActivityRewardUtil::giveItems(array(intval($argv[3]) => intval($argv[4]))));
	}
	else
	{
		EnExActivity::onBroadcast($uid, $argv[3]);
		echo "ok\n";
	}
	exit;
}

$arg = isset($argv[5]) ? json_decode($argv[5], true) : null;
$map = array('info' => array('exchangeInfo', array(intval(@$argv[3]))),
	'hist' => array('exHistory', array(2)),
	'ex' => array('exchange', array(intval(@$argv[3]), intval(@$argv[4]), $arg)));
if (!isset($map[$cmd]))
{
	die("unknown cmd\n");
}
list($m, $args) = $map[$cmd];
if ($online)
{
	echo 'online -> async: ' . $proxy->asyncExecuteRequest($uid, 'exactivity.' . $m, $args) . "\n";
	exit;
}
$o = new ExActivity();
show(call_user_func_array(array($o, $m), $args));
