package team.events
{
   import flash.events.Event;
   
   public class CopyLegionEvent extends Event
   {
      
      public static const ENTER_ROOM:String = "enterRoom";
      
      private var _roomId:uint;
      
      public function CopyLegionEvent(param1:String, param2:uint)
      {
         super(param1,false,false);
         this._roomId = param2;
      }
      
      public function get roomId() : uint
      {
         return this._roomId;
      }
      
      override public function clone() : Event
      {
         return new CopyLegionEvent(type,this.roomId);
      }
      
      override public function toString() : String
      {
         return formatToString("CopyLegionEvent","roomId");
      }
   }
}

