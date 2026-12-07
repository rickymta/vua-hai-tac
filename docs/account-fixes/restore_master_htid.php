<?php
/**
 * Put back the master hero template (htid) of one character, through dataproxy (CData), not raw SQL.
 *
 * Why: account a123456 (uid 25000, utid 4) could not enter the game on 2026-12-07. Its master hero
 * (hid 10018900, t_user.master_hid) had htid 30482 (Sabo Haki, a tavern hero), a direct DB edit by the
 * previous server owner. HeroManager::getMasterHeroObj only accepts UserConf::$MASTER_HEROES (11001-11006),
 * so user.userLogin threw "fake" (getHeroObj by hid 0) and the client stayed on the loading screen.
 * utid 4 is Hoa tiêu, htid 11006, as for every other utid-4 character.
 *
 * CData goes through dataproxy, which keeps its memcached copy of the row in step (see docker/README.md).
 * Run only while the character is offline.
 *
 * Usage (in vht-logic, as pirate): php restore_master_htid.php <uid> <htid>
 */
require '/home/pirate/admin/lib/Rpcfw.php';
Rpcfw::boot();
list(, $uid, $htid) = $argv;
$uid = intval($uid);
$htid = intval($htid);
if (!isset(UserConf::$MASTER_HEROES[$htid])) { fwrite(STDERR, "$htid is not a master hero htid\n"); exit(1); }
RPCContext::getInstance()->setSession('global.uid', $uid);

$data = new CData();
$user = $data->select(array('master_hid', 'utid'))->from('t_user')->where(array('uid', '=', $uid))->noCache()->query();
if (empty($user)) { fwrite(STDERR, "uid $uid not found\n"); exit(1); }
$hid = intval($user[0]['master_hid']);
$data = new CData();
$hero = $data->select(array('hid', 'htid'))->from('t_hero')->where(array('hid', '=', $hid))->noCache()->query();
if (empty($hero)) { fwrite(STDERR, "master hero $hid not found\n"); exit(1); }
echo "uid $uid utid {$user[0]['utid']} master_hid $hid htid {$hero[0]['htid']}\n";
if (intval($hero[0]['htid']) == $htid) { echo "already $htid\n"; exit(0); }

HeroDao::update($hid, array('htid' => $htid));

$data = new CData();
$check = $data->select(array('htid'))->from('t_hero')->where(array('hid', '=', $hid))->query();
echo "hid $hid htid {$hero[0]['htid']} -> {$check[0]['htid']}\n";
exit(intval($check[0]['htid']) == $htid ? 0 : 1);
