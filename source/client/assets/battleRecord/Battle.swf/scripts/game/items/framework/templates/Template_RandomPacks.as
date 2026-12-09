package game.items.framework.templates
{
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.interfaces.IRandomPacksInterface;
   
   public class Template_RandomPacks extends AbstractItemTemplate implements IRandomPacksInterface, IBasicInterface
   {
      
      public function Template_RandomPacks()
      {
         super();
      }
      
      public function get delayOpenTime() : int
      {
         return _xml.@delayOpenTime;
      }
      
      public function get addPeakFightHonor() : int
      {
         return _xml.@add_peakFight_honor;
      }
      
      public function get addPeakFightDonate() : int
      {
         return _xml.@add_peakFight_donate;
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
      
      public function get dropID() : int
      {
         return _xml.@dropID;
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
      
      public function get specialefficiency() : String
      {
         return String(_xml.@specialefficiency);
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

