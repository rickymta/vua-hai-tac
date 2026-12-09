package game.items.framework.templates
{
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.interfaces.IElementInterface;
   
   public class Template_Element extends AbstractItemTemplate implements IElementInterface, IBasicInterface
   {
      
      public function Template_Element()
      {
         super();
      }
      
      public function get addPeakFightHonor() : int
      {
         return _xml.@add_peakFight_honor;
      }
      
      public function get addPeakFightDonate() : int
      {
         return _xml.@add_peakFight_donate;
      }
      
      public function get numProperties() : int
      {
         return _xml.@numProperties;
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
         return _xml.@value9;
      }
      
      public function get property10() : int
      {
         return _xml.@property10;
      }
      
      public function get value10() : int
      {
         return _xml.@value10;
      }
      
      public function get lv_addValue_1() : Number
      {
         return _xml.@lv_addValue_1;
      }
      
      public function get lv_addValue_2() : Number
      {
         return _xml.@lv_addValue_2;
      }
      
      public function get lv_addValue_3() : Number
      {
         return _xml.@lv_addValue_3;
      }
      
      public function get lv_addValue_4() : Number
      {
         return _xml.@lv_addValue_4;
      }
      
      public function get lv_addValue_5() : Number
      {
         return _xml.@lv_addValue_5;
      }
      
      public function get lv_addValue_6() : Number
      {
         return _xml.@lv_addValue_6;
      }
      
      public function get lv_addValue_7() : Number
      {
         return _xml.@lv_addValue_7;
      }
      
      public function get lv_addValue_8() : Number
      {
         return _xml.@lv_addValue_8;
      }
      
      public function get lv_addValue_9() : Number
      {
         return _xml.@lv_addValue_9;
      }
      
      public function get lv_addValue_10() : Number
      {
         return _xml.@lv_addValue_10;
      }
      
      public function get fixedSkills() : Array
      {
         return String(_xml.@fixedSkills).split("|");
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
      
      public function get property_value() : Array
      {
         return String(_xml.@property_value).split("|");
      }
      
      public function get sameEffectId() : Array
      {
         return String(_xml.@sameEffectId).split("|");
      }
      
      public function get type() : int
      {
         return _xml.@type;
      }
      
      public function get lvLimit() : int
      {
         return _xml.@levelLimit;
      }
      
      public function get equip_needRebirthNum() : int
      {
         return _xml.@needRebirthNum;
      }
      
      public function get effectType() : int
      {
         return _xml.@effectType;
      }
      
      public function get skillName() : String
      {
         return _xml.@skillName;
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
      
      public function get smallSmallitem() : String
      {
         return _xml.@smallSmallitem;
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
      
      public function get daimonappleDonation() : int
      {
         return _xml.@daimonappleDonation;
      }
      
      public function get pillExp() : int
      {
         return _xml.@pillExp;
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
      
      public function get isFuse() : int
      {
         return _xml.@isFuse;
      }
   }
}

