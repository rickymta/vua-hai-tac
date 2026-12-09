<?php
// Công tắc 50 (icon Huyết chiến) trong SWITCH gắn với nhiệm vụ 380001 không tồn tại trong TASKS,
// nên icon không bao giờ mở. Chuyển sang nhiệm vụ phụ 38106 "Huyết chiến đến cùng", mở khi nhận (status 3).
// php fix_switch_blood.php <SWITCH vào> <SWITCH ra>
$in = $argv[1]; $out = $argv[2];
$raw = file_get_contents($in);
$a = unserialize($raw);
if (!is_array($a) || serialize($a) !== $raw) { fwrite(STDERR, "round-trip fail\n"); exit(1); }
if (!isset($a[380001])) { fwrite(STDERR, "no 380001\n"); exit(1); }
$keep = array();
foreach ($a[380001] as $s) { if ($s['type'] == 50) { $a[38106][] = array('status' => 3, 'type' => 50); } else { $keep[] = $s; } }
if (empty($keep)) unset($a[380001]); else $a[380001] = $keep;
file_put_contents($out . '.tmp', serialize($a));
rename($out . '.tmp', $out);
echo "38106 => ", json_encode($a[38106]), "\n";
