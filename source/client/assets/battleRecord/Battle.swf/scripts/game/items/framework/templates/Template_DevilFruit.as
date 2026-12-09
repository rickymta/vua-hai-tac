package game.items.framework.templates
{
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.interfaces.IDevilFruitInterface;
   
   public class Template_DevilFruit extends AbstractItemTemplate implements IDevilFruitInterface, IBasicInterface
   {
      
      public function Template_DevilFruit()
      {
         super();
      }
      
      public function get numProperties() : int
      {
         return _xml.@numProperties;
      }
      
      public function get addPeakFightHonor() : int
      {
         return _xml.@add_peakFight_honor;
      }
      
      public function get property1() : int
      {
         return _xml.@property1;
      }
      
      public function get value1() : int
      {
         return _xml.@value1;
      }
      
      public function get property2() : int
      {
         return _xml.@property2;
      }
      
      public function get value2() : int
      {
         return _xml.@value2;
      }
      
      public function get property3() : int
      {
         return _xml.@property3;
      }
      
      public function get value3() : int
      {
         return _xml.@value3;
      }
      
      public function get property4() : int
      {
         return _xml.@property4;
      }
      
      public function get value4() : int
      {
         return _xml.@value4;
      }
      
      public function get property5() : int
      {
         return _xml.@property5;
      }
      
      public function get value5() : int
      {
         return _xml.@value5;
      }
      
      public function get property6() : int
      {
         return _xml.@property6;
      }
      
      public function get value6() : int
      {
         return _xml.@value6;
      }
      
      public function get property7() : int
      {
         return _xml.@property7;
      }
      
      public function get value7() : int
      {
         return _xml.@value7;
      }
      
      public function get property8() : int
      {
         return _xml.@property8;
      }
      
      public function get value8() : int
      {
         return _xml.@value8;
      }
      
      public function get property9() : int
      {
         return _xml.@property9;
      }
      
      public function get value9() : int
      {
         return _xml.@value4;
      }
      
      public function get property10() : int
      {
         return _xml.@property10;
      }
      
      public function get value10() : int
      {
         return _xml.@value10;
      }
      
      public function get use_needItem() : int
      {
         return _xml.@use_needItem;
      }
      
      public function get use_needNum() : int
      {
         return _xml.@use_needNum;
      }
      
      public function get use_costBely() : int
      {
         return _xml.@use_costBely;
      }
      
      public function get use_costGold() : int
      {
         return _xml.@use_costGold;
      }
      
      public function get fixedSkills() : Array
      {
         return String(_xml.@fixedSkills).split(",");
      }
      
      public function get canDeleted() : int
      {
         return _xml.@canDeleted;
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
      
      public function get smallSmallitem() : String
      {
         return _xml.@smallSmallitem;
      }
      
      public function get daimonappleDonation() : int
      {
         return _xml.@daimonappleDonation;
      }
      
      public function get pillExp() : int
      {
         return _xml.@pillExp;
      }
      
      public function getLv_addValue(param1:int) : int
      {
         return int(_xml.attribute("lv_addValue_" + param1));
      }
      
      public function get can_equipSlot() : String
      {
         return _xml.@can_equipSlot;
      }
      
      public function get up_skills() : String
      {
         return _xml.@up_skills;
      }
      
      public function get exp_eat() : int
      {
         return _xml.@exp_eat;
      }
      
      public function get canUp() : int
      {
         return _xml.@canUp;
      }
      
      public function get up_id() : int
      {
         return _xml.@up_id;
      }
      
      public function get max_lv() : int
      {
         return _xml.@max_lv;
      }
      
      public function getInfoByLv(param1:int) : String
      {
         return _xml.attribute("info_" + param1);
      }
      
      public function get samePropertyId() : String
      {
         return String(_xml.@samePropertyId);
      }
      
      public function get sameEffectId() : String
      {
         return String(_xml.@sameEffectId);
      }
      
      public function get effectType() : String
      {
         return String(_xml.@effectType);
      }
      
      public function get decompose_need_prestige() : Array
      {
         return String(_xml.@decompose_need_prestige).split("|");
      }
      
      public function get allblueDonateScore() : int
      {
         return _xml.@allblueDonateScore;
      }
      
      public function get guildContributions() : int
      {
         return _xml.@guild_contributions;
      }
      
      public function get guildExp() : int
      {
         return _xml.@guild_exp;
      }
      
      public function get Can_Composite() : int
      {
         return _xml.@Can_Composite;
      }
      
      public function get can_fining() : String
      {
         return _xml.@can_fining;
      }
      
      public function get fine_property_num() : int
      {
         return _xml.@fine_property_num;
      }
      
      public function get fine_property1() : int
      {
         return _xml.@fine_property1;
      }
      
      public function get fine_value1() : int
      {
         return _xml.@fine_value1;
      }
      
      public function get fine_property2() : int
      {
         return _xml.@fine_property2;
      }
      
      public function get fine_value2() : int
      {
         return _xml.@fine_value2;
      }
      
      public function get fine_property3() : int
      {
         return _xml.@fine_property3;
      }
      
      public function get fine_value3() : int
      {
         return _xml.@fine_value3;
      }
      
      public function get fine_property4() : int
      {
         return _xml.@fine_property4;
      }
      
      public function get fine_value4() : int
      {
         return _xml.@fine_value4;
      }
      
      public function get fine_property5() : int
      {
         return _xml.@fine_property5;
      }
      
      public function get fine_value5() : int
      {
         return _xml.@fine_value5;
      }
      
      public function get mist_level_limit() : Array
      {
         var _loc1_:String = _xml.@mist_level_limit;
         if(_loc1_ == "")
         {
            return [];
         }
         return _loc1_.split("|");
      }
      
      public function get mist_property1() : int
      {
         return _xml.@mist_property1;
      }
      
      public function get mist_value1() : String
      {
         return _xml.@mist_value1;
      }
      
      public function get mist_skill1() : Array
      {
         return _xml.@mist_skill1;
      }
      
      public function get mist_skillitem1() : Array
      {
         return _xml.@mist_skillitem1;
      }
      
      public function get mist_dem1() : String
      {
         return _xml.@mist_dem1;
      }
      
      public function get mist_property2() : int
      {
         return _xml.@mist_property2;
      }
      
      public function get mist_value2() : String
      {
         return _xml.@mist_value2;
      }
      
      public function get mist_skill2() : Array
      {
         return _xml.@mist_skill2;
      }
      
      public function get mist_skillitem2() : Array
      {
         return _xml.@mist_skillitem2;
      }
      
      public function get mist_dem2() : String
      {
         return _xml.@mist_dem2;
      }
      
      public function get mist_property3() : int
      {
         return _xml.@mist_property3;
      }
      
      public function get mist_value3() : String
      {
         return _xml.@mist_value3;
      }
      
      public function get mist_skill3() : Array
      {
         return _xml.@mist_skill3;
      }
      
      public function get mist_skillitem3() : Array
      {
         return _xml.@mist_skillitem3;
      }
      
      public function get mist_dem3() : String
      {
         return _xml.@mist_dem3;
      }
      
      public function get mist_property4() : int
      {
         return _xml.@mist_property4;
      }
      
      public function get mist_value4() : String
      {
         return _xml.@mist_value4;
      }
      
      public function get mist_skill4() : Array
      {
         return _xml.@mist_skill4;
      }
      
      public function get mist_skillitem4() : Array
      {
         return _xml.@mist_skillitem4;
      }
      
      public function get mist_dem4() : String
      {
         return _xml.@mist_dem4;
      }
      
      public function get mist_property5() : int
      {
         return _xml.@mist_property5;
      }
      
      public function get mist_value5() : String
      {
         return _xml.@mist_value5;
      }
      
      public function get mist_skill5() : Array
      {
         return _xml.@mist_skill5;
      }
      
      public function get mist_skillitem5() : Array
      {
         return _xml.@mist_skillitem5;
      }
      
      public function get mist_dem5() : String
      {
         return _xml.@mist_dem5;
      }
      
      public function get fine_cost_materal() : Array
      {
         var _loc1_:String = _xml.@fine_cost_materal;
         if(_loc1_ == "")
         {
            return [];
         }
         return _loc1_.split(",");
      }
      
      public function get fine_max_lv() : int
      {
         return _xml.@fine_max_lv;
      }
      
      public function getFineLv_addValue(param1:int) : int
      {
         return int(_xml.attribute("fine_lv_addValue_" + param1));
      }
      
      public function get isFuse() : int
      {
         return _xml.@isFuse;
      }
      
      public function get addPeakFightDonate() : int
      {
         return _xml.@add_peakFight_donate;
      }
   }
}

