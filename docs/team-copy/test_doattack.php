<?php
/**
 * Kiem thu chi doc: goi GroupBattleBase::doAttack (kiem tra so nguoi + chay tran qua battle server) cho cac doi
 * khac nhau, KHONG goi phan tinh thuong (addGroupEnemyDefeatInfo), nen khong doi tai nguyen cua ai.
 * Dung (trong vht-logic, user pirate): php test_doattack.php <enemyID> <uid1,uid2,...> [<uids khac> ...]
 */
require_once '/home/pirate/admin/lib/Rpcfw.php';
Rpcfw::boot();
$enemyID = intval($argv[1]);
$ga = btstore_get()->GROUP_ARMY[$enemyID];
printf("enemy %d %s: join %s~%s, max_win_times %s, tieu doi %d\n", $enemyID, $ga['name'], $ga['least_join_num'],
	$ga['max_join_num'], $ga['max_win_times'], count($ga['monster_list_ids']));
for ($i = 2; $i < $argc; $i++) {
	$team = array_map('intval', explode(',', $argv[$i]));
	RPCContext::getInstance()->setSession('global.uid', $team[0]);
	try {
		$ret = GroupBattleBase::doAttack($enemyID, $team);
		$s = $ret['server'];
		$wins = array();
		foreach ($ret['client'] ? array() : array() as $x) {}
		printf("doi [%s]: result=%s\n", implode(',', $team), $s['result'] ? 'THANG' : 'THUA');
	} catch (Exception $e) {
		printf("doi [%s]: exception %s\n", implode(',', $team), $e->getMessage());
	}
}
