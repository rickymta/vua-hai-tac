package game.net
{
   public class SocketCallback
   {
      
      private var _callbackName:String;
      
      private var _callbackParameters:Array;
      
      public function SocketCallback(param1:String, param2:Array = null)
      {
         super();
         this._callbackName = param1;
         this._callbackParameters = param2;
      }
      
      public function get callbackName() : String
      {
         return this._callbackName;
      }
      
      public function get callbackParameters() : Array
      {
         return this._callbackParameters;
      }
   }
}

