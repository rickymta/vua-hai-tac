<?php
/**
 * Cho phep 1 nguoi danh pho ban to doi: sua btstore GROUP_ARMY.
 *  - least_join_num = "1" cho moi doi quan (truoc la 1/2/3). GroupBattleBase::doAttack nem 'fake' neu doi it hon so nay.
 *  - max_win_times nang len bang so tieu doi quai (count(monster_list_ids)) neu dang nho hon. BattleManager cho moi nguoi
 *    choi chi duoc thang lien tiep max_win_times tran roi rut; di mot minh voi maxWin 3 gap 5-6 tieu doi la chac thua.
 *    Gia tri rong ('') duoc PHP tinh nhu 1 tran, nen chi doi khi so tieu doi > max(1, intval(max_win_times)).
 * Giu nguyen kieu (chuoi) va moi truong khac. Ghi ra file tam roi rename (nguyen tu).
 *
 * Dung: php solo_group_army.php <GROUP_ARMY vao> <GROUP_ARMY ra>
 */
if ($argc < 3) { fwrite(STDERR, "usage: php solo_group_army.php <in> <out>\n"); exit(1); }
$raw = file_get_contents($argv[1]);
$a = unserialize($raw);
if (!is_array($a) || serialize($a) !== $raw) { fwrite(STDERR, "round-trip serialize khong khop, dung lai\n"); exit(1); }
$nMin = 0; $nWin = 0;
foreach ($a as $id => $r) {
	if (!is_int($id)) continue; // bo qua 'act_enemies'
	if ($r['least_join_num'] !== '1') { $a[$id]['least_join_num'] = '1'; $nMin++; }
	$squads = count($r['monster_list_ids']);
	$eff = max(1, intval($r['max_win_times']));
	if ($eff < $squads) {
		echo "$id max_win_times '{$r['max_win_times']}' -> '$squads'\n";
		$a[$id]['max_win_times'] = (string)$squads; $nWin++;
	}
}
$out = serialize($a);
if (unserialize($out) === false) { fwrite(STDERR, "serialize loi\n"); exit(1); }
$tmp = $argv[2] . '.tmp.' . getmypid();
file_put_contents($tmp, $out);
rename($tmp, $argv[2]);
echo "least_join_num doi: $nMin, max_win_times doi: $nWin\n";
