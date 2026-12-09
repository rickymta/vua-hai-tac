package game.events
{
   import flash.events.Event;
   
   public class TimeEvent extends Event
   {
      
      public static const TIMESTEP:String = "timestep";
      
      public static const TIMEOUT:String = "timeout";
      
      public function TimeEvent(param1:String, param2:Boolean = false, param3:Boolean = false)
      {
         super(param1,param2,param3);
      }
   }
}

