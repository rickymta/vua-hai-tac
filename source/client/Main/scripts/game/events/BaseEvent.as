package game.events
{
   import flash.events.Event;
   
   public class BaseEvent extends Event
   {
      
      private var _data:Object;
      
      public function BaseEvent(param1:String, param2:Object, param3:Boolean = false, param4:Boolean = false)
      {
         this._data = param2;
         super(param1,param3,param4);
      }
      
      public function get data() : Object
      {
         return this._data;
      }
      
      public function set data(param1:Object) : void
      {
         this._data = param1;
      }
   }
}

