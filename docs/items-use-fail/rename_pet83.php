<?php
/**
 * Rename pet 83 and its evolution chain 108301-108360 (server "桃红蜂") to "Ong Hồng Đào" in btstore PET
 * (t_name, name). The client side is rename_pet83.py. Re-runnable.
 * Usage (in vht-logic, as pirate): php rename_pet83.php /home/pirate/rpcfw/data/btstore ; then kill -USR2 10
 */
$dir = rtrim($argv[1], '/');
$pet = unserialize(file_get_contents("$dir/PET"));
if (!is_array($pet)) { fwrite(STDERR, "cannot read PET\n"); exit(1); }
$ids = array_merge(array(83), range(108301, 108360));
$n = 0;
foreach ($ids as $id) {
	if (!isset($pet[$id])) { fwrite(STDERR, "no pet $id\n"); exit(1); }
	if ($pet[$id]['t_name'] !== 'Ong Hồng Đào' || $pet[$id]['name'] !== 'Ong Hồng Đào') ++$n;
	$pet[$id]['t_name'] = 'Ong Hồng Đào';
	$pet[$id]['name'] = 'Ong Hồng Đào';
}
file_put_contents("$dir/PET.tmp", serialize($pet));
rename("$dir/PET.tmp", "$dir/PET");
echo "PET: renamed $n of " . count($ids) . "\n";
