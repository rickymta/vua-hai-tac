package kingChat.mvc.proxy
{
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.net.URLRequestMethod;
   import flash.net.URLVariables;
   import game.data.MainData;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.Config;
   import util.json.JSONDecoder;
   
   public class NetConnect
   {
      
      public static const QUESTION_URL:String = "http://www.zuiyouxi.com/question/do";
      
      public static const ANNOUNCE_URL:String = "http://www.zuiyouxi.com/notice/do";
      
      public static const DEBUG_QUESTION_URL:String = "http://192.168.1.203:10000/question/do";
      
      public static const DEBUG_ANNOUNCE_URL:String = "http://192.168.1.203:10000/notice/do";
      
      private var ldr:URLLoader;
      
      public function NetConnect()
      {
         super();
      }
      
      public function doAction(param1:Object, param2:String) : void
      {
         this.ldr = new URLLoader();
         this.ldr.addEventListener(Event.COMPLETE,this.completeHandler);
         this.ldr.addEventListener(Event.CLOSE,this.closeHandler);
         this.ldr.addEventListener(IOErrorEvent.IO_ERROR,this.ioerrorHandler);
         var _loc3_:URLRequest = new URLRequest(param2);
         _loc3_.data = this.encodeData(param1);
         _loc3_.method = URLRequestMethod.POST;
         this.ldr.load(_loc3_);
      }
      
      private function ioerrorHandler(param1:IOErrorEvent) : void
      {
      }
      
      private function closeHandler(param1:Event) : void
      {
      }
      
      private function completeHandler(param1:Event) : void
      {
         var _loc2_:JSONDecoder = new JSONDecoder(param1.target.data);
         var _loc3_:Object = _loc2_.getValue();
         if(_loc3_.ret == "ok")
         {
            switch(_loc3_.action)
            {
               case "question":
                  NetConnectProxy(AppFacade.instance.retrieveProxy(NetConnectProxy.NAME)).addMsg(_loc3_.msg);
                  AppFacade.instance.sendNotification(NoticeConst.SC_GM_SENDQUESTION);
                  break;
               case "answer":
                  AppFacade.instance.retrieveProxy(NetConnectProxy.NAME).setData(_loc3_.msg);
                  break;
               case "get":
                  AppFacade.instance.sendNotification(NoticeConst.SC_ANNOUNCE_GETINFOS,_loc3_.msg);
            }
         }
      }
      
      private function encodeData(param1:Object) : URLVariables
      {
         var _loc3_:String = null;
         var _loc2_:URLVariables = new URLVariables();
         for(_loc3_ in param1)
         {
            _loc2_[_loc3_] = param1[_loc3_];
         }
         _loc2_["serverID"] = Config.serverID;
         _loc2_["uid"] = MainData.getInstance().userData.uid;
         _loc2_["uname"] = MainData.getInstance().userData.uname;
         return _loc2_;
      }
   }
}

