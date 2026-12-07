<?php
// In ra id, least_join_num, max_join_num, max_win_times, so tieu doi quai cua btstore GROUP_ARMY (dang TSV).
// Dung: php dump_group_army.php <duong dan GROUP_ARMY>
$a = unserialize(file_get_contents($argv[1]));
foreach ($a as $id => $r) {
	if (!is_int($id)) continue;
	echo implode("\t", array($id, $r['least_join_num'], $r['max_join_num'], $r['max_win_times'],
		count($r['monster_list_ids']), $r['type'])), "\n";
}
