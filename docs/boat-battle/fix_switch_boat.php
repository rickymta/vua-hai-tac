<?php
// Công tắc 52 (icon Tiến công hải quân, BOAT_BATTLE) trong SWITCH gắn với nhiệm vụ 510001 không tồn tại trong TASKS,
// nên icon không bao giờ mở. Chuyển sang nhiệm vụ chính 101004 "Nghênh đón chính diện 3 Đại tướng" (Marineford,
// chương 11), mở khi hoàn thành (status 4): đội lcserver 500002 của tính năng tên là "進擊3大將" (tiến công 3 đại tướng).
// Chỉ đổi mục công tắc 52; các mục khác giữ nguyên.
// php fix_switch_boat.php <SWITCH vào> <SWITCH ra>
$in = $argv[1]; $out = $argv[2];
$raw = file_get_contents($in);
$a = unserialize($raw);
if (!is_array($a) || serialize($a) !== $raw) { fwrite(STDERR, "round-trip fail\n"); exit(1); }
if (!isset($a[510001])) { fwrite(STDERR, "no 510001\n"); exit(1); }
$keep = array();
foreach ($a[510001] as $s) { if ($s['type'] == 52) { $a[101004][] = array('status' => 4, 'type' => 52); } else { $keep[] = $s; } }
if (empty($keep)) unset($a[510001]); else $a[510001] = $keep;
file_put_contents($out . '.tmp', serialize($a));
rename($out . '.tmp', $out);
echo "101004 => ", json_encode($a[101004]), "\n";
