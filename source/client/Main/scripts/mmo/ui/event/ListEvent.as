package mmo.ui.event
{
   import flash.events.Event;
   
   public class ListEvent extends Event
   {
      
      public static var selected_Change:String = "ListEvent_selected_Change";
      
      public static var clickItem:String = "ListEvent_clickItem";
      
      private var _data:Object;
      
      public function ListEvent(param1:String, param2:Object, param3:Boolean = false, param4:Boolean = false)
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
         return new ListEvent(type,this._data,bubbles,cancelable);
      }
   }
}

