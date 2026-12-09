<?php
/**
 * Lower the level requirement of the nine pet eggs 110222-110230 to match the client.
 *
 * Why: in btstore ITEMS these eggs carry use_info.use_req_user_level = [85, 201], so Bag::useItem
 * refuses them below level 85 ("invalid user level:81 not in [85, 201)!" in rpc.log.wf) and the
 * client only says "sử dụng thất bại". The Vietnamese client's itemconfig.xml gives all nine
 * lvLimit="0", so the tooltip shows no level limit. The other 55 eggs with level 85 have
 * lvLimit="85" in the client too and are left alone. This sets the nine to [0, 201].
 * An item is only changed while it still has [85, 201], so this can be re-run.
 *
 * Usage (in vht-logic, as pirate): php fix_pet_egg_level.php /home/pirate/rpcfw/data/btstore
 * php-fpm reads ITEMS at start: reload it after (kill -USR2 10).
 */
$dir = rtrim($argv[1], '/');
$items = unserialize(file_get_contents("$dir/ITEMS"));
if (!is_array($items)) { fwrite(STDERR, "cannot read btstore\n"); exit(1); }

$ids = array(110222, 110223, 110224, 110225, 110226, 110227, 110228, 110229, 110230);
$changed = array();
foreach ($ids as $id)
{
	if (!isset($items[$id]['use_info']['use_req_user_level'])) { fwrite(STDERR, "item $id has no level requirement: not touched\n"); continue; }
	$cur = $items[$id]['use_info']['use_req_user_level'];
	if ($cur[0] == 0) continue;
	if ($cur[0] != 85 || $cur[1] != 201) { fwrite(STDERR, "item $id has [" . implode(',', $cur) . "], expected [85,201]: not touched\n"); continue; }
	$items[$id]['use_info']['use_req_user_level'] = array(0, 201);
	$changed[] = $id;
}
if (empty($changed)) { echo "nothing to change\n"; exit(0); }
$tmp = "$dir/ITEMS.tmp";
file_put_contents($tmp, serialize($items));
rename($tmp, "$dir/ITEMS");
echo "changed to [0,201]: " . implode(', ', $changed) . "\n";
