package train.map
{
   import flash.display.Loader;
   import flash.events.Event;
   import flash.net.URLLoader;
   import flash.net.URLLoaderDataFormat;
   import flash.system.ApplicationDomain;
   import flash.system.LoaderContext;
   import flash.utils.ByteArray;
   
   public class MapSwfLoader extends URLLoader
   {
      
      public var loader:Loader;
      
      public var fnComplete:Function;
      
      public var appDomain:ApplicationDomain;
      
      public function MapSwfLoader()
      {
         super();
         this.dataFormat = URLLoaderDataFormat.BINARY;
         this.addEventListener(Event.COMPLETE,this.complete);
      }
      
      public function clear() : void
      {
         try
         {
            this.close();
         }
         catch(e:Error)
         {
         }
         try
         {
            this.loader && this.loader.close();
         }
         catch(e:Error)
         {
         }
         if(this.loader)
         {
            this.loader.contentLoaderInfo.removeEventListener(Event.COMPLETE,this.swfComplete);
            this.loader.unloadAndStop();
            this.loader = null;
         }
         this.removeEventListener(Event.COMPLETE,this.complete);
         this.fnComplete = null;
      }
      
      private function complete(param1:Event) : void
      {
         this.removeEventListener(Event.COMPLETE,this.complete);
         var _loc2_:ByteArray = this.data as ByteArray;
         this.loader = new Loader();
         this.loader.contentLoaderInfo.addEventListener(Event.COMPLETE,this.swfComplete);
         if(!this.appDomain)
         {
            this.appDomain = ApplicationDomain.currentDomain;
         }
         var _loc3_:LoaderContext = new LoaderContext(false,this.appDomain);
         _loc3_.allowCodeImport = true;
         this.loader.loadBytes(_loc2_,_loc3_);
      }
      
      private function swfComplete(param1:Event) : void
      {
         this.fnComplete && this.fnComplete();
         if(this.loader)
         {
            this.loader.contentLoaderInfo.removeEventListener(Event.COMPLETE,this.swfComplete);
            this.loader.unloadAndStop();
            this.loader = null;
         }
      }
   }
}

