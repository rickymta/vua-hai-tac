package game.rooms.framework.interfaces
{
   public interface ITrainRoomInterface
   {
      
      function get rapid_needResourceBase() : Array;
      
      function get rapid_getExpBase() : int;
      
      function get basegold_num() : int;
      
      function get growgold_num() : int;
      
      function get growCD_num() : int;
      
      function get maxCD_num() : int;
      
      function get timepergold() : int;
      
      function get initTrainSlots() : int;
      
      function get train_param() : int;
      
      function get trainLv_name() : Array;
      
      function get expRate_pergrade() : Array;
      
      function get gold__pergrade() : Array;
      
      function get trainTimes() : Array;
      
      function get trainTime_bellyAndGold() : Array;
   }
}

