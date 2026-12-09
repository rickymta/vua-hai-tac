package mmo.utils.dataLoader.loadTypes
{
   import flash.display.Bitmap;
   import flash.display.Loader;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.net.URLRequest;
   import flash.system.ApplicationDomain;
   import flash.system.LoaderContext;
   
   public class ImageLoader extends BaseLoader
   {
      
      private var loader:Loader;
      
      public function ImageLoader()
      {
         super();
      }
      
      override public function load(param1:String) : void
      {
         super.loadUrl = param1;
         super.load(param1);
         this.loader = new Loader();
         this.loader.contentLoaderInfo.addEventListener(Event.COMPLETE,this.completeHandler);
         this.loader.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR,ioErrorHandler);
         this.loader.load(new URLRequest(param1),new LoaderContext(false,ApplicationDomain.currentDomain));
      }
      
      override public function get bytesLoaded() : uint
      {
         this.loader && (this._bytesLoaded = this.loader.contentLoaderInfo.bytesLoaded);
         return super.bytesLoaded;
      }
      
      override public function get bytesTotal() : uint
      {
         this.loader && (this._bytesTotal = this.loader.contentLoaderInfo.bytesTotal);
         return super.bytesTotal;
      }
      
      override protected function completeHandler(param1:Event) : void
      {
         this._data = Bitmap(this.loader.content).bitmapData;
         super.completeHandler(param1);
      }
      
      override public function clear() : void
      {
         if(this.loader)
         {
            this.checkBytesStep();
            this.loader.contentLoaderInfo.removeEventListener(Event.COMPLETE,this.completeHandler);
            this.loader.contentLoaderInfo.removeEventListener(IOErrorEvent.IO_ERROR,ioErrorHandler);
            this.loader = null;
         }
         super.clear();
      }
   }
}

