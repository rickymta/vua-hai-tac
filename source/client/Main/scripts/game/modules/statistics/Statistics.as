package game.modules.statistics
{
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.SecurityErrorEvent;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.net.URLRequestMethod;
   import flash.net.URLVariables;
   import game.Environment;
   
   public class Statistics
   {
      
      public static var _instance:Statistics;
      
      private static var urlVariables:URLVariables;
      
      private static var requset:URLRequest;
      
      private static var load:URLLoader;
      
      public static const FLASHLOADED:String = "flashloaded";
      
      public static const PLAYERCREATED:String = "playercreated";
      
      public static const ENTERGAME:String = "entergame";
      
      public function Statistics()
      {
         super();
      }
      
      public static function GameEvent(param1:String) : void
      {
         var loadererrorHandler:Function = null;
         var loaderCompleteHandler:Function = null;
         var event:String = param1;
         loadererrorHandler = function(param1:IOErrorEvent):void
         {
            trace(param1);
         };
         loaderCompleteHandler = function(param1:Event):void
         {
            trace(param1);
         };
         if(Environment.loadingParams.urlhead == undefined || Environment.loadingParams.urlhead == null || Environment.loadingParams.urlhead == "")
         {
            return;
         }
         urlVariables = new URLVariables();
         urlVariables.game = Environment.loadingParams.game;
         urlVariables.server = Environment.loadingParams.server;
         urlVariables.qid = Environment.loadingParams.qid;
         urlVariables.event = event;
         urlVariables.time = new Date().time;
         requset = new URLRequest(Environment.loadingParams.urlhead);
         requset.method = URLRequestMethod.GET;
         requset.data = urlVariables;
         load = new URLLoader();
         load.addEventListener(IOErrorEvent.IO_ERROR,loadererrorHandler);
         load.addEventListener(Event.COMPLETE,loaderCompleteHandler);
         load.addEventListener(SecurityErrorEvent.SECURITY_ERROR,loadererrorHandler);
         try
         {
            load.load(requset);
         }
         catch(error:SecurityError)
         {
            trace("A SecurityError has occurred.");
         }
      }
   }
}

