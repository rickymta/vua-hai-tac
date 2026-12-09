package game.rooms.framework.interfaces
{
   public interface IPetRoomInterface
   {
      
      function get exp_param() : int;
      
      function get rapid_needResourceBase() : Array;
      
      function get rapid_getExpBase() : int;
      
      function get basegold_num() : int;
      
      function get growgold_num() : int;
      
      function get growCD_num() : int;
      
      function get maxCD_num() : int;
      
      function get timepergold() : int;
      
      function get initSlots() : int;
      
      function get nextTrainSlotneed() : Array;
      
      function get initTrainSlots() : int;
      
      function get expUpgradeID() : int;
      
      function get rebornLv() : int;
      
      function get LvperKnowPoints() : int;
      
      function get strengthFishitems() : String;
      
      function get depot_freeSlotNum() : int;
      
      function get depot_initOpenGold() : int;
      
      function get depot_riseOpenGold() : int;
      
      function get costItems_heritage() : String;
      
      function get cost_gold() : int;
      
      function get heritage_qualityRate() : int;
      
      function get costItems_heritage2() : String;
      
      function get cost_gold2() : int;
   }
}

