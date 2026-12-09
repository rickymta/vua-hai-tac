package mmo.ui.event
{
   import flash.events.Event;
   
   public class MenuEvent extends Event
   {
      
      public static var selected_Item:String = "MenuEvent_selected_Item";
      
      private var _data:Object;
      
      public function MenuEvent(param1:String, param2:Object, param3:Boolean = false, param4:Boolean = false)
      {
         this._data = param2;
         super(param1,param3,param4);
      }
      
      public function get data() : Object
      {
         return this._data;
      }
      
      override public function clone() : Event
      {
         return new MenuEvent(type,this._data,bubbles,cancelable);
      }
   }
}

