package game.items.framework.templates
{
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.interfaces.IDressInterface;
   
   public class Template_Dress extends AbstractItemTemplate implements IDressInterface, IBasicInterface
   {
      
      public function Template_Dress()
      {
         super();
      }
      
      public function get isChangeModel() : int
      {
         return _xml.@isChangeModel;
      }
      
      public function get addPeakFightHonor() : int
      {
         return _xml.@add_peakFight_honor;
      }
      
      public function get lvLimit() : int
      {
         return _xml.@lvLimit;
      }
      
      public function get splitID() : int
      {
         return _xml.@splitID;
      }
      
      public function get dressType() : int
      {
         return _xml.@dressType;
      }
      
      public function get canDressHero() : String
      {
         return _xml.@canDressHero;
      }
      
      public function get heroMaterialTo() : String
      {
         return _xml.@heroMaterialTo;
      }
      
      public function get improveProperty() : String
      {
         return _xml.@improveProperty;
      }
      
      public function get showEver() : int
      {
         return _xml.@showEver;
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
      
      public function get type() : int
      {
         return _xml.@type;
      }
      
      public function get bornLevel() : int
      {
         return _xml.@bornLevel;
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
      
      public function get addPeakFightDonate() : int
      {
         return _xml.@add_peakFight_donate;
      }
   }
}

