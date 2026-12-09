package mmo.utils.dataLoader.loadTypes
{
   import flash.display.Loader;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.system.ApplicationDomain;
   import flash.system.LoaderContext;
   import flash.utils.ByteArray;
   import mmo.utils.dataLoader.tools.TzReader;
   
   public class TzLoader extends GroupLoader
   {
      
      private var loader:Loader;
      
      public function TzLoader()
      {
         super();
      }
      
      override protected function completeStepHandler(param1:Event) : void
      {
         super.completeStepHandler(param1);
         var _loc2_:ByteArray = urlLoader.data as ByteArray;
         this._data = TzReader.read(_loc2_);
         var _loc3_:ByteArray = new ByteArray();
         _loc2_.readBytes(_loc3_,0,_loc2_.bytesAvailable);
         _loc2_.clear();
         this.loader = new Loader();
         this.loader.contentLoaderInfo.addEventListener(Event.COMPLETE,this.completeHandler);
         this.loader.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR,ioErrorHandler);
         var _loc4_:LoaderContext = new LoaderContext(false,ApplicationDomain.currentDomain);
         _loc4_.allowCodeImport = true;
         this.loader.loadBytes(_loc3_,_loc4_);
      }
      
      override protected function completeHandler(param1:Event) : void
      {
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

