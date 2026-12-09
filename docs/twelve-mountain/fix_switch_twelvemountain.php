<?php
// Công tắc 62 (Khiêu chiến cuối cùng, 究极挑战) trong SWITCH gắn với nhiệm vụ 620001 không tồn tại trong TASKS
// (thừa một số 0), nên icon btn_TwelveMountainBtn không bao giờ hiện. Chuyển sang nhiệm vụ chính 62001
// "Siêu tân tinh" (cấp 110, đúng levelLimit=110 của mountain_challenge.xml), giữ trạng thái 4 (xong) như bản gốc.
// Chỉ đổi mục của công tắc 62, giữ nguyên mọi mục khác (SWITCH có nhiều session cùng sửa).
// php fix_switch_twelvemountain.php <SWITCH vào> <SWITCH ra>
$in = $argv[1]; $out = $argv[2];
$raw = file_get_contents($in);
$a = unserialize($raw);
if (!is_array($a) || serialize($a) !== $raw) { fwrite(STDERR, "round-trip fail\n"); exit(1); }
if (!isset($a[620001])) { fwrite(STDERR, "no 620001\n"); exit(1); }
$keep = array(); $moved = 0;
foreach ($a[620001] as $s)
{
	if ($s['type'] == 62) { $a[62001][] = array('status' => $s['status'], 'type' => 62); $moved++; }
	else { $keep[] = $s; }
}
if ($moved != 1) { fwrite(STDERR, "type 62 count $moved\n"); exit(1); }
if (empty($keep)) unset($a[620001]); else $a[620001] = $keep;
file_put_contents($out . '.tmp', serialize($a));
rename($out . '.tmp', $out);
echo "62001 => ", json_encode($a[62001]), "\n";
