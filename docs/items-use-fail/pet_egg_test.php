<?php
/**
 * Test the pet eggs on an OFFLINE test account (tportal1/2) from the CLI, like the client would.
 * Do not run on an online player or on uid 25600.
 *
 *   php pet_egg_test.php <uid> state                     level, pet slots, pets
 *   php pet_egg_test.php <uid> send <tpl> [<tpl> ...]    system mail with one of each egg (admin MailSender)
 *   php pet_egg_test.php <uid> fetch <mid>               mail.fetchAllItems
 *   php pet_egg_test.php <uid> use <tpl>                 bag.useItem on one egg of that template
 *   php pet_egg_test.php <uid> stash <petID>             pet.putInWarehouse (frees a pet slot)
 */
require '/home/pirate/admin/lib/Rpcfw.php';
Rpcfw::boot();
$uid = intval($argv[1]);
$cmd = $argv[2];
if ($uid == 25600) { fwrite(STDERR, "not on the user's own character\n"); exit(1); }
$proxy = new ServerProxy();
if ($proxy->checkUser($uid, false)) { fwrite(STDERR, "uid $uid is online: log out first\n"); exit(1); }
RPCContext::getInstance()->setSession('global.uid', $uid);

function pets()
{
	$pi = MyPet::getInstance()->getUserPetInfo();
	$out = array();
	if (is_array($pi) && isset($pi['va_pet_info'])) {
		foreach ($pi['va_pet_info'] as $id => $p) {
			$out[] = $id . ':' . (isset($p['tid']) ? $p['tid'] : '?') . (isset($p['status']) ? '/' . $p['status'] : '');
		}
	}
	return $out;
}

if ($cmd == 'state')
{
	echo 'level=' . EnUser::getUserObj()->getLevel() . "\n";
	$pi = MyPet::getInstance()->getUserPetInfo();
	echo 'pet_slots=' . $pi['pet_slots'] . ' out=' . MyPet::getInstance()->countOutWareHouse() . "\n";
	print_r(MyPet::getInstance()->getUserPetInfo());
}
else if ($cmd == 'send')
{
	require_once '/home/pirate/admin/lib/MailSender.php';
	$items = array();
	foreach (array_slice($argv, 3) as $t) $items[intval($t)] = 1;
	print_r(MailSender::send($uid, 'Thử trứng thú cưng', 'Kiểm tra trứng thú cưng dùng được.', $items));
	$mails = MailLogic::getSysItemMailList($uid, 0, 5);
	echo json_encode($mails) . "\n";
}
else if ($cmd == 'fetch')
{
	$m = new Mail();
	print_r($m->fetchAllItems(intval($argv[3])));
}
else if ($cmd == 'use')
{
	$tpl = intval($argv[3]);
	$bag = BagManager::getInstance()->getBag($uid);
	$iid = 0;
	foreach ($bag->getItemIdsByItemType(ItemDef::ITEM_PETEGG) as $id) {
		if (ItemManager::getInstance()->getItem($id)->getItemTemplateID() == $tpl) { $iid = intval($id); break; }
	}
	if ($iid == 0) { echo "no item $tpl in bag\n"; exit(1); }
	$gid = $bag->getGridID($iid);
	echo "use tpl=$tpl item_id=$iid gid=$gid\n";
	$r = $bag->useItem($gid, $iid, 1);
	echo 'use_success=' . var_export($r['use_success'], true) . "\n";
	echo 'pets=' . json_encode(pets()) . "\n";
}
else if ($cmd == 'stash')
{
	$p = new Pet();
	var_dump($p->putInWarehouse(intval($argv[3])));
}
