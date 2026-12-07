<?php
/**
 * Remove the flat HP boost from every monster of one copy (map) in btstore CREATURES.
 *
 * Why: the previous owner of this server added a round block of HP to the monsters of the story maps
 * (+16 660 000, +17 770 000, +18 880 000, +50 000 000, +55 000 000, +500 000 000...). On map 50 (Sa mạc Nanohana,
 * copy 14) every fight showed millions of HP for Lv56-59 monsters whose real HP is about 5 000-7 000 (old battle
 * replays show the originals, e.g. Wapol 5770, Hải Miêu 25040). The player asked to bring them back (2026-12-07).
 *
 * Rule: a monster of the copy with HP >= 10 000 000 keeps only the part below 10 000 (HP mod 10 000). That is
 * correct only when the original HP is below 10 000, so the script prints every change and refuses a copy whose
 * results fall outside [min, max] (default 1000-9999). Monsters below 10 000 000 HP are left alone, and so are
 * the ids listed with --keep (e.g. a story fight meant to be lost).
 *
 * Usage (in vht-logic, as pirate):
 *   php strip_copy_hp_boost.php /home/pirate/rpcfw/data/btstore <copy id> [--dry] [--keep=id,id]
 * php-fpm reads btstore through btstore.so at startup: reload it afterwards (kill -USR2 10 in vht-logic).
 */
ini_set('memory_limit', '3072M');
$dir = rtrim($argv[1], '/');
$copy = $argv[2];
$dry = in_array('--dry', $argv);
$keep = array();
foreach ($argv as $a) if (strpos($a, '--keep=') === 0) $keep = array_map('intval', explode(',', substr($a, 7)));

$army = unserialize(file_get_contents("$dir/ARMY"));
$team = unserialize(file_get_contents("$dir/TEAM"));
$ids = array();
foreach ($army as $aid => $a) {
	if ((string)$a['copy_id'] !== (string)$copy || !isset($team[$a['monster_list_id']])) continue;
	foreach ($team[$a['monster_list_id']]['fmt'] as $cr) if (intval($cr) > 0) $ids[intval($cr)] = $aid;
}
unset($army, $team);
if (!$ids) { fwrite(STDERR, "no monsters for copy $copy\n"); exit(1); }

$c = unserialize(file_get_contents("$dir/CREATURES"));
$changes = array();
foreach ($ids as $cr => $aid) {
	if (!isset($c[$cr]) || in_array($cr, $keep)) continue;
	$hp = $c[$cr][24];
	if ($hp < 10000000) continue;
	$new = fmod($hp, 10000);
	if ($new < 1000 || $new > 9999) { fwrite(STDERR, "creature $cr (army $aid): $hp -> $new looks wrong, nothing written\n"); exit(1); }
	$changes[$cr] = array($hp, $new);
}
foreach ($changes as $cr => $v) echo "army {$ids[$cr]} creature $cr: {$v[0]} -> {$v[1]}\n";
echo count($changes), " creature(s)", $dry ? " (dry run, nothing written)" : "", "\n";
if ($dry || !$changes) exit(0);

foreach ($changes as $cr => $v) $c[$cr][24] = (float)$v[1];
$n = count($c);
$tmp = "$dir/CREATURES.tmp";
file_put_contents($tmp, serialize($c));
unset($c);
$check = unserialize(file_get_contents($tmp));
foreach ($changes as $cr => $v) if ($check[$cr][24] != $v[1]) { unlink($tmp); fwrite(STDERR, "verify failed\n"); exit(1); }
if (count($check) != $n) { unlink($tmp); fwrite(STDERR, "verify failed\n"); exit(1); }
unset($check);
rename($tmp, "$dir/CREATURES");
echo "written\n";
