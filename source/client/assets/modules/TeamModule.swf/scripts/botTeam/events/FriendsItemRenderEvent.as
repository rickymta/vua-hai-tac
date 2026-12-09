package botTeam.events
{
   import flash.events.Event;
   
   public class FriendsItemRenderEvent extends Event
   {
      
      public static const CHECK_CHANGE:String = "checkChange";
      
      public function FriendsItemRenderEvent(param1:String)
      {
         super(param1,true,false);
      }
      
      override public function clone() : Event
      {
         return new FriendsItemRenderEvent(type);
      }
      
      override public function toString() : String
      {
         return formatToString("FriendsItemRenderEventd");
      }
   }
}

