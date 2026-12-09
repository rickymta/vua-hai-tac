<?php
/**
 * Sửa btstore cho 2 hoạt động hết hạn (chạy trong vht-logic, user pirate):
 *   php fix_btstore.php /home/pirate/rpcfw/data/btstore
 *
 * JIERIHUODONG (Hoạt động ngày lễ): đợt 132 là đợt client đang hiện (jierihuodong.xml id=1,
 *   20220924040000 -> 20991210040000) nhưng máy chủ cho hết hạn 20241210040000 và mọi mức thưởng = 0,
 *   lật bài tắt => getFestivalUserInfo trả false, "Tích điểm"/"Lần lật bài" trống. Gán thời gian như
 *   client và mức thưởng của đợt 131 (ra khơi/nhà bếp/PB/huấn luyện/đột phá +20%, 5 điểm 1 lần lật,
 *   tối đa 500 điểm) - đúng 4 dòng mô tả trong client.
 * REWARD_SPRFEST_WELFARE (Phúc lợi Lễ tết): end_time 1727193600 (25/09/2024) => "invalid activity
 *   time". Gán như festival_reward.xml của client: 20230207100000 -> 20991210040000.
 */
$dir = rtrim($argv[1], '/');

$f = "$dir/JIERIHUODONG";
$a = unserialize(file_get_contents($f));
if (!isset($a[131]) || !isset($a[132])) { fwrite(STDERR, "JIERIHUODONG: thiếu đợt 131/132\n"); exit(1); }
$n = $a[131];
$n['festival_id'] = 132;
$n['festival_begin_date'] = 20220924040000;
$n['festival_end_date'] = 20991210040000;
$a[132] = $n;
file_put_contents($f, serialize($a));
echo "JIERIHUODONG[132] = ", json_encode($n), "\n";

$f = "$dir/REWARD_SPRFEST_WELFARE";
$a = unserialize(file_get_contents($f));
$a['begin_time'] = strtotime('2023-02-07 10:00:00');
$a['end_time'] = strtotime('2099-12-10 04:00:00');
file_put_contents($f, serialize($a));
echo "REWARD_SPRFEST_WELFARE begin=", date('c', $a['begin_time']), " end=", date('c', $a['end_time']), "\n";
