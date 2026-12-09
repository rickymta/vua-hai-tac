package game.items.framework.templates
{
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.interfaces.IDirectUseInterface;
   
   public class Template_DirectUse extends AbstractItemTemplate implements IDirectUseInterface, IBasicInterface
   {
      
      public function Template_DirectUse()
      {
         super();
      }
      
      public function get use_getBely_num() : int
      {
         return _xml.@use_getBely_num;
      }
      
      public function get addPeakFightHonor() : int
      {
         return _xml.@add_peakFight_honor;
      }
      
      public function get use_getGold_num() : int
      {
         return _xml.@use_getGold_num;
      }
      
      public function get use_getBlood_num() : int
      {
         return _xml.@use_getBlood_num;
      }
      
      public function get use_getMobility_num() : int
      {
         return _xml.@use_getMobility_num;
      }
      
      public function get use_getFood_num() : int
      {
         return _xml.@use_getFood_num;
      }
      
      public function get use_getPrestige_num() : int
      {
         return _xml.@use_getPrestige_num;
      }
      
      public function get use_getExperience_num() : int
      {
         return _xml.@use_getExperience_num;
      }
      
      public function get itemClass() : int
      {
         return _xml.@itemClass;
      }
      
      public function get id() : int
      {
         return _xml.@id;
      }
      
      public function get name() : String
      {
         return String(_xml.@name);
      }
      
      public function get info() : String
      {
         return _xml.@info;
      }
      
      public function get itemSmall() : String
      {
         return _xml.@itemSmall;
      }
      
      public function get itemBig() : String
      {
         return _xml.@itemBig;
      }
      
      public function get quality() : int
      {
         return _xml.@quality;
      }
      
      public function get sellable() : int
      {
         return _xml.@sellable;
      }
      
      public function get sellType() : int
      {
         return _xml.@sellType;
      }
      
      public function get sellNum() : int
      {
         return _xml.@sellNum;
      }
      
      public function get maxStacking() : int
      {
         return _xml.@maxStacking;
      }
      
      public function get canDestroy() : int
      {
         return _xml.@canDestroy;
      }
      
      public function get use_getStarstone_num() : int
      {
         return _xml.@use_getStarstone_num;
      }
      
      public function get smallSmallitem() : String
      {
         return _xml.@smallSmallitem;
      }
      
      public function get use_getHtid() : int
      {
         return _xml.@use_getHtid;
      }
      
      public function get use_getZhizuo_num() : int
      {
         return _xml.@use_getZhizuo_num;
      }
      
      public function get use_getXunbao_num() : int
      {
         return _xml.@use_getXunbao_num;
      }
      
      public function get use_getBoat_strong() : String
      {
         return _xml.@use_getBoat_strong;
      }
      
      public function get use_getElement_num() : int
      {
         return _xml.@use_getElement_num;
      }
      
      public function get use_getEnergy_num() : int
      {
         return _xml.@use_getEnergy_num;
      }
      
      public function get daimonappleDonation() : int
      {
         return _xml.@daimonappleDonation;
      }
      
      public function get use_getHonour_num() : int
      {
         return _xml.@use_getHonour_num;
      }
      
      public function get use_getPurplesoul_num() : int
      {
         return _xml.@use_getPurplesoul_num;
      }
      
      public function get use_getHtiditem_num() : String
      {
         return String(_xml.@use_getHtiditem_num);
      }
      
      public function get use_getExp_num() : int
      {
         return int(_xml.@use_getExp_num);
      }
      
      public function get use_getImprint_num() : int
      {
         return int(_xml.@use_getImprint_num);
      }
      
      public function get use_getGemjifen_num() : int
      {
         return int(_xml.@use_getGemjifen_num);
      }
      
      public function get specialefficiency() : String
      {
         return String(_xml.@specialefficiency);
      }
      
      public function get achievetitle() : int
      {
         return _xml.@achievetitle;
      }
      
      public function get use_getDomineer() : String
      {
         return _xml.@use_getDomineer;
      }
      
      public function get use_getBbscore() : int
      {
         return _xml.@use_getBbscore;
      }
      
      public function get use_getsealSoul() : int
      {
         return _xml.@use_getsealSoul;
      }
      
      public function get use_getZhizuored_num() : int
      {
         return _xml.@use_getZhizuored_num;
      }
      
      public function get use_getXunbaored_num() : int
      {
         return _xml.@use_getXunbaored_num;
      }
      
      public function get use_getMountsDecoration() : int
      {
         return _xml.@use_getMountsDecoration;
      }
      
      public function get split_getDecorationCrystal() : int
      {
         return _xml.@split_getDecorationCrystal;
      }
      
      public function get split_CostexpGetbellyGetcrystal() : Array
      {
         return String(_xml.@split_CostexpGetbellyGetcrystal).split("|");
      }
      
      public function get use_getCrystal() : int
      {
         return _xml.@use_getCrystal;
      }
      
      public function get use_getMerit() : int
      {
         return _xml.@use_getMerit;
      }
      
      public function get pillExp() : int
      {
         return _xml.@pillExp;
      }
      
      public function get use_getTechnology() : int
      {
         return _xml.@use_getTechnology;
      }
      
      public function get allblueDonateScore() : int
      {
         return _xml.@allblueDonateScore;
      }
      
      public function get item_choose() : String
      {
         return _xml.@item_choose;
      }
      
      public function get guildContributions() : int
      {
         return _xml.@guild_contributions;
      }
      
      public function get guildExp() : int
      {
         return _xml.@guild_exp;
      }
      
      public function get use_getGemessence() : int
      {
         return _xml.@use_getGemessence;
      }
      
      public function get use_minRoleLv() : int
      {
         return _xml.@use_minRoleLv;
      }
      
      public function get use_getZhangong() : int
      {
         return _xml.@use_getZhangong;
      }
      
      public function get use_getHeroscore() : int
      {
         return _xml.@use_getHeroscore;
      }
      
      public function get Can_Composite() : int
      {
         return _xml.@Can_Composite;
      }
      
      public function get use_getDemonKernel() : int
      {
         return _xml.@use_getDemonKernel;
      }
      
      public function get use_getElementExp() : int
      {
         return _xml.@use_getElementExp;
      }
      
      public function get use_getFame() : int
      {
         return _xml.@use_getFame;
      }
      
      public function get use_get_ele_energy() : int
      {
         return _xml.@use_get_ele_energy;
      }
      
      public function get use_get_green_soul() : int
      {
         return _xml.@use_get_green_soul;
      }
      
      public function get ust_get_gem_exp() : int
      {
         return _xml.@ust_get_gem_exp;
      }
      
      public function get isFuse() : int
      {
         return _xml.@isFuse;
      }
      
      public function get use_get_junior_num() : int
      {
         return _xml.@use_get_junior_num;
      }
      
      public function get use_get_senior_num() : int
      {
         return _xml.@use_get_senior_num;
      }
      
      public function get ust_get_jizhan_num() : int
      {
         return _xml.@ust_get_jizhan_num;
      }
      
      public function get addPeakFightDonate() : int
      {
         return _xml.@add_peakFight_donate;
      }
      
      public function get ust_get_daimon_exp() : int
      {
         return _xml.@ust_get_daimon_exp;
      }
      
      public function get ust_get_sad() : int
      {
         return _xml.@ust_get_sad;
      }
   }
}

