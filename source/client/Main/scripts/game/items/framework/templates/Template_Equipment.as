package game.items.framework.templates
{
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.interfaces.IEquipmentInterface;
   
   public class Template_Equipment extends AbstractItemTemplate implements IEquipmentInterface, IBasicInterface
   {
      
      public function Template_Equipment()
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
      
      public function get jobLimit() : int
      {
         return _xml.@jobLimit;
      }
      
      public function get baseLife() : int
      {
         return _xml.@baseLife;
      }
      
      public function get basePhyAtt() : int
      {
         return _xml.@basePhyAtt;
      }
      
      public function get baseKilAtt() : int
      {
         return _xml.@baseKilAtt;
      }
      
      public function get baseMagAtt() : int
      {
         return _xml.@baseMagAtt;
      }
      
      public function get basePhyDef() : int
      {
         return _xml.@basePhyDef;
      }
      
      public function get baseKilDef() : int
      {
         return _xml.@baseKilDef;
      }
      
      public function get baseMagDef() : int
      {
         return _xml.@baseMagDef;
      }
      
      public function get baseStr() : int
      {
         return _xml.@baseStr;
      }
      
      public function get baseAgi() : int
      {
         return _xml.@baseAgi;
      }
      
      public function get baseInt() : int
      {
         return _xml.@baseInt;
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
      
      public function get baseBlo() : int
      {
         return _xml.@baseBlo;
      }
      
      public function get baseWinAtt() : int
      {
         return _xml.@baseWinAtt;
      }
      
      public function get baseThuAtt() : int
      {
         return _xml.@baseThuAtt;
      }
      
      public function get baseWatAtt() : int
      {
         return _xml.@baseWatAtt;
      }
      
      public function get baseFirAtt() : int
      {
         return _xml.@baseFirAtt;
      }
      
      public function get baseWinDef() : int
      {
         return _xml.@baseWinDef;
      }
      
      public function get baseThuDef() : int
      {
         return _xml.@baseThuDef;
      }
      
      public function get baseWatDef() : int
      {
         return _xml.@baseWatDef;
      }
      
      public function get baseFirDef() : int
      {
         return _xml.@baseFirDef;
      }
      
      public function get lifePL() : int
      {
         return _xml.@lifePL;
      }
      
      public function get phyAttPL() : int
      {
         return _xml.@phyAttPL;
      }
      
      public function get kilAttPL() : int
      {
         return _xml.@kilAttPL;
      }
      
      public function get magAttPL() : int
      {
         return _xml.@magAttPL;
      }
      
      public function get phyDefPL() : int
      {
         return _xml.@phyDefPL;
      }
      
      public function get kilDefPL() : int
      {
         return _xml.@kilDefPL;
      }
      
      public function get magDefPL() : int
      {
         return _xml.@magDefPL;
      }
      
      public function get strengthenFeeID() : int
      {
         return _xml.@strengthenFeeID;
      }
      
      public function get maxNumPotentiality() : int
      {
         return _xml.@maxNumPotentiality;
      }
      
      public function get slotsArr() : Array
      {
         return String(_xml.@slotsArr).split(",");
      }
      
      public function get randomPropertyRefreshable() : int
      {
         return _xml.@randomPropertyRefreshable;
      }
      
      public function get fixedPropertyRefreshable() : int
      {
         return _xml.@fixedPropertyRefreshable;
      }
      
      public function get fixedPotentialityID() : int
      {
         return _xml.@fixedPotentialityID;
      }
      
      public function get randomPotentialityID() : int
      {
         return _xml.@randomPotentialityID;
      }
      
      public function get time() : int
      {
         return _xml.@time;
      }
      
      public function get fix_fresh_costbelly() : int
      {
         return _xml.@fix_fresh_costbelly;
      }
      
      public function get random_fresh_costbelly() : int
      {
         return _xml.@random_fresh_costbelly;
      }
      
      public function get splitID() : int
      {
         return _xml.@splitID;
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
      
      public function get upID() : int
      {
         return _xml.@upID;
      }
      
      public function get smallSmallitem() : String
      {
         return _xml.@smallSmallitem;
      }
      
      public function get equip_needRebirthNum() : int
      {
         return _xml.@equip_needRebirthNum;
      }
      
      public function get daimonappleDonation() : int
      {
         return _xml.@daimonappleDonation;
      }
      
      public function get gildingRatio() : String
      {
         return _xml.@gildingRatio;
      }
      
      public function get canGilding() : int
      {
         return _xml.@canGilding;
      }
      
      public function get maxGildingLv() : int
      {
         return _xml.@maxGildingLv;
      }
      
      public function get gildingId() : int
      {
         return _xml.@gildingId;
      }
      
      public function get suit_id() : int
      {
         return int(_xml.@suits);
      }
      
      public function get pillExp() : int
      {
         return _xml.@pillExp;
      }
      
      public function get allblueDonateScore() : int
      {
         return _xml.@allblueDonateScore;
      }
      
      public function get isDarkGold() : int
      {
         return _xml.@isDarkGold;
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

