package mmo.utils.dataLoader.loadTypes
{
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.net.URLLoader;
   import flash.net.URLLoaderDataFormat;
   import flash.net.URLRequest;
   
   public class GroupLoader extends BaseLoader
   {
      
      protected var urlLoader:URLLoader;
      
      public function GroupLoader()
      {
         super();
      }
      
      override public function load(param1:String) : void
      {
         super.loadUrl = param1;
         super.load(param1);
         this.urlLoader = new URLLoader();
         this.urlLoader.dataFormat = URLLoaderDataFormat.BINARY;
         this.urlLoader.addEventListener(Event.COMPLETE,this.completeStepHandler);
         this.urlLoader.addEventListener(IOErrorEvent.IO_ERROR,ioErrorHandler);
         this.urlLoader.load(new URLRequest(param1));
      }
      
      protected function completeStepHandler(param1:Event) : void
      {
      }
      
      override public function get bytesLoaded() : uint
      {
         this.urlLoader && (this._bytesLoaded = this.urlLoader.bytesLoaded);
         return super.bytesLoaded;
      }
      
      override public function get bytesTotal() : uint
      {
         this.urlLoader && (this._bytesTotal = this.urlLoader.bytesTotal);
         return super.bytesTotal;
      }
      
      override public function clear() : void
      {
         if(this.urlLoader)
         {
            this.checkBytesStep();
            this.urlLoader.removeEventListener(Event.COMPLETE,this.completeStepHandler);
            this.urlLoader.removeEventListener(IOErrorEvent.IO_ERROR,ioErrorHandler);
            this.urlLoader = null;
         }
         super.clear();
      }
   }
}

