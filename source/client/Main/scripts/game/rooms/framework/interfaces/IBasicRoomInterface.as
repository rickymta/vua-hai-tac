package game.rooms.framework.interfaces
{
   public interface IBasicRoomInterface
   {
      
      function get roomClass() : int;
      
      function get id() : int;
      
      function get name() : String;
      
      function get info() : String;
      
      function get resourceID() : int;
      
      function get icon() : String;
      
      function get lv() : int;
      
      function get upgradeID() : int;
   }
}

