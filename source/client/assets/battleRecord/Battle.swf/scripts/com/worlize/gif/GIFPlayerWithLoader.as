package com.worlize.gif
{
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.net.URLLoader;
   import flash.net.URLLoaderDataFormat;
   import flash.net.URLRequest;
   
   public class GIFPlayerWithLoader extends GIFPlayer
   {
      
      private var urlLoader:URLLoader;
      
      public function GIFPlayerWithLoader(param1:Boolean = true)
      {
         super(param1);
      }
      
      private function createLoader() : void
      {
         if(this.urlLoader)
         {
            if(this.urlLoader.bytesLoaded < this.urlLoader.bytesTotal)
            {
               this.urlLoader.close();
            }
            this.urlLoader.removeEventListener(Event.COMPLETE,this.onComplete);
            this.urlLoader.removeEventListener(IOErrorEvent.IO_ERROR,this.onIOError);
            this.urlLoader = null;
         }
         this.urlLoader = new URLLoader();
         this.urlLoader.dataFormat = URLLoaderDataFormat.BINARY;
         this.urlLoader.addEventListener(Event.COMPLETE,this.onComplete);
         this.urlLoader.addEventListener(IOErrorEvent.IO_ERROR,this.onIOError);
      }
      
      private function removeLoader() : void
      {
         if(this.urlLoader)
         {
            if(this.urlLoader.bytesLoaded < this.urlLoader.bytesTotal)
            {
               this.urlLoader.close();
            }
            this.urlLoader.removeEventListener(Event.COMPLETE,this.onComplete);
            this.urlLoader.removeEventListener(IOErrorEvent.IO_ERROR,this.onIOError);
            this.urlLoader = null;
         }
      }
      
      private function onIOError(param1:IOErrorEvent) : void
      {
         dispatchEvent(param1);
         this.dispose();
      }
      
      private function onComplete(param1:Event) : void
      {
         this.loadBytes(param1.target.data,_url);
      }
      
      public function load(param1:URLRequest) : void
      {
         _url = param1.url;
         this.removeLoader();
         this.createLoader();
         this.urlLoader.load(param1);
      }
      
      override public function dispose() : void
      {
         this.removeLoader();
         super.dispose();
      }
   }
}

