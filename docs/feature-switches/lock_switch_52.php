<?php
// Khoá lại công tắc 52 (Tiến công hải quân): server mới chỉ thử qua CLI, chưa đánh trọn trận trên trình duyệt.
// Đưa type 52 khỏi nhiệm vụ 101004 về nhiệm vụ không tồn tại 510001 như dữ liệu gốc. Mở lại: làm ngược lại.
// php lock_switch_52.php <SWITCH vào> <SWITCH ra>
$in = $argv[1]; $out = $argv[2];
$raw = file_get_contents($in); $a = unserialize($raw);
if (!is_array($a) || serialize($a) !== $raw) { fwrite(STDERR, "round-trip fail\n"); exit(1); }
$moved = 0;
foreach ($a as $tid => $l) { $keep = array(); foreach ($l as $s) { if ($s['type'] == 52) { $moved++; } else { $keep[] = $s; } }
  if (count($keep) != count($l)) { if (empty($keep)) unset($a[$tid]); else $a[$tid] = $keep; } }
if ($moved != 1) { fwrite(STDERR, "found $moved entries for 52\n"); exit(1); }
$a[510001] = array(array('status' => 4, 'type' => 52));
file_put_contents($out . '.tmp', serialize($a)); rename($out . '.tmp', $out);
echo "52 -> 510001\n";
