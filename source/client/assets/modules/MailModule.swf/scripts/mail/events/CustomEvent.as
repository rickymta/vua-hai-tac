package mail.events
{
   import flash.events.Event;
   
   public class CustomEvent extends Event
   {
      
      public static const SELECTED:String = "selectItem";
      
      public var info:Object;
      
      public function CustomEvent(param1:String, param2:Object)
      {
         super(param1);
         this.info = param2;
      }
   }
}

