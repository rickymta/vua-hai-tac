package team.events
{
   import flash.events.Event;
   
   public class TeamListPanelEvent extends Event
   {
      
      public static const SELECTED:String = "selected";
      
      public static const CANCEL_SELECT:String = "cancelSelect";
      
      private var _teamId:int;
      
      public function TeamListPanelEvent(param1:String, param2:int = -1)
      {
         super(param1,false,false);
         this._teamId = param2;
      }
      
      public function get teamId() : int
      {
         return this._teamId;
      }
      
      override public function clone() : Event
      {
         return new TeamListPanelEvent(type,this.teamId);
      }
      
      override public function toString() : String
      {
         return formatToString("TeamListPanelEvent","teamId");
      }
   }
}

