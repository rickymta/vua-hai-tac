package petRoomModule.event
{
   import flash.events.Event;
   
   public class MyEvent extends Event
   {
      
      public var obj:Object;
      
      public function MyEvent(param1:String, param2:Boolean = false, param3:Boolean = false)
      {
         super(param1,param2,param3);
      }
   }
}

