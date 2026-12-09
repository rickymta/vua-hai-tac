package game.rooms.framework.templates
{
   import game.rooms.framework.interfaces.IBasicRoomInterface;
   import game.rooms.framework.interfaces.IPetRoomInterface;
   
   public class Template_PetRoom extends AbstractRoomTemplate implements IPetRoomInterface, IBasicRoomInterface
   {
      
      public function Template_PetRoom()
      {
         super();
      }
      
      public function get costItems_heritage() : String
      {
         return _xml.costItems_heritage;
      }
      
      public function get cost_gold() : int
      {
         return _xml.cost_gold;
      }
      
      public function get costItems_heritage2() : String
      {
         return _xml.costItems_heritage2;
      }
      
      public function get cost_gold2() : int
      {
         return _xml.cost_gold2;
      }
      
      public function get heritage_qualityRate() : int
      {
         return _xml.heritage_qualityRate;
      }
      
      public function get exp_param() : int
      {
         return _xml.exp_param;
      }
      
      public function get rapid_needResourceBase() : Array
      {
         return String(_xml.rapid_needResourceBase).split(",");
      }
      
      public function get rapid_getExpBase() : int
      {
         return _xml.rapid_getExpBase;
      }
      
      public function get basegold_num() : int
      {
         return _xml.basegold_num;
      }
      
      public function get growgold_num() : int
      {
         return _xml.growgold_num;
      }
      
      public function get growCD_num() : int
      {
         return _xml.growCD_num;
      }
      
      public function get maxCD_num() : int
      {
         return _xml.maxCD_num;
      }
      
      public function get timepergold() : int
      {
         return _xml.timepergold;
      }
      
      public function get initSlots() : int
      {
         return _xml.initSlots;
      }
      
      public function get nextTrainSlotneed() : Array
      {
         return String(_xml.nextTrainSlotneed).split(",");
      }
      
      public function get initTrainSlots() : int
      {
         return _xml.initTrainSlots;
      }
      
      public function get expUpgradeID() : int
      {
         return _xml.expUpgradeID;
      }
      
      public function get rebornLv() : int
      {
         return _xml.rebornLv;
      }
      
      public function get LvperKnowPoints() : int
      {
         return _xml.LvperKnowPoints;
      }
      
      public function get roomClass() : int
      {
         return _xml.roomClass;
      }
      
      public function get id() : int
      {
         return _xml.id;
      }
      
      public function get name() : String
      {
         return String(_xml.name);
      }
      
      public function get info() : String
      {
         return _xml.info;
      }
      
      public function get resourceID() : int
      {
         return _xml.resourceID;
      }
      
      public function get icon() : String
      {
         return _xml.icon;
      }
      
      public function get lv() : int
      {
         return _xml.lv;
      }
      
      public function get upgradeID() : int
      {
         return _xml.upgradeID;
      }
      
      public function get strengthFishitems() : String
      {
         return _xml.strengthFishitems;
      }
      
      public function get depot_freeSlotNum() : int
      {
         return _xml.depot_freeSlotNum;
      }
      
      public function get depot_initOpenGold() : int
      {
         return _xml.depot_initOpenGold;
      }
      
      public function get depot_riseOpenGold() : int
      {
         return _xml.depot_riseOpenGold;
      }
      
      public function get heritage_expRate() : int
      {
         return _xml.heritage_expRate;
      }
      
      public function get heritage_growExpRate() : int
      {
         return _xml.heritage_growExpRate;
      }
      
      public function get transfer_times() : int
      {
         return _xml.transfer_times;
      }
      
      public function get be_transfer_times() : int
      {
         return _xml.be_transfer_times;
      }
   }
}

