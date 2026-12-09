package game.items.framework.templates
{
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.interfaces.IPartnerDress;
   
   public class Template_PartnerDress extends AbstractItemTemplate implements IPartnerDress, IBasicInterface
   {
      
      public function Template_PartnerDress()
      {
         super();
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
      
      public function get is_special() : int
      {
         return _xml.@is_special;
      }
      
      public function get dressHero() : int
      {
         return _xml.@dressHero;
      }
      
      public function get improveProperty() : String
      {
         return _xml.@improveProperty;
      }
      
      public function get grownUp() : String
      {
         return _xml.@grownUp;
      }
      
      public function get strengthId() : int
      {
         return _xml.@strengthId;
      }
      
      public function get canSplit() : Boolean
      {
         return _xml.@canSplit;
      }
      
      public function get mist_level() : int
      {
         return _xml.@mist_level;
      }
      
      public function get mist_level_open() : Array
      {
         return String(_xml.@mist_level_open).split("|");
      }
      
      public function get mist_level_open_num() : Array
      {
         return String(_xml.@mist_level_open_num).split("|");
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
      
      public function get itemClass() : int
      {
         return _xml.@itemClass;
      }
      
      public function get smallSmallitem() : String
      {
         return _xml.@smallSmallitem;
      }
      
      public function get canDestroy() : int
      {
         return _xml.@canDestroy;
      }
      
      public function get daimonappleDonation() : int
      {
         return _xml.@daimonappleDonation;
      }
      
      public function get addPeakFightDonate() : int
      {
         return _xml.@add_peakFight_donate;
      }
      
      public function get addPeakFightHonor() : int
      {
         return _xml.@add_peakFight_honor;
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
         return _xml.@guildContributions;
      }
      
      public function get guildExp() : int
      {
         return _xml.@guildExp;
      }
      
      public function get Can_Composite() : int
      {
         return _xml.@isFuse;
      }
      
      public function get isFuse() : int
      {
         return _xml.@isFuse;
      }
      
      public function get type() : int
      {
         return 1;
      }
   }
}

