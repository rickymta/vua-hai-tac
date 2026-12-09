package events
{
   import flash.events.Event;
   
   public class HttpGetDataEvent extends Event
   {
      
      public static const HTTP_RESULTDATA:String = "httpResultData";
      
      private var _data:Object;
      
      public function HttpGetDataEvent(param1:String, param2:Object, param3:Boolean = false, param4:Boolean = false)
      {
         super(param1,param3,param4);
         this._data = param2;
      }
      
      public function get data() : Object
      {
         return this._data;
      }
   }
}

