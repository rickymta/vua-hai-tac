package game.manager
{
   import flash.events.Event;
   
   public class ParaEvent extends Event
   {
      
      private var _para:Object;
      
      public function ParaEvent(param1:String, param2:Object, param3:Boolean = false, param4:Boolean = false)
      {
         super(param1,param3,param4);
         this._para = param2;
      }
      
      public function get para() : Object
      {
         return this._para;
      }
      
      public function set para(param1:Object) : void
      {
         this._para = param1;
      }
      
      override public function clone() : Event
      {
         return new ParaEvent(type,this._para,bubbles,cancelable);
      }
   }
}

