package chat.mvc.proxy
{
   import chat.mvc.net.NetConnect;
   import game.Environment;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketDataEvent;
   import mmo.Config;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class NetConnectProxy extends Proxy
   {
      
      public static const NAME:String = "chat.mvc.proxy.GMListProxy";
      
      private var net:NetConnect;
      
      private var _gameList:Array;
      
      public function NetConnectProxy(param1:Object = null)
      {
         super(NAME,param1);
         this.net = new NetConnect();
         this._gameList = [];
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GM_GETNEW_MSG,this.getNewMsgHandler);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_CHAT_GETANNOUNCE,this.getAnnounceHandler);
      }
      
      private function getAnnounceHandler(param1:SocketDataEvent) : void
      {
         if(param1.data.length > 0)
         {
            if(Boolean(Environment.loadingParams.hasOwnProperty("noticeUrl")) && Environment.loadingParams.noticeUrl != "")
            {
               this.net.doAction({
                  "action":"get",
                  "bid":param1.data[0]
               },Environment.loadingParams.noticeUrl);
            }
            else
            {
               this.net.doAction({
                  "action":"get",
                  "bid":param1.data[0]
               },NetConnect.ANNOUNCE_URL);
            }
         }
         else
         {
            this.getAnnounceInfos();
         }
      }
      
      private function getNewMsgHandler(param1:SocketDataEvent) : void
      {
         Config.gm = true;
         sendNotification(NoticeConst.SC_GM_GETQUESTION);
      }
      
      public function getAnnounceInfos() : void
      {
         if(Boolean(Environment.loadingParams.hasOwnProperty("noticeUrl")) && Environment.loadingParams.noticeUrl != "")
         {
            this.net.doAction({"action":"get"},Environment.loadingParams.noticeUrl);
         }
         else
         {
            this.net.doAction({"action":"get"},NetConnect.ANNOUNCE_URL);
         }
      }
      
      public function getGMInfos() : void
      {
         if(Boolean(Environment.loadingParams.hasOwnProperty("questionUrl")) && Environment.loadingParams.questionUrl != "")
         {
            this.net.doAction({"action":"answer"},Environment.loadingParams.questionUrl);
         }
         else
         {
            this.net.doAction({"action":"answer"},NetConnect.QUESTION_URL);
         }
      }
      
      public function sendQuestion(param1:Object) : void
      {
         param1.action = "question";
         if(Boolean(Environment.loadingParams.hasOwnProperty("questionUrl")) && Environment.loadingParams.questionUrl != "")
         {
            this.net.doAction(param1,Environment.loadingParams.questionUrl);
         }
         else
         {
            this.net.doAction(param1,NetConnect.QUESTION_URL);
         }
      }
      
      public function addMsg(param1:Object) : void
      {
         this.gameList.unshift(param1);
      }
      
      override public function setData(param1:Object) : void
      {
         this._gameList = param1 as Array;
      }
      
      public function get gameList() : Array
      {
         return this._gameList;
      }
   }
}

