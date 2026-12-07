<?php
/**
 * Remove from every DROPITEM table the devil fruits whose skills the battle server does not know.
 *
 * Why: a fruit (ITEMS type 6) lists its skills per level in daimonapple_skills, and the hero sends the
 * skill of the fruit's level into every fight (DaimonApple::getSkills). vht-battle only knows the skills
 * in /home/pirate/battle/data/skill.csv (first column = skill id). Many fruits in ITEMS have skills that
 * are missing there; once such a fruit is equipped every fight of that player fails ("SkillParser.cpp
 * skill:N not found" in battle.log.wf, copy.attack read_response_failed in rpc.log). E.g. uid 25600
 * equipped 82716 (Hoa Tinh) from the 7-star bag 290007. So no bag or reward table may hand them out.
 *
 * What it does: a fruit is bad when any skill id (searched recursively in daimonapple_skills, 0 ignored)
 * is not in skill.csv. Bad fruits are dropped from every table and drop_list_num is updated. A table
 * left with nothing gets the good regular fruits (82N01-82N99) of the same star count (item_quality of
 * the removed fruits), equal weights. A table that picks k items keeps at least k entries. Re-runnable:
 * a second run finds nothing to do. skill.csv and the players' data are not touched.
 *
 * Usage (in vht-logic, as pirate; copy skill.csv out of vht-battle first):
 *   php filter_unknown_skill_fruits.php /home/pirate/rpcfw/data/btstore /tmp/skill.csv [client_item_ids.json] [--dry]
 * php-fpm reads btstore at start: reload it after.
 */
$dir = rtrim($argv[1], '/');
$dry = in_array('--dry', $argv);
$items = unserialize(file_get_contents("$dir/ITEMS"));
$drops = unserialize(file_get_contents("$dir/DROPITEM"));
if (!is_array($items) || !is_array($drops)) { fwrite(STDERR, "cannot read btstore\n"); exit(1); }

$skills = array();
foreach (file($argv[2]) as $line)
{
	$id = trim(strtok($line, ','));
	if (ctype_digit($id)) $skills[intval($id)] = 1;
}
if (count($skills) < 1000) { fwrite(STDERR, "skill.csv looks wrong (" . count($skills) . " ids)\n"); exit(1); }
$client = null;
if (isset($argv[3]) && $argv[3] != '--dry')
{
	$client = array_flip(json_decode(file_get_contents($argv[3]), true));
}

function skillIds($v, &$out)
{
	if (is_array($v)) { foreach ($v as $x) skillIds($x, $out); }
	elseif (is_numeric($v) && intval($v) != 0) $out[] = intval($v);
}

$bad = array();      // fruit id => first unknown skill
$good = array();     // quality => regular good fruits
foreach ($items as $id => $r)
{
	if ($r['type'] != 6) continue;
	$ids = array();
	if (isset($r['daimonapple_skills'])) skillIds($r['daimonapple_skills'], $ids);
	foreach ($ids as $s) if (!isset($skills[$s])) { $bad[$id] = $s; break; }
	$q = intval($r['item_quality']);
	if (!isset($bad[$id]) && $id > 82000 + $q * 100 && $id < 82000 + $q * 100 + 100 && ($client === null || isset($client[$id])))
		$good[$q][] = $id;
}
foreach ($good as $q => $l) sort($good[$q]);
echo count($bad) . " fruits with unknown skills\n";

$report = array();
$total = 0;
foreach ($drops as $did => $d)
{
	$keep = array();
	$removed = array();
	foreach ($d['drop_list'] as $e)
	{
		if (isset($bad[$e['item_template_id']])) $removed[] = $e['item_template_id'];
		else $keep[] = $e;
	}
	if (empty($removed)) continue;
	$total += count($removed);
	$pick = 1;
	foreach ($d['drop_list_type_num_list'] as $n) $pick = max($pick, intval($n['drop_list_type_num']));
	$note = '';
	if (count($keep) < $pick)
	{
		$qs = array();
		foreach ($removed as $id) $qs[] = intval($items[$id]['item_quality']);
		$c = array_count_values($qs); arsort($c); $q = key($c);
		if (empty($good[$q])) { fwrite(STDERR, "table $did: no good $q-star fruit to refill\n"); exit(1); }
		$have = array();
		foreach ($keep as $e) $have[$e['item_template_id']] = 1;
		foreach ($good[$q] as $id) if (!isset($have[$id])) $keep[] = array('item_template_id' => $id, 'weight' => 100, 'item_num' => 1);
		$note = ", refilled with " . count($good[$q]) . " good $q-star fruits";
	}
	$drops[$did]['drop_list'] = $keep;
	$drops[$did]['drop_list_num'] = count($keep);
	$report[] = "$did: -" . count($removed) . " (now " . count($keep) . ")$note";
}
echo count($report) . " tables, $total entries removed\n  " . implode("\n  ", $report) . "\n";
if ($dry || empty($report)) exit(0);
$tmp = "$dir/DROPITEM.tmp";
file_put_contents($tmp, serialize($drops));
rename($tmp, "$dir/DROPITEM");
echo "DROPITEM written\n";
