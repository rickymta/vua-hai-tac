package game.rooms.framework.templates
{
   import game.rooms.framework.interfaces.IBasicRoomInterface;
   import game.rooms.framework.interfaces.IKitchenRoomInterface;
   
   public class Template_KitchenRoom extends AbstractRoomTemplate implements IKitchenRoomInterface, IBasicRoomInterface
   {
      
      public function Template_KitchenRoom()
      {
         super();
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
      
      public function get timepergold() : int
      {
         return _xml.timepergold;
      }
      
      public function get expUpgradeID() : int
      {
         return _xml.expUpgradeID;
      }
      
      public function get produceNumperDay() : int
      {
         return _xml.produceNumperDay;
      }
      
      public function get kitchen_baseBelly() : int
      {
         return _xml.kitchen_baseBelly;
      }
      
      public function get giveOrderNum() : int
      {
         return _xml.giveOrderNum;
      }
      
      public function get receiveOrderNum() : int
      {
         return _xml.receiveOrderNum;
      }
      
      public function get receive_param() : int
      {
         return _xml.receive_param;
      }
      
      public function get give_param() : int
      {
         return _xml.give_param;
      }
      
      public function get orderGrowCD_num() : int
      {
         return _xml.orderGrowCD_num;
      }
      
      public function get ordertimepergold() : int
      {
         return _xml.ordertimepergold;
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

