package game.items.framework.templates
{
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.interfaces.IGiftInterface;
   
   public class Template_Gift extends AbstractItemTemplate implements IGiftInterface, IBasicInterface
   {
      
      public function Template_Gift()
      {
         super();
      }
      
      public function get getItemsNum() : int
      {
         return _xml.@getItemsNum;
      }
      
      public function get addPeakFightHonor() : int
      {
         return _xml.@add_peakFight_honor;
      }
      
      public function get addPeakFightDonate() : int
      {
         return _xml.@add_peakFight_donate;
      }
      
      public function get resID1() : int
      {
         return _xml.@resID1;
      }
      
      public function get num1() : int
      {
         return _xml.@num1;
      }
      
      public function get resID2() : int
      {
         return _xml.@resID2;
      }
      
      public function get num2() : int
      {
         return _xml.@num2;
      }
      
      public function get resID3() : int
      {
         return _xml.@resID3;
      }
      
      public function get num3() : int
      {
         return _xml.@num3;
      }
      
      public function get resID4() : int
      {
         return _xml.@resID4;
      }
      
      public function get num4() : int
      {
         return _xml.@num4;
      }
      
      public function get resID5() : int
      {
         return _xml.@resID5;
      }
      
      public function get num5() : int
      {
         return _xml.@num5;
      }
      
      public function get resID6() : int
      {
         return _xml.@resID6;
      }
      
      public function get num6() : int
      {
         return _xml.@num6;
      }
      
      public function get resID7() : int
      {
         return _xml.@resID7;
      }
      
      public function get num7() : int
      {
         return _xml.@num7;
      }
      
      public function get resID8() : int
      {
         return _xml.@resID8;
      }
      
      public function get num8() : int
      {
         return _xml.@num8;
      }
      
      public function get resID9() : int
      {
         return _xml.@resID9;
      }
      
      public function get num9() : int
      {
         return _xml.@num9;
      }
      
      public function get resID10() : int
      {
         return _xml.@resID10;
      }
      
      public function get num10() : int
      {
         return _xml.@num10;
      }
      
      public function get delayOpenTime() : int
      {
         return _xml.@delayOpenTime;
      }
      
      public function get use_minRoleLv() : int
      {
         return _xml.@use_minRoleLv;
      }
      
      public function get use_maxRoleLv() : int
      {
         return _xml.@use_maxRoleLv;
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

