package game.net
{
   import flash.events.Event;
   
   public class SocketDataEvent extends Event
   {
      
      private var _callbackParames:Object;
      
      private var _error:String;
      
      private var _result:*;
      
      public function SocketDataEvent(param1:String)
      {
         super(param1);
      }
      
      public function set error(param1:String) : void
      {
         this._error = param1;
      }
      
      public function get callbackParames() : Object
      {
         return this._callbackParames;
      }
      
      public function set callbackParames(param1:Object) : void
      {
         this._callbackParames = param1;
      }
      
      public function get error() : String
      {
         return this._error;
      }
      
      public function get callbackName() : String
      {
         return type;
      }
      
      public function get data() : *
      {
         return this._result;
      }
      
      public function set data(param1:*) : void
      {
         this._result = param1;
      }
      
      override public function clone() : Event
      {
         var _loc1_:SocketDataEvent = new SocketDataEvent(type);
         _loc1_.callbackParames = new SocketDataEvent(type);
         _loc1_.error = this.error;
         return _loc1_;
      }
   }
}

