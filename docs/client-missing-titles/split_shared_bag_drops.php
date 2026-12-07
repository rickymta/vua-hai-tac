<?php
/**
 * Point the six repurposed bags that share a drop id with the mooncakes at drop tables of their own.
 *
 * Why: in the original (Chinese) data 60161/60162/60163 were gold bags (森林中的垃圾金) and used the
 * mooncake gold tables 260010/260011/260012, and 60175-60177 sat on the same ids. The Vietnamese client
 * reused these six items as other bags (bảo thạch 7/8 sao, Event Hoàng Kim 1 sao, báu vật 110/120/130)
 * and gave each its own dropID in itemconfig.xml (500010/500011/500012/500024/500025/500026), but the
 * server ITEMS kept the shared ids, so they could only ever give the mooncake gold. This sets the
 * server's use_drop_template_id to the client's dropID. The tables themselves are added by
 * add_giftbag_drops.php (run it first). An item is only changed while it still has the old shared id,
 * so this can be re-run.
 *
 * Usage (in vht-logic, as pirate): php split_shared_bag_drops.php /home/pirate/rpcfw/data/btstore
 * php-fpm reads ITEMS at start: reload it after.
 */
$dir = rtrim($argv[1], '/');
$items = unserialize(file_get_contents("$dir/ITEMS"));
$drops = unserialize(file_get_contents("$dir/DROPITEM"));
if (!is_array($items) || !is_array($drops)) { fwrite(STDERR, "cannot read btstore\n"); exit(1); }

// item => [old shared drop id, new drop id (= client dropID)]
$moves = array(
	60161 => array(260010, 500010), // Túi b.thạch random 7 sao
	60175 => array(260010, 500024), // Túi Báu vật lv.110
	60162 => array(260011, 500011), // Túi b.thạch random 8 sao
	60176 => array(260011, 500025), // Túi Báu vật lv.120
	60163 => array(260012, 500012), // Túi Event Hoàng Kim 【1 sao】
	60177 => array(260012, 500026), // Túi Báu vật Dial lv.130
);

$changed = array();
foreach ($moves as $id => $m)
{
	list($old, $new) = $m;
	if (!isset($drops[$new])) { fwrite(STDERR, "drop $new missing, run add_giftbag_drops.php first\n"); exit(1); }
	$cur = isset($items[$id]['use_info']['use_drop_template_id']) ? $items[$id]['use_info']['use_drop_template_id'] : null;
	if ($cur == $new) continue;
	if ($cur != $old) { fwrite(STDERR, "item $id has drop $cur, expected $old: not touched\n"); exit(1); }
	$items[$id]['use_info']['use_drop_template_id'] = $new;
	$changed[] = "$id: $old -> $new";
}
if (empty($changed)) { echo "nothing to change\n"; exit(0); }
$tmp = "$dir/ITEMS.tmp";
file_put_contents($tmp, serialize($items));
rename($tmp, "$dir/ITEMS");
echo "changed: " . implode(', ', $changed) . "\n";
