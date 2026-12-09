package game.items.framework.templates
{
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.interfaces.IShipEquipmentInterface;
   
   public class Template_ShipEquipment extends AbstractItemTemplate implements IShipEquipmentInterface, IBasicInterface
   {
      
      public function Template_ShipEquipment()
      {
         super();
      }
      
      public function get type() : int
      {
         return _xml.@type;
      }
      
      public function get addPeakFightHonor() : int
      {
         return _xml.@add_peakFight_honor;
      }
      
      public function get addPeakFightDonate() : int
      {
         return _xml.@add_peakFight_donate;
      }
      
      public function get lvLimit() : int
      {
         return _xml.@lvLimit;
      }
      
      public function get baseLife() : int
      {
         return _xml.@baseLife;
      }
      
      public function get basePhyAtt() : int
      {
         return _xml.@basePhyAtt;
      }
      
      public function get basePhyDef() : int
      {
         return _xml.@basePhyDef;
      }
      
      public function get baseHR() : int
      {
         return _xml.@baseHR;
      }
      
      public function get baseFT() : int
      {
         return _xml.@baseFT;
      }
      
      public function get baseDod() : int
      {
         return _xml.@baseDod;
      }
      
      public function get level() : int
      {
         return _xml.@level;
      }
      
      public function get canUpgrade() : int
      {
         return _xml.@canUpgrade;
      }
      
      public function get strengthenID() : int
      {
         return _xml.@strengthenID;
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

