<?php
// VHT gem level cap: extend gem EXP_TBL tables to lv 200 and set gem_max_level = 200.
// usage: php gemcap.php <btstore dir> <out dir> [write]
$dir = $argv[1]; $out = $argv[2];
$items = unserialize(file_get_contents("$dir/ITEMS"));
$exp = unserialize(file_get_contents("$dir/EXP_TBL"));
$CAP = 200;
// old cap per table = highest gem_max_level among gem templates using it (only real gem tables)
$base = array(); $gems = array();
foreach ($items as $id => $it) {
  if (!isset($it['gem_max_level'])) continue;
  $t = intval($it['gem_level_table']); $m = intval($it['gem_max_level']);
  if (!in_array($m, array(50,55,80))) continue;           // skip max1 exp gems, max20 (no table), 999 test gem
  if (!isset($exp[$t])) { echo "skip $id: no table $t\n"; continue; }
  $gems[] = $id;
  $base[$t] = max(isset($base[$t]) ? $base[$t] : 0, $m);
}
ksort($base);
foreach ($base as $t => $B) {
  $vB = $exp[$t][$B]; $vB1 = $exp[$t][$B-1];
  $d = max(0, $vB - $vB1);
  for ($L = $B+1; $L <= $CAP; $L++) $exp[$t][$L] = $vB + ($L - $B) * $d;
  $cum = 0; foreach ($exp[$t] as $L => $v) if ($L >= 2 && $L <= $CAP) $cum += $v;
  printf("tbl %d: base lv%d v=%d step=%d -> lv200=%d cum200=%.0f\n", $t, $B, $vB, $d, $exp[$t][$CAP], $cum);
}
foreach ($gems as $id) $items[$id]['gem_max_level'] = $CAP;
echo count($gems)." gem templates -> max $CAP\n";
file_put_contents("$out/EXP_TBL", serialize($exp));
file_put_contents("$out/ITEMS", serialize($items));
file_put_contents("$out/gem_ids.txt", implode(',', $gems));
$j = array(); foreach ($base as $t => $B) { $j[$t] = array(); for ($L = 2; $L <= $CAP; $L++) $j[$t][$L] = $exp[$t][$L]; }
file_put_contents("$out/tables.json", json_encode($j));
