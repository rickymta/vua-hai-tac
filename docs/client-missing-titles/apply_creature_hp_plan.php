<?php
/**
 * Apply a plan of HP changes to btstore CREATURES (field 24 of a row is the max HP).
 *
 * Why: the previous owner of this server added a round block of HP to the monsters of every story map
 * (+16.66M at Lv56, +900M at Lv117, +2 090M at Lv145-162...), so story fights showed millions or billions of HP.
 * The player asked to remove it on every map (2026-12-07). The plan is built by plan_story_hp_restore.py:
 * copies 1-59 take the HP of the 2013 data (rpcfw/data/btscache/CREATURES.php), copies 60-133 drop the round
 * block. The plan carries the current HP of each row, and the script refuses to run if any row no longer has it.
 *
 * Plan: TSV with a header, columns creature, cur, new, method, copy.
 * Usage (in vht-logic, as pirate): php apply_creature_hp_plan.php /home/pirate/rpcfw/data/btstore plan.tsv [--dry]
 * php-fpm reads btstore through btstore.so at startup: reload it afterwards (kill -USR2 10 in vht-logic).
 */
ini_set('memory_limit', '4096M');
$dir = rtrim($argv[1], '/');
$dry = in_array('--dry', $argv);
$plan = array();
foreach (file($argv[2], FILE_IGNORE_NEW_LINES | FILE_SKIP_EMPTY_LINES) as $i => $line) {
	if ($i == 0) continue;
	$f = explode("\t", $line);
	$plan[intval($f[0])] = array(floatval($f[1]), floatval($f[2]));
}
$c = unserialize(file_get_contents("$dir/CREATURES"));
$bad = 0;
foreach ($plan as $id => $v) {
	if (!isset($c[$id])) { fwrite(STDERR, "creature $id missing\n"); $bad++; continue; }
	if ((float)$c[$id][24] != $v[0]) { fwrite(STDERR, "creature $id: HP is {$c[$id][24]}, plan expects {$v[0]}\n"); $bad++; }
	if ($v[1] < 1) { fwrite(STDERR, "creature $id: new HP {$v[1]}\n"); $bad++; }
}
if ($bad) { fwrite(STDERR, "$bad problem(s), nothing written\n"); exit(1); }
echo count($plan), " creature(s) to change", $dry ? " (dry run, nothing written)" : "", "\n";
if ($dry) exit(0);

foreach ($plan as $id => $v) $c[$id][24] = (float)$v[1];
$n = count($c);
$tmp = "$dir/CREATURES.tmp";
file_put_contents($tmp, serialize($c));
unset($c);
$check = unserialize(file_get_contents($tmp));
$ok = is_array($check) && count($check) == $n;
if ($ok) foreach ($plan as $id => $v) if ($check[$id][24] != $v[1]) { $ok = false; break; }
unset($check);
if (!$ok) { unlink($tmp); fwrite(STDERR, "verify failed, nothing written\n"); exit(1); }
rename($tmp, "$dir/CREATURES");
echo "written\n";
