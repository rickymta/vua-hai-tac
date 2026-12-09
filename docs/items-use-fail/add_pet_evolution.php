<?php
/**
 * Give the nine 8-star pets 200000-200008 an evolution chain (server side: btstore PET and PET_EVOLUTION).
 *
 * Why: these pets have evolution_id = their own id but no PET_EVOLUTION row (200005 has one pointing at
 * itself), and no next template exists, so they can never evolve. The client has the same gap.
 *
 * Chain: 60 evolutions per pet, modelled on the longest original chain (pet 82 -> 108201 ... 108260):
 *   stage 0 = the pet itself (2000kk), stage s = 210000 + k*100 + s (k = 0..8, s = 1..60).
 *   Stage s needs the same growth value and pet level as stage s of pet 82's chain.
 *   understand_init = base (200) + (pet 82 stage s understand_init - pet 82 stage 0 understand_init): 200 -> 243.
 *   Every other field is copied from the base pet. Each evolution also raises grow_up_lv by one, which raises
 *   the qualification cap by qualifications_up (260) x attr rate (MyPet::__getPetQualificationTop).
 *   The last stage gets a PET_EVOLUTION row with after_evolution_id 0 so "evolution is max" and the
 *   total_evolution_exp lookup both work.
 *
 * The result is deterministic from the base templates and pet 82's chain, so it can be re-run.
 * It also writes the stage table as JSON for the client script (add_pet_evolution_client.py).
 *
 * Usage (in vht-logic, as pirate): php add_pet_evolution.php /home/pirate/rpcfw/data/btstore <plan.json out>
 * php-fpm reads btstore at start: reload it after (kill -USR2 10).
 */
$dir = rtrim($argv[1], '/');
$planOut = $argv[2];
$pet = unserialize(file_get_contents("$dir/PET"));
$ev = unserialize(file_get_contents("$dir/PET_EVOLUTION"));
if (!is_array($pet) || !is_array($ev)) { fwrite(STDERR, "cannot read btstore\n"); exit(1); }

const STAGES = 60;

// Stage table from pet 82's chain.
$model = array();
$t = 82;
for ($s = 0; $s <= STAGES; ++$s) {
	if (!isset($pet[$t])) { fwrite(STDERR, "model chain broken at stage $s ($t)\n"); exit(1); }
	$row = array('und' => intval($pet[$t]['understand_init']));
	if ($s < STAGES) {
		$e = $ev[$pet[$t]['evolution_id']];
		$row['need_exp'] = intval($e['grow_up_need_exp']);
		$row['need_lv'] = intval($e['grow_up_need_lv']);
		$t = intval($e['after_evolution_id']);
	}
	$model[] = $row;
}
$und0 = $model[0]['und'];

function stageId($k, $s) { return $s == 0 ? 200000 + $k : 210000 + $k * 100 + $s; }

$plan = array('stages' => array(), 'pets' => array());
$total = 0;
for ($s = 0; $s <= STAGES; ++$s) {
	$plan['stages'][] = array(
		'stage' => $s,
		'und_add' => $model[$s]['und'] - $und0,
		'need_exp' => $s < STAGES ? $model[$s]['need_exp'] : 0,
		'need_lv' => $s < STAGES ? $model[$s]['need_lv'] : 0,
		'total_before' => $total,
	);
	if ($s < STAGES) $total += $model[$s]['need_exp'];
}

$newPets = 0;
for ($k = 0; $k <= 8; ++$k) {
	$base = 200000 + $k;
	if (!isset($pet[$base])) { fwrite(STDERR, "base pet $base missing\n"); exit(1); }
	$ids = array();
	for ($s = 0; $s <= STAGES; ++$s) {
		$id = stageId($k, $s);
		$ids[] = $id;
		if ($s > 0) {
			if (isset($pet[$id]) && strval($pet[$id]['reset_t_id']) !== strval($pet[$base]['reset_t_id'])) {
				fwrite(STDERR, "PET $id exists and is not ours\n"); exit(1);
			}
			$p = $pet[$base];
			$p['id'] = strval($id);
			$p['evolution_id'] = strval($id);
			$p['understand_init'] = strval(intval($pet[$base]['understand_init']) + $plan['stages'][$s]['und_add']);
			$pet[$id] = $p;
			++$newPets;
		}
		$st = $plan['stages'][$s];
		$ev[$id] = array(
			'id' => $id,
			't_name' => '',
			'grow_up_need_exp' => $st['need_exp'],
			'grow_up_need_lv' => $st['need_lv'],
			'after_evolution_id' => $s < STAGES ? stageId($k, $s + 1) : 0,
			'total_evolution_exp' => $st['total_before'],
		);
	}
	$plan['pets'][] = array('base' => $base, 'base_und' => intval($pet[$base]['understand_init']), 'ids' => $ids);
}

foreach (array('PET' => $pet, 'PET_EVOLUTION' => $ev) as $name => $data) {
	file_put_contents("$dir/$name.tmp", serialize($data));
	rename("$dir/$name.tmp", "$dir/$name");
}
file_put_contents($planOut, json_encode($plan));
echo "pets 200000-200008: " . $newPets . " stage templates, " . (9 * (STAGES + 1)) . " PET_EVOLUTION rows; plan -> $planOut\n";
