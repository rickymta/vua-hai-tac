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
else if ($cmd == 'boost')
{
	// Test only: level the pet up to the user's level and give it growth value.
	$pid = intval($argv[3]);
	MyPet::getInstance()->resetExpLv($pid, 2000000000, Util::getTime());
	MyPet::getInstance()->addGrowUpExp($pid, intval($argv[4]));
	MyPet::getInstance()->save();
	$pi = MyPet::getInstance()->getUserPetInfo();
	$p = $pi['va_pet_info'][$pid];
	echo "pet $pid tid={$p['tid']} lv={$p['lv']} grow_up_lv={$p['grow_up_lv']} grow_up_exp={$p['grow_up_exp']} know_points={$p['know_points']}\n";
}
else if ($cmd == 'hatch')
{
	// Test only: hatch a pet template directly (skips the egg's level requirement).
	$r = EnPet::hatch(intval($argv[3]));
	echo 'hatch ' . ($r === false ? 'failed (no free pet slot?)' : 'ok') . "\n";
	echo 'pets=' . json_encode(pets()) . "\n";
}
else if ($cmd == 'sell')
{
	// Test only: sell (release) a test pet to free its slot.
	$p = new Pet();
	try { echo 'sell ' . json_encode($p->sell(intval($argv[3]))) . "\n"; }
	catch (Exception $e) { echo 'sell refused: ' . $e->getMessage() . "\n"; }
	echo 'pets=' . json_encode(pets()) . "\n";
}
else if ($cmd == 'cohatch')
{
	// Test only: hatch a co-pet template directly, as an egg with petEggType 0 does.
	try { $r = EnCoPet::hatch(intval($argv[3])); echo 'cohatch ' . json_encode($r) . "\n"; }
	catch (Exception $e) { echo 'cohatch refused: ' . $e->getMessage() . "\n"; }
}
else if ($cmd == 'understand')
{
	// pet.understand n times (needs know points), then show skills.
	$pid = intval($argv[3]);
	$p = new Pet();
	for ($n = 0; $n < intval($argv[4]); ++$n) {
		try { $p->understand($pid); } catch (Exception $e) { echo "understand refused: " . $e->getMessage() . "\n"; break; }
	}
	$pi = MyPet::getInstance()->getUserPetInfo();
	$x = $pi['va_pet_info'][$pid];
	echo "tid={$x['tid']} know_points={$x['know_points']} skills=" . count($x['skill_info']) . ' ' . json_encode(array_values($x['skill_info'])) . "\n";
}
else if ($cmd == 'evolve')
{
	// pet.evolution until it refuses (or max times), like pressing the client button.
	$pid = intval($argv[3]);
	$max = isset($argv[4]) ? intval($argv[4]) : 100;
	$p = new Pet();
	for ($n = 0; $n < $max; ++$n) {
		$pi = MyPet::getInstance()->getUserPetInfo();
		$x = $pi['va_pet_info'][$pid];
		$top = MyPet::__getPetQualificationTop('pow', $x['grow_up_lv'], $x['tid']);
		echo "tid={$x['tid']} lv={$x['lv']} grow_up_lv={$x['grow_up_lv']} grow_up_exp={$x['grow_up_exp']} know_points={$x['know_points']} pow_top=$top\n";
		try { $r = $p->evolution($pid); } catch (Exception $e) { echo "evolution refused: " . $e->getMessage() . "\n"; break; }
		echo "  evolution -> $r\n";
	}
}
