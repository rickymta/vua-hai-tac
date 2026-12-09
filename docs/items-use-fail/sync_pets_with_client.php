<?php
/**
 * Make the server's 8-star pets match the client, and add every pet the client has and the server lacked
 * (Onimaru Vệ Hồ, Dực Long Ancalagon, the "Pet dự bị" placeholders, Đại Địa Thiểm Trư, Carrot Nguyệt Sư).
 *
 * Input: the JSON spec written by pets_from_client.py (client pet.xml / pet_growup.xml / pet_skill.xml /
 * itemconfig.xml data). Writes btstore PET, PET_EVOLUTION, PET_SKILL, ITEMS.
 *
 * PET, client -> server field (same column order as module/pet/scripts/Pet.scirpt.php):
 *   base_sellValue sell_belly, reset_needID reset_t_id, base_comprehend understand_init,
 *   grow_comprehend understand_grow, maxSkillLv limit_lv, natural_skills innate_skill_id,
 *   initSkills/initSkillLv init_skill_ids/init_skill_lvs, canLearnSkills can_acquire_skills,
 *   maxSkillSlot skill_limit, initSkillSlot init_skill_num, pet_quality_baseValue qualifications_base,
 *   pet_quality_upValue qualifications_up, str/agi/int/body_qualityRate pow/sen/int/phy_attr,
 *   strenFoods need_fishes, att_rate/def_rate/life_rate atk/def/hp, followMinLen center, expUpgradeID lv_up_exp_id.
 * Kept on the server for pets it already has:
 *   quality (client 8 = server 7: PET_REPRODUCE is keyed by the quality sum of two pets and only goes to 14),
 *   evolution_id (the server numbers its evolution rows its own way), names/images.
 * skill_lv_up_weight is indexed by skill level (0..limit_lv) and skill_num_plus_weight by skill count
 * (0..skill_limit-1): both are extended with their last weight when the limits go up.
 *
 * New pets (_new in the spec): every field from the client; quality as the client, 8 stored as 7 (see above);
 * evolution_id = petUpID (a petUpID with no pet_growup row is kept, like the server's own pets that cannot evolve);
 * weights copied from pet 200006 (quality 7) or the server's first pet of the same quality, then extended.
 * PET_EVOLUTION rows from pet_growup.xml (upNeedValue, upNeedLv, upedPetID, grow_allExp).
 * PET_SKILL: attrID/attrLv = client changePropertyID/increasePerLv for every skill these pets use
 * (adds 4014-4022, changes the ones that differ).
 * ITEMS: the new pets' eggs the server lacked (type 11, shaped like 110228; petEggType 1 hatches a pet,
 * 0 a co-pet, as the client says).
 *
 * Deterministic from the spec and the current btstore, so it can be re-run.
 * Usage (in vht-logic, as pirate): php sync_pets_with_client.php /home/pirate/rpcfw/data/btstore spec.json
 * Reload php-fpm after (kill -USR2 10).
 */
$dir = rtrim($argv[1], '/');
$spec = json_decode(file_get_contents($argv[2]), true);
$pet = unserialize(file_get_contents("$dir/PET"));
$ev = unserialize(file_get_contents("$dir/PET_EVOLUTION"));
$sk = unserialize(file_get_contents("$dir/PET_SKILL"));
$items = unserialize(file_get_contents("$dir/ITEMS"));
if (!is_array($spec) || !is_array($pet) || !is_array($ev) || !is_array($sk) || !is_array($items)) {
	fwrite(STDERR, "cannot read input\n"); exit(1);
}

function ints($s) { return array_map('intval', explode(',', $s)); }

function fishes($s)
{
	// Same parse as Pet.scirpt.php: "value|key,..." -> array(key => value), later keys win.
	$a = array();
	foreach (explode(',', $s) as $w) { $t = explode('|', $w); $a[$t[1]] = intval($t[0]); }
	return $a;
}

function extendTo($arr, $n)
{
	$arr = array_values((array) $arr);
	$last = end($arr);
	while (count($arr) < $n) $arr[] = $last;
	return $arr;
}

function clientFields($c)
{
	$f = array(
		'sell_belly' => $c['base_sellValue'],
		'reset_t_id' => $c['reset_needID'],
		'understand_init' => $c['base_comprehend'],
		'understand_grow' => $c['grow_comprehend'],
		'limit_lv' => $c['maxSkillLv'],
		'innate_skill_id' => $c['natural_skills'],
		'init_skill_ids' => ints($c['initSkills']),
		'init_skill_lvs' => ints($c['initSkillLv']),
		'can_acquire_skills' => ints($c['canLearnSkills']),
		'skill_limit' => $c['maxSkillSlot'],
		'init_skill_num' => $c['initSkillSlot'],
		'qualifications_base' => $c['pet_quality_baseValue'],
		'qualifications_up' => $c['pet_quality_upValue'],
		'pow_attr' => $c['str_qualityRate'],
		'sen_attr' => $c['agi_qualityRate'],
		'int_attr' => $c['int_qualityRate'],
		'phy_attr' => $c['body_qualityRate'],
		'need_fishes' => fishes($c['strenFoods']),
		'atk' => $c['att_rate'],
		'def' => $c['def_rate'],
		'hp' => $c['life_rate'],
		'center' => $c['followMinLen'],
		'lv_up_exp_id' => $c['expUpgradeID'],
	);
	$f['init_skill'] = array();
	foreach ($f['init_skill_ids'] as $i => $id) $f['init_skill'][$id] = $f['init_skill_lvs'][$i];
	return $f;
}

