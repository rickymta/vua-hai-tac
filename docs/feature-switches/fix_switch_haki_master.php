<?php
// Công tắc 60 (Haki nhân vật chính, HAKI_MANLY) trong SWITCH gắn với nhiệm vụ 199996 không tồn tại trong TASKS,
// nên nhân vật chính không bao giờ hiện trong danh sách truyền Haki. Mở cùng lúc với Haki (công tắc 54: xong nhiệm vụ 15).
// php fix_switch_haki_master.php <SWITCH vào> <SWITCH ra>
$in = $argv[1]; $out = $argv[2];
$raw = file_get_contents($in);
$a = unserialize($raw);
if (!is_array($a) || serialize($a) !== $raw) { fwrite(STDERR, "round-trip fail\n"); exit(1); }
if (!isset($a[199996])) { fwrite(STDERR, "no 199996\n"); exit(1); }
$keep = array();
foreach ($a[199996] as $s) { if ($s['type'] == 60) { $a[15][] = array('status' => 4, 'type' => 60); } else { $keep[] = $s; } }
if (empty($keep)) unset($a[199996]); else $a[199996] = $keep;
file_put_contents($out . '.tmp', serialize($a));
rename($out . '.tmp', $out);
echo "15 => ", json_encode($a[15]), "\n";
