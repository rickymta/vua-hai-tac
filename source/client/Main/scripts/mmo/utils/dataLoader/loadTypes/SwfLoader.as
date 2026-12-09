package mmo.utils.dataLoader.loadTypes
{
   import flash.display.Loader;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.system.ApplicationDomain;
   import flash.system.LoaderContext;
   import flash.utils.ByteArray;
   
   public class SwfLoader extends GroupLoader
   {
      
      private var loader:Loader;
      
      public function SwfLoader()
      {
         super();
      }
      
      override protected function completeStepHandler(param1:Event) : void
      {
         super.completeStepHandler(param1);
         var _loc2_:ByteArray = urlLoader.data as ByteArray;
         this.loader = new Loader();
         this.loader.contentLoaderInfo.addEventListener(Event.COMPLETE,this.completeHandler);
         this.loader.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR,ioErrorHandler);
         var _loc3_:LoaderContext = new LoaderContext(false,ApplicationDomain.currentDomain);
         this.loader.loadBytes(_loc2_,_loc3_);
      }
      
      override protected function completeHandler(param1:Event) : void
      {
         this._data = this.loader.content;
         if(this.loader.content is MovieClip)
         {
            MovieClip(this.loader.content).stop();
         }
         super.completeHandler(param1);
      }
      
      override public function clear() : void
      {
         super.clear();
         if(this.loader)
         {
            this.loader.contentLoaderInfo.removeEventListener(Event.COMPLETE,this.completeHandler);
            this.loader.contentLoaderInfo.removeEventListener(IOErrorEvent.IO_ERROR,ioErrorHandler);
            this.loader = null;
         }
      }
   }
}

