package game.items.framework.interfaces
{
   public interface ITreasureInterface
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
      
      function get lifePL() : int;
      
      function get phyAttPL() : int;
      
      function get kilAttPL() : int;
      
      function get magAttPL() : int;
      
      function get phyDefPL() : int;
      
      function get kilDefPL() : int;
      
      function get magDefPL() : int;
      
      function get equip_needRebirthNum() : int;
      
      function get noun_score() : int;
      
      function get noun_scoreUp() : int;
      
      function get max_sealLayer() : int;
      
      function get openSealNeedReinforce_lv() : Array;
      
      function get goldSmithCost() : Array;
      
      function get energySmithCost() : Array;
      
      function get itemSmithCost() : Array;
      
      function get wakeNeedSealOpenNum() : Array;
      
      function get wakeProperties() : Array;
      
      function get strengthProperty() : Array;
      
      function get strengthSpace() : int;
      
      function get layerStarMax() : Array;
      
      function get canSplit() : Boolean;
      
      function get yueli() : int;
      
      function get base_splitValue() : int;
      
      function get base_sealValue() : int;
      
      function get split_rate() : int;
      
      function get seal_rate() : int;
      
      function get viewProperties() : Array;
      
      function get suit_id() : int;
   }
}

