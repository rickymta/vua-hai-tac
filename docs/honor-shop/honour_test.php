<?php
/**
 * Test the honour shop on a live (online) account through the player's own lcserver thread.
 * Writes never touch MySQL directly: asyncExecuteRequest runs the call in the player's thread.
 *
 *   php honour_test.php <uid> state                 honour points, exchange counts, bag items of the shop
 *   php honour_test.php <uid> online                is the player connected
 *   php honour_test.php <uid> add <points>          honourshop.modifyHonourPoint (internal method)
 *   php honour_test.php <uid> ex <exchangeId> <num> honourshop.exItemByHonour, like the client button
 */
require '/home/pirate/admin/lib/Rpcfw.php';
Rpcfw::boot();
$uid = intval($argv[1]);
$cmd = $argv[2];

function rows($table, $fields, $where)
{
	$data = new CData();
	$data->select($fields)->from($table);
	foreach ($where as $w) $data->where($w);
	$r = $data->noCache()->query();
	return is_array($r) ? $r : array();
}

if ($cmd == 'state')
{
	$h = rows('t_honourshop', array('honour_point', 'va_exchange_item_info'), array(array('uid', '=', $uid)));
	echo 'honour_point=' . (empty($h) ? 'none' : $h[0]['honour_point']) . "\n";
	echo 'exchanged=' . (empty($h) ? '' : json_encode($h[0]['va_exchange_item_info']['iteminfo'])) . "\n";
	$conf = btstore_get()->HONOURSHOP->toArray();
	$tpls = array();
	foreach ($conf as $c) $tpls[$c['itemTempLateId']] = 1;
	$bag = rows('t_bag', array('gid', 'item_id'), array(array('uid', '=', $uid), array('item_id', '>', 0)));
	$ids = array();
	foreach ($bag as $b) $ids[] = intval($b['item_id']);
	echo 'bag slots used=' . count($ids) . "\n";
	$count = array();
	foreach (array_chunk($ids, 100) as $chunk)
	{
		foreach (rows('t_item', array('item_id', 'item_template_id', 'item_num'),
				 array(array('item_id', 'IN', $chunk), array('item_deleted', '=', 0))) as $it)
		{
			$t = intval($it['item_template_id']);
			if (isset($tpls[$t])) $count[$t] = (isset($count[$t]) ? $count[$t] : 0) + intval($it['item_num']);
		}
	}
	ksort($count);
	echo 'shop items in bag=' . json_encode($count) . "\n";
}
else if ($cmd == 'online')
{
	$proxy = new ServerProxy();
	var_dump($proxy->checkUser($uid, false));
}
else if ($cmd == 'add')
{
	$proxy = new ServerProxy();
	echo $proxy->asyncExecuteRequest($uid, 'honourshop.modifyHonourPoint', array($uid, intval($argv[3]))) . "\n";
}
else if ($cmd == 'ex')
{
	$proxy = new ServerProxy();
	echo $proxy->asyncExecuteRequest($uid, 'honourshop.exItemByHonour', array(intval($argv[3]), intval($argv[4]))) . "\n";
}
