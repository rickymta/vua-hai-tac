package game.rooms.framework.templates
{
   import game.rooms.framework.interfaces.IBasicRoomInterface;
   import game.rooms.framework.interfaces.ITrainRoomInterface;
   
   public class Template_TrainRoom extends AbstractRoomTemplate implements ITrainRoomInterface, IBasicRoomInterface
   {
      
      public function Template_TrainRoom()
      {
         super();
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
      
      public function get initTrainSlots() : int
      {
         return _xml.initTrainSlots;
      }
      
      public function get train_param() : int
      {
         return _xml.train_param;
      }
      
      public function get trainLv_name() : Array
      {
         return String(_xml.trainLv_name).split(",");
      }
      
      public function get expRate_pergrade() : Array
      {
         return String(_xml.expRate_pergrade).split(",");
      }
      
      public function get gold__pergrade() : Array
      {
         return String(_xml.gold__pergrade).split(",");
      }
      
      public function get trainTimes() : Array
      {
         return String(_xml.trainTimes).split(",");
      }
      
      public function get trainTime_bellyAndGold() : Array
      {
         return String(_xml.trainTime_bellyAndGold).split(",");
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
   }
}

