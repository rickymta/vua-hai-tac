package mmo.utils.dataLoader.loadTypes
{
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.IOErrorEvent;
   
   public class BaseLoader extends EventDispatcher
   {
      
      public var maxTry:int;
      
      protected var _data:Object;
      
      protected var _bytesLoaded:uint;
      
      protected var _bytesTotal:uint;
      
      protected var loadUrl:String;
      
      private var curTry:int = -1;
      
      public function BaseLoader()
      {
         super();
      }
      
      public function load(param1:String) : void
      {
      }
      
      public function get bytesLoaded() : uint
      {
         return this._bytesLoaded;
      }
      
      public function get bytesTotal() : uint
      {
         return this._bytesTotal;
      }
      
      protected function checkBytesStep() : void
      {
         this.bytesLoaded;
         this.bytesTotal;
      }
      
      protected function ioErrorHandler(param1:IOErrorEvent) : void
      {
         ++this.curTry;
         if(this.curTry < this.maxTry)
         {
            this.clear();
            this.load(this.loadUrl);
         }
         else
         {
            this.dispatchEvent(param1);
         }
      }
      
      protected function completeHandler(param1:Event) : void
      {
         this.dispatchEvent(param1);
      }
      
      public function get data() : Object
      {
         return this._data;
      }
      
      public function clear() : void
      {
         this._data = null;
      }
   }
}

