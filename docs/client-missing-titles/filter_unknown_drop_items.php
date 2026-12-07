<?php
/**
 * Remove from every DROPITEM table the items that are not in btstore ITEMS.
 *
 * Why: a drop that rolls an unknown item makes ItemAttr throw ("invalid item_tempalte_id=N", exception
 * "config"), so the whole request fails. On 2026-12-07 Đào vàng (digactivity.dig, uid 25600) failed on
 * 79144 "选择坐骑包" (a mount selection pack the client knows but the server never had) in table 180005;
 * digByGold had already taken and saved the gold, so the player paid for nothing.
 *
 * What it does: entries whose item_template_id is not in ITEMS are removed and drop_list_num is updated.
 * A table that would be left with fewer entries than it picks (drop_list_type_num) is reported and not
 * changed, so nothing is written for it. Re-runnable: a second run finds nothing to do.
 *
 * Usage (in vht-logic, as pirate): php filter_unknown_drop_items.php /home/pirate/rpcfw/data/btstore [--dry]
 * php-fpm reads btstore at start: reload it after (kill -USR2 10 in vht-logic).
 */
ini_set('memory_limit', '2048M');
$dir = rtrim($argv[1], '/');
$dry = in_array('--dry', $argv);
$items = unserialize(file_get_contents("$dir/ITEMS"));
$drops = unserialize(file_get_contents("$dir/DROPITEM"));
if (!is_array($items) || !is_array($drops)) { fwrite(STDERR, "cannot read btstore\n"); exit(1); }
$report = array();
$skipped = array();
$total = 0;
foreach ($drops as $did => $d)
{
	if (empty($d['drop_list'])) continue;
	$keep = array();
	$removed = array();
	foreach ($d['drop_list'] as $e)
	{
		// 0 is left alone: some tables use it as a weighted "nothing" slot.
		if (intval($e['item_template_id']) == 0 || isset($items[$e['item_template_id']])) $keep[] = $e;
		else $removed[] = $e['item_template_id'];
	}
	if (empty($removed)) continue;
	$pick = 1;
	foreach ($d['drop_list_type_num_list'] as $n) $pick = max($pick, intval($n['drop_list_type_num']));
	if (count($keep) < $pick)
	{
		$skipped[] = "$did: would keep " . count($keep) . " < picks $pick, removed would be " . implode(',', $removed);
		continue;
	}
	$total += count($removed);
	$drops[$did]['drop_list'] = $keep;
	$drops[$did]['drop_list_num'] = count($keep);
	$report[] = "$did: -" . implode(',', array_unique($removed)) . " (now " . count($keep) . ")";
}
echo count($report) . " tables, $total entries removed\n  " . implode("\n  ", $report) . "\n";
if ($skipped) echo "NOT changed (" . count($skipped) . "):\n  " . implode("\n  ", $skipped) . "\n";
if ($dry || empty($report)) { echo $dry ? "dry run, nothing written\n" : ''; exit(0); }
$n = count($drops);
$tmp = "$dir/DROPITEM.tmp";
file_put_contents($tmp, serialize($drops));
$check = unserialize(file_get_contents($tmp));
if (!is_array($check) || count($check) != $n) { unlink($tmp); fwrite(STDERR, "verify failed\n"); exit(1); }
rename($tmp, "$dir/DROPITEM");
echo "written\n";
