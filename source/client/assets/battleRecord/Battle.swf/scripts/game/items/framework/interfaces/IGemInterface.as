package game.items.framework.interfaces
{
   public interface IGemInterface
   {
      
      function get targetType() : Array;
      
      function get numProperties() : int;
      
      function get property1() : int;
      
      function get value1() : int;
      
      function get property2() : int;
      
      function get value2() : int;
      
      function get property3() : int;
      
      function get value3() : int;
      
      function get costBely() : int;
      
      function get costGold() : int;
      
      function get splitCostGold() : int;
      
      function get splitCostBely() : int;
      
      function get maxLevel() : int;
      
      function get baseValue() : int;
      
      function get upgradeID() : int;
      
      function get property1_grow() : int;
      
      function get property2_grow() : int;
      
      function get property3_grow() : int;
      
      function get stone_png() : String;
      
      function get daimonappleDonation() : int;
      
      function get imprintLevel() : String;
      
      function get qualityId() : Array;
      
      function get imprintcost() : Array;
      
      function get succinct() : Array;
      
      function get succinctCost() : Array;
      
      function get goldtCost() : Array;
      
      function get max_sealLayer() : int;
      
      function get openSealNeedReinforce_lv() : Array;
      
      function get goldSmithCost() : Array;
      
      function get creamSmithCost() : Array;
      
      function get itemSmithCost() : Array;
      
      function get layerStarMax() : Array;
      
      function get viewProperties() : Array;
   }
}

