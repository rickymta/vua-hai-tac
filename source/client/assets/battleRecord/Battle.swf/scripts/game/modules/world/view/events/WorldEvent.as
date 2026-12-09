package game.modules.world.view.events
{
   import flash.events.Event;
   
   public class WorldEvent extends Event
   {
      
      public static const switchMap:String = "WorldEvent_switchMap";
      
      public static const lookAt:String = "WorldEvent_lookAt";
      
      public var data:Object;
      
      public function WorldEvent(param1:Object, param2:String, param3:Boolean = false, param4:Boolean = false)
      {
         super(param2,param3,param4);
         this.data = param1;
      }
   }
}

