<?php
/**
 * Set the max HP of one creature in btstore CREATURES.
 *
 * Why: Wapol (2012221, boss Lv56 at Đảo Drum, main quest "Nguyên Quốc vương Đảo Drum") had 50005770 HP
 * in CREATURES; old battle replays show the original 5770. With 50 million HP the player kept losing
 * the main-quest fight, so the player asked for 5770 again (2026-12-07). Field 24 of a CREATURES row is the HP
 * (a float, like every other row); the rest of the row is left as is.
 *
 * Usage (in vht-logic, as pirate): php set_creature_hp.php /home/pirate/rpcfw/data/btstore <creature id> <hp>
 * php-fpm reads btstore through btstore.so at startup: reload it afterwards (kill -USR2 10 in vht-logic).
 */
ini_set('memory_limit', '3072M');
list(, $dir, $id, $hp) = $argv;
$dir = rtrim($dir, '/');
$id = intval($id);
$hp = floatval($hp);
$c = unserialize(file_get_contents("$dir/CREATURES"));
if (!is_array($c) || !isset($c[$id])) { fwrite(STDERR, "creature $id not found\n"); exit(1); }
$old = $c[$id][24];
$c[$id][24] = $hp;
$n = count($c);
$tmp = "$dir/CREATURES.tmp";
file_put_contents($tmp, serialize($c));
unset($c);
$check = unserialize(file_get_contents($tmp));
if (!is_array($check) || count($check) != $n || $check[$id][24] != $hp) { unlink($tmp); fwrite(STDERR, "verify failed\n"); exit(1); }
unset($check);
rename($tmp, "$dir/CREATURES");
echo "creature $id hp: $old -> $hp\n";