$weightModel = array();
$sorted = $pet; ksort($sorted);
foreach ($sorted as $id => $p) {
	if (!isset($spec['pets'][$id]['_new']) && !isset($weightModel[$p['quality']])) $weightModel[$p['quality']] = $p;
}
$weightModel[7] = $pet[200006];
$synced = 0; $added = 0; $fieldChanges = 0;
foreach ($spec['pets'] as $pid => $c) {
	$pid = intval($pid);
	$f = clientFields($c);
	if (empty($c['_new'])) {
		$p = $pet[$pid];
		foreach ($f as $k => $v) {
			if (json_encode($p[$k]) !== json_encode($v) && !(is_scalar($v) && strval($p[$k]) === strval($v))) ++$fieldChanges;
			$p[$k] = $v;
		}
		++$synced;
	} else {
		$q = strval(min(intval($c['quality']), 7));
		$m = $weightModel[$q];
		$p = array(
			'id' => strval($pid), 't_name' => $c['name'], 'name' => $c['name'], 'detail' => $c['description'],
			'act_id' => $c['action_tempID'], 'img_1' => $c['icon'], 'img_2' => $c['halfBody'], 'img_3' => $c['body'],
			'quality' => $q, 'innate_skill_lv' => '1',
			'skill_lv_up_weight' => $m['skill_lv_up_weight'],
			'skill_num_plus_weight' => $m['skill_num_plus_weight'],
			'evolution_id' => $c['petUpID'], 'swallow_exp' => '',
		);
		foreach ($f as $k => $v) $p[$k] = $v;
		++$added;
	}
	if (empty($c['_new'])) {
		$p['skill_lv_up_weight'] = extendTo($p['skill_lv_up_weight'], intval($p['limit_lv']) + 1);
		$p['skill_num_plus_weight'] = extendTo($p['skill_num_plus_weight'], intval($p['skill_limit']));
	} else {
		// Exactly what the limits need (at least the server's usual 14), so the result does not depend on
		// whether pet 200006 was already synced.
		$p['skill_lv_up_weight'] = array_slice(extendTo($p['skill_lv_up_weight'], 99), 0, max(14, intval($p['limit_lv']) + 1));
		$p['skill_num_plus_weight'] = array_slice(extendTo($p['skill_num_plus_weight'], 99), 0, max(14, intval($p['skill_limit'])));
	}
	$pet[$pid] = $p;
}

$evRows = 0; $evChanged = array();
foreach ($spec['growup'] as $id => $g) {
	$old = isset($ev[intval($id)]) ? json_encode($ev[intval($id)]) : null;
	$ev[intval($id)] = array(
		'id' => intval($id), 't_name' => '',
		'grow_up_need_exp' => intval($g['upNeedValue']), 'grow_up_need_lv' => intval($g['upNeedLv']),
		'after_evolution_id' => intval($g['upedPetID']), 'total_evolution_exp' => intval($g['grow_allExp']),
	);
	++$evRows;
	if ($old !== null && $old !== json_encode($ev[intval($id)])) $evChanged[] = $id;
}
// Every evolution target must exist.
foreach ($spec['pets'] as $pid => $c) {
	$e = $pet[intval($pid)]['evolution_id'];
	if (isset($ev[$e]) && !empty($ev[$e]['after_evolution_id']) && !isset($pet[$ev[$e]['after_evolution_id']])) {
		fwrite(STDERR, "pet $pid evolves to missing pet {$ev[$e]['after_evolution_id']}\n"); exit(1);
	}
}

$skChanged = array();
foreach ($spec['skills'] as $sid => $s) {
	$sid = intval($sid);
	$a = explode('|', $s['changePropertyID']);
	$v = explode('|', $s['increasePerLv']);
	if (count($a) != count($v)) { fwrite(STDERR, "skill $sid: attr/value count differ\n"); exit(1); }
	$cur = isset($sk[$sid]) ? $sk[$sid] : array('id' => $sid, 't_name' => 0, 'name' => 0, 'ico' => 0, 'detail' => 0);
	if (!isset($sk[$sid]) || array_values((array)$cur['attrID']) !== $a || array_values((array)$cur['attrLv']) !== $v) {
		$skChanged[] = $sid . (isset($sk[$sid]) ? '' : '+');
	}
	$cur['attrID'] = $a;
	$cur['attrLv'] = $v;
	$sk[$sid] = $cur;
}

foreach ($spec['items'] as $iid => $c) {
	$iid = intval($iid);
	$it = $items[110228];
	$it['item_template_id'] = $iid;
	$it['item_quality'] = intval($c['quality']);
	$it['sell'] = intval($c['sellable']);
	$it['sell_type'] = intval($c['sellType']);
	$it['sell_price'] = intval($c['sellNum']);
	$it['stackable'] = intval($c['maxStacking']);
	$it['destory'] = intval($c['canDestroy']);
	$it['petEggType'] = intval($c['petEggType']);
	$it['daimonapple_donation'] = intval($c['daimonappleDonation']);
	$it['use_info'] = array('use_pet_template_id' => intval($c['use_getItem']),
		'use_req_user_level' => array(intval($c['lvLimit']), 201));
	if (!isset($pet[intval($c['use_getItem'])])) { fwrite(STDERR, "egg $iid gives missing pet\n"); exit(1); }
	$items[$iid] = $it;
}

foreach (array('PET' => $pet, 'PET_EVOLUTION' => $ev, 'PET_SKILL' => $sk, 'ITEMS' => $items) as $name => $data) {
	file_put_contents("$dir/$name.tmp", serialize($data));
	rename("$dir/$name.tmp", "$dir/$name");
}
echo "PET: synced $synced 8-star pets ($fieldChanges field changes), added $added; PET_EVOLUTION: $evRows rows (changed existing: " . implode(',', $evChanged) . "); "
	. "PET_SKILL changed/added: " . implode(',', $skChanged) . "; ITEMS: " . implode(',', array_keys($spec['items'])) . "\n";
