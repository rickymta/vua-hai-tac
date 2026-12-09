package game.modules.task
{
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.IOErrorEvent;
   import flash.net.URLLoader;
   import flash.net.URLLoaderDataFormat;
   import flash.net.URLRequest;
   import flash.utils.ByteArray;
   import game.events.BaseEvent;
   import game.manager.XmlManager;
   import mmo.utils.DataLoader;
   
   public class TalkDataLoad extends EventDispatcher
   {
      
      public static var path:* = "talk/";
      
      private var urlLoader:URLLoader;
      
      public var talkid:int;
      
      private var stepid:int;
      
      public var isloading:Boolean;
      
      public function TalkDataLoad()
      {
         super();
         this.urlLoader = new URLLoader();
         this.urlLoader.dataFormat = URLLoaderDataFormat.BINARY;
         this.urlLoader.addEventListener(Event.COMPLETE,this.completeHandler);
         this.urlLoader.addEventListener(IOErrorEvent.IO_ERROR,this.ioErrorHandler);
      }
      
      public static function getLoadUrl(param1:int) : String
      {
         return DataLoader.BASEURL + path + param1 + ".txt";
      }
      
      public function load(param1:int, param2:int) : void
      {
         if(this.isloading)
         {
            return;
         }
         this.talkid = param1;
         this.stepid = param2;
         this.isloading = true;
         this.urlLoader.load(new URLRequest(getLoadUrl(param1)));
      }
      
      private function ioErrorHandler(param1:Event) : void
      {
         this.isloading = false;
         this.dispatchEvent(new IOErrorEvent(IOErrorEvent.IO_ERROR));
      }
      
      protected function completeHandler(param1:Event) : void
      {
         var _loc2_:ByteArray = ByteArray(this.urlLoader.data);
         _loc2_.uncompress();
         var _loc3_:XML = new XML(_loc2_.readUTFBytes(_loc2_.length));
         XmlManager.talkConf[this.talkid] = _loc3_;
         this.isloading = false;
         this.dispatchEvent(new BaseEvent(Event.COMPLETE,{
            "talkid":this.talkid,
            "stepid":this.stepid
         }));
      }
   }
}

