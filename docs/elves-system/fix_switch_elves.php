<?php
// Công tắc 63 (Rừng Tinh Linh, ELVES_SYSTEM) trong SWITCH gắn với nhiệm vụ 630001 không tồn tại trong TASKS.
// Chuyển sang nhiệm vụ chính 33001 (cấp 70), khi xong (status 4), cùng chỗ với công tắc 55.
// Chỉ đổi mục của công tắc 63; đọc bản mới nhất, ghi bằng rename.
// php fix_switch_elves.php <SWITCH vào> <SWITCH ra>
$in = $argv[1]; $out = $argv[2];
$raw = file_get_contents($in);
$a = unserialize($raw);
if (!is_array($a) || serialize($a) !== $raw) { fwrite(STDERR, "round-trip fail\n"); exit(1); }
if (!isset($a[630001])) { fwrite(STDERR, "no 630001\n"); exit(1); }
$keep = array(); $moved = 0;
foreach ($a[630001] as $s) { if ($s['type'] == 63) { $moved++; } else { $keep[] = $s; } }
if ($moved != 1) { fwrite(STDERR, "type 63 not found once\n"); exit(1); }
if (empty($keep)) unset($a[630001]); else $a[630001] = $keep;
$a[33001][] = array('status' => 4, 'type' => 63);
file_put_contents($out . '.tmp', serialize($a));
rename($out . '.tmp', $out);
echo "33001 => ", json_encode($a[33001]), "\n";
