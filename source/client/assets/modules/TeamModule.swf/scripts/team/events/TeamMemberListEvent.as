package team.events
{
   import flash.events.Event;
   
   public class TeamMemberListEvent extends Event
   {
      
      public static const MEMBER_SELECTED:String = "member_selected";
      
      private var _memberUid:int;
      
      public function TeamMemberListEvent(param1:String, param2:int = -1)
      {
         super(param1,false,false);
         this._memberUid = param2;
      }
      
      public function get memberUid() : int
      {
         return this._memberUid;
      }
      
      override public function clone() : Event
      {
         return new TeamMemberListEvent(type,this.memberUid);
      }
      
      override public function toString() : String
      {
         return formatToString("TeamMemberListEvent","memberUid");
      }
   }
}

