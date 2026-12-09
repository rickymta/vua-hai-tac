<?php
/**
 * Thử module scratchcard / lottery bằng CLI trên nhân vật OFFLINE (tự từ chối nếu đang online).
 *
 *   php scratch_cli.php <uid> items                     kiểm tra mọi vật phẩm trong conf có trong ITEMS
 *   php scratch_cli.php <uid> <module.method> [args...] gọi như client, in kết quả JSON
 *   php scratch_cli.php <uid> amf <module.method> [args] in byte đầu của bản mã AMF các trường kết quả
 */
require '/home/pirate/admin/lib/Rpcfw.php';
Rpcfw::boot();
$uid = intval($argv[1]);
$cmd = $argv[2];

if ($cmd == 'items')
{
	$ids = array();
	foreach (ScratchCardConf::$ROUNDS as $r) { $ids[$r['item']] = 'scratch card'; }
	foreach (ScratchCardConf::$REWARDS as $id => $r) { $ids[$r['item']] = 'Scratch_reward ' . $id; }
	foreach (LotteryConf::$ROUNDS as $r)
	{
		foreach (array_merge($r['prize'], $r['show']) as $p) { if ($p[0] > 0) $ids[$p[0]] = 'guaguale'; }
	}
	foreach (LotteryConf::$SHOP as $id => $s) { $ids[$s['item']] = 'guaguale_shop ' . $id; }
	$items = btstore_get()->ITEMS;
	$bad = 0;
	foreach ($ids as $id => $from)
	{
		if (!isset($items[$id])) { echo "MISSING $id ($from)\n"; $bad++; }
	}
	echo count($ids) . " items, missing $bad\n";
	exit;
}

$proxy = new ServerProxy();
if ($proxy->checkUser($uid, false)) { echo "uid $uid online, refuse\n"; exit(1); }
RPCContext::getInstance()->setSession('global.uid', $uid);

$amf = false;
if ($cmd == 'amf') { $amf = true; $cmd = $argv[3]; $args = array_slice($argv, 4); }
else { $args = array_slice($argv, 3); }
list($mod, $method) = explode('.', $cmd);
$cls = array('scratchcard' => 'ScratchCard', 'lottery' => 'Lottery', 'exchangeshop' => 'ExchangeShop');
$obj = new $cls[$mod]();
$t0 = microtime(true);
printf("gold before=%d
", EnUser::getUserObj($uid)->getGold());
$ret = call_user_func_array(array($obj, $method), $args);
if ($amf)
{
	foreach ((array)$ret as $k => $v)
	{
		$e = amf_encode($v, 1);
		echo $k . ': marker 0x' . bin2hex(substr($e, 0, 1)) . "\n";
	}
}
echo json_encode($ret) . "\n";
$u = EnUser::getUserObj($uid);
printf("gold=%d level=%d  (%.0f ms)\n", $u->getGold(), $u->getLevel(), (microtime(true) - $t0) * 1000);
