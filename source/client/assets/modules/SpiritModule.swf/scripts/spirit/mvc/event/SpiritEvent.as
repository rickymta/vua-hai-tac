package spirit.mvc.event
{
   import flash.events.Event;
   
   public class SpiritEvent extends Event
   {
      
      public static const SPIRIT_OPEN_FORESTSLOT:String = "SPIRIT_OPEN_FORESTSLOT";
      
      public static const SPIRIT_HUNT_START:String = "SPIRIT_HUNT_START";
      
      public static const SPIRIT_HERITAGE_LIST_SELECT:String = "SPIRIT_HERITAGE_LIST_SELECT";
      
      private var _param:Object;
      
      public function SpiritEvent(param1:String, param2:Object = null, param3:Boolean = false, param4:Boolean = false)
      {
         this._param = param2;
         super(param1,param3,param4);
      }
      
      public function get param() : Object
      {
         return this._param;
      }
      
      public function set param(param1:Object) : void
      {
         this._param = param1;
      }
   }
}

