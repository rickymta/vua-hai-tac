package copy.events
{
   import flash.events.Event;
   
   public class EliteCopyEvent extends Event
   {
      
      public static const ENTER_ELITE_COPY:String = "enterEliteCopy";
      
      public static const GOLD_PASS:String = "goldPass";
      
      public static const COPY_CLICK:String = "copyClick";
      
      public var copyID:int;
      
      public function EliteCopyEvent(param1:String)
      {
         super(param1,false,false);
      }
   }
}

