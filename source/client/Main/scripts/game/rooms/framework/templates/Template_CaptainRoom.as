package game.rooms.framework.templates
{
   import game.rooms.framework.interfaces.IBasicRoomInterface;
   import game.rooms.framework.interfaces.ICaptainRoomInterface;
   
   public class Template_CaptainRoom extends AbstractRoomTemplate implements ICaptainRoomInterface, IBasicRoomInterface
   {
      
      public function Template_CaptainRoom()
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
      
      public function get timepergold() : int
      {
         return _xml.timepergold;
      }
      
      public function get sailingIcon() : String
      {
         return _xml.sailingIcon;
      }
      
      public function get sail_baseBelly() : int
      {
         return _xml.sail_baseBelly;
      }
      
      public function get fatigue_param() : int
      {
         return _xml.fatigue_param;
      }
      
      public function get baseSailnum() : int
      {
         return _xml.baseSailnum;
      }
      
      public function get maxSailnum() : int
      {
         return _xml.maxSailnum;
      }
      
      public function get CD_num() : int
      {
         return _xml.CD_num;
      }
      
      public function get answerID() : int
      {
         return _xml.answerID;
      }
      
      public function get subordinate_maxNumPerLv() : Array
      {
         return String(_xml.subordinate_maxNumPerLv).split(",");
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
      
      public function get train_num_per_vassal() : int
      {
         return _xml.train_num_per_vassal;
      }
   }
}

