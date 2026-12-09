<?php
// CHỈ ĐỌC: mô phỏng daimonAppleFuseAll, không ghi gì
require '/home/pirate/admin/lib/Rpcfw.php'; Rpcfw::boot();
register_shutdown_function(function(){ $e=error_get_last(); if($e && $e['type']!=32) echo "LAST ERROR: ".print_r($e,1); });
$uid = intval($argv[1]);
RPCContext::getInstance()->setSession('global.uid',$uid);
$user = EnUser::getUserObj($uid);
$all = $user->getHeroManager()->getArrRctAttr();
$targets = array();
foreach ($all as $h=>$a) if (!empty($a['va_hero']['daimonApple'])) foreach ($a['va_hero']['daimonApple'] as $pos=>$iid) if ($iid) {
  $it = ItemManager::getInstance()->getItem($iid);
  if ($it && $it->getItemTemplateID()==82704) { $targets[]=$iid; echo "hero $h pos $pos Griffin $iid q=".$it->getItemQuality()." lv=".$it->getLevel()." exp=".var_export($it->getExp(),1)." maxexp=".$it->getMaxLevelExp()."\n"; }
}
$bag = BagManager::getInstance()->getBag();
$ids = $bag->getItemIdsByItemType(ItemDef::ITEM_DAIMONAPPLE);
echo "bag apples: ".count($ids)."\n";
foreach ($targets as $tid) {
 $item = ItemManager::getInstance()->getItem($tid); $exp=0; $n=0;
 foreach ($ids as $fid) { if ($fid==$tid) continue; $f = ItemManager::getInstance()->getItem($fid); if ($f===NULL) { echo "NULL $fid\n"; continue; }
   try { $lv=$f->getLevel(); } catch (Exception $e) { echo "getLevel EXC $fid tpl ".$f->getItemTemplateID()." ".$e->getMessage()."\n"; continue; }
   if ($lv > 0) continue; if ($item->getItemQuality() <= $f->getItemQuality()) continue; if ($f->getItemQuality() >= 6) continue;
   $fe = $f->getFuseExp(); $exp += $fe; $n++; echo "  fodder $fid tpl=".$f->getItemTemplateID()." q=".$f->getItemQuality()." itemexp=".var_export($f->getExp(),1)." fuse=$fe
"; if (!is_numeric($fe)) echo "nonnumeric fuse exp $fid\n"; }
 $max=$item->getMaxLevelExp(); $all2=$item->getExp()+$exp;
 echo "target $tid: fodder=$n exp=$exp all=$all2 max=$max over=".($all2-$max)."\n";
}
var_dump(AppleFactoryDao::get($uid, array('apple_experience')));
