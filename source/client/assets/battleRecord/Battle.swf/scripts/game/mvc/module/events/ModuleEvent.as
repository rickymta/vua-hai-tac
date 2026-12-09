package game.mvc.module.events
{
   import flash.events.Event;
   
   public class ModuleEvent extends Event
   {
      
      public static const moduleLoaded:String = "ModuleEvent_moduleLoaded";
      
      public static const moduleLoadProgress:String = "ModuleEvent_moduleLoadProgress";
      
      public static const moduleStartLoad:String = "ModuleEvent_moduleStartLoad";
      
      public static const moduleLoadError:String = "ModuleEvent_moduleLoadError";
      
      public static const modulePart_Show:String = "modulePart_Show";
      
      public static const modulePart_Close:String = "modulePart_Close";
      
      public static const modulePart_Dispose:String = "modulePart_Dispose";
      
      public var data:Object;
      
      public function ModuleEvent(param1:Object, param2:String)
      {
         this.data = param1;
         super(param2,false,false);
      }
   }
}

