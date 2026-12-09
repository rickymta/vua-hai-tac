package game.rooms.framework.interfaces
{
   public interface ICaptainRoomInterface
   {
      
      function get basegold_num() : int;
      
      function get growgold_num() : int;
      
      function get timepergold() : int;
      
      function get sailingIcon() : String;
      
      function get sail_baseBelly() : int;
      
      function get fatigue_param() : int;
      
      function get baseSailnum() : int;
      
      function get maxSailnum() : int;
      
      function get CD_num() : int;
      
      function get answerID() : int;
      
      function get subordinate_maxNumPerLv() : Array;
      
      function get train_num_per_vassal() : int;
   }
}

