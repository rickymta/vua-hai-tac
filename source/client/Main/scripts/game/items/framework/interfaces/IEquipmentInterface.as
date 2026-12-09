package game.items.framework.interfaces
{
   public interface IEquipmentInterface
   {
      
      function get type() : int;
      
      function get lvLimit() : int;
      
      function get jobLimit() : int;
      
      function get baseLife() : int;
      
      function get basePhyAtt() : int;
      
      function get baseKilAtt() : int;
      
      function get baseMagAtt() : int;
      
      function get basePhyDef() : int;
      
      function get baseKilDef() : int;
      
      function get baseMagDef() : int;
      
      function get baseStr() : int;
      
      function get baseAgi() : int;
      
      function get baseInt() : int;
      
      function get baseHR() : int;
      
      function get baseFT() : int;
      
      function get baseDod() : int;
      
      function get baseBlo() : int;
      
      function get baseWinAtt() : int;
      
      function get baseThuAtt() : int;
      
      function get baseWatAtt() : int;
      
      function get baseFirAtt() : int;
      
      function get baseWinDef() : int;
      
      function get baseThuDef() : int;
      
      function get baseWatDef() : int;
      
      function get baseFirDef() : int;
      
      function get lifePL() : int;
      
      function get phyAttPL() : int;
      
      function get kilAttPL() : int;
      
      function get magAttPL() : int;
      
      function get phyDefPL() : int;
      
      function get kilDefPL() : int;
      
      function get magDefPL() : int;
      
      function get strengthenFeeID() : int;
      
      function get maxNumPotentiality() : int;
      
      function get slotsArr() : Array;
      
      function get randomPropertyRefreshable() : int;
      
      function get fixedPropertyRefreshable() : int;
      
      function get fixedPotentialityID() : int;
      
      function get randomPotentialityID() : int;
      
      function get time() : int;
      
      function get fix_fresh_costbelly() : int;
      
      function get random_fresh_costbelly() : int;
      
      function get splitID() : int;
      
      function get upID() : int;
      
      function get equip_needRebirthNum() : int;
      
      function get daimonappleDonation() : int;
      
      function get gildingRatio() : String;
      
      function get canGilding() : int;
      
      function get maxGildingLv() : int;
      
      function get gildingId() : int;
   }
}

