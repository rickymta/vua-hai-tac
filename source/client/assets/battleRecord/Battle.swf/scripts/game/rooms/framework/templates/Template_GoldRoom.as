package game.rooms.framework.templates
{
   import game.rooms.framework.interfaces.IBasicRoomInterface;
   import game.rooms.framework.interfaces.IGoldRoomInterface;
   
   public class Template_GoldRoom extends AbstractRoomTemplate implements IGoldRoomInterface, IBasicRoomInterface
   {
      
      public function Template_GoldRoom()
      {
         super();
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

