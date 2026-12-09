package game.rooms.framework.interfaces
{
   public interface IKitchenRoomInterface
   {
      
      function get basegold_num() : int;
      
      function get growgold_num() : int;
      
      function get growCD_num() : int;
      
      function get timepergold() : int;
      
      function get expUpgradeID() : int;
      
      function get produceNumperDay() : int;
      
      function get kitchen_baseBelly() : int;
      
      function get giveOrderNum() : int;
      
      function get receiveOrderNum() : int;
      
      function get receive_param() : int;
      
      function get give_param() : int;
      
      function get orderGrowCD_num() : int;
      
      function get ordertimepergold() : int;
   }
}

