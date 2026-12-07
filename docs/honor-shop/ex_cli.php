<?php
require '/home/pirate/admin/lib/Rpcfw.php'; Rpcfw::boot();
$uid = intval($argv[1]);
$proxy = new ServerProxy();
if ($proxy->checkUser($uid, false)) { echo "online, use honour_test.php ex\n"; exit(1); }
RPCContext::getInstance()->setSession('global.uid', $uid);
$hs = new HonourShop();
$r = $hs->exItemByHonour(intval($argv[2]), intval($argv[3]));
echo 'ret=' . $r['ret'] . ' items=' . (isset($r['items']) ? count($r['items']) : 0) . "\n";
