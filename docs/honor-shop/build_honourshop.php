<?php
/**
 * Build the server btstore HONOURSHOP from the client's honor_shop.xml, so the shop the player sees
 * (ids, items, quantity, price, level, prestige, limit) is exactly what the server checks and gives.
 *
 * Why: the client honor_shop.xml (inside assets/T9NuoYa/assets/xmls/xmls.txt) was replaced by the old
 * server owner with 153 entries, but HONOURSHOP stayed the original 63-entry Chinese table. Ids no longer
 * matched: client id 77 (Ma trượng tinh linh lột xác) did not exist on the server, which threw "fake",
 * and client ids 1-63 named other items than the server would give.
 *
 * Usage (inside vht-logic, as pirate):
 *   php build_honourshop.php <honor_shop.xml> <output HONOURSHOP>
 *
 * Same fields as rpcfw/module/honourshop/scripts/honourShop.script.php builds from honor_shop.csv.
 */
if ($argc < 3)
{
	echo "usage: php build_honourshop.php <honor_shop.xml> <output HONOURSHOP>\n";
	exit(1);
}

$xml = simplexml_load_file($argv[1]);
if ($xml === false)
{
	echo "can not parse {$argv[1]}\n";
	exit(1);
}

$shop = array();
foreach ($xml->honor_shop as $row)
{
	$id = intval($row['id']);
	if ($id <= 0 || isset($shop[$id]))
	{
		echo "bad or duplicate id $id\n";
		exit(1);
	}
	$shop[$id] = array(
		'itemTempLateId'  => intval($row['itemTempId']),
		'itemTempLateNum' => intval($row['getNum']),
		'consumeHonour'   => intval($row['consumeHonour']),
		'needPrestige'    => intval($row['needPrestige']),
		'needLevel'       => intval($row['neeLevel']),
		'exItemTimes'     => intval($row['limitTime']),   // 0 = unlimited
	);
}

file_put_contents($argv[2], serialize($shop));
echo count($shop) . " entries written to {$argv[2]}\n";
