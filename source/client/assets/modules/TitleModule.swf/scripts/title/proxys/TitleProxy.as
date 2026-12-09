package title.proxys
{
   import game.data.MainData;
   import game.manager.GlobalDataManager;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class TitleProxy extends Proxy
   {
      
      public static const NAME:String = "TitleProxy";
      
      public function TitleProxy()
      {
         super(NAME);
      }
      
      public function setTitle(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_SET_TITLE,this.setTitleResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SET_TITLE,new SocketCallback(NetConst.CS_SET_TITLE,[param1]),param1);
      }
      
      private function setTitleResult(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            throw new Error("set Title error !");
         }
         var _loc2_:int = int(MainData.getInstance().userData.title);
         MainData.getInstance().userData.title = param1.callbackParames[0];
         GlobalDataManager.instance.heroInfo.titleId = param1.callbackParames[0];
         this.sendNotification(NoticeConst.SC_SET_TITEL,_loc2_);
      }
      
      public function changeTitle(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ACHIEVEMENTS_SETUSERSHOWTITLEID,this.changeTitleResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ACHIEVEMENTS_SETUSERSHOWTITLEID,new SocketCallback(NetConst.RE_ACHIEVEMENTS_SETUSERSHOWTITLEID,[param1]),param1);
      }
      
      private function changeTitleResult(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            throw new Error("set Title error !");
         }
         MainData.getInstance().userData.show_title_id = param1.callbackParames[0];
         GlobalDataManager.instance.heroInfo.titleId = param1.callbackParames[0];
         this.sendNotification(NoticeConst.SC_ACHIEVEMENTS_SETUSERSHOWTITLEID);
      }
      
      public function deleteTitle() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_DELETE_TITLE,this.deleteTitleResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_DELETE_TITLE,new SocketCallback(NetConst.CS_DELETE_TITLE));
      }
      
      private function deleteTitleResult(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            throw new Error("delete Title Result error !");
         }
         var _loc2_:int = int(MainData.getInstance().userData.title);
         GlobalDataManager.instance.heroInfo.titleId = 0;
         MainData.getInstance().userData.title = 0;
         this.sendNotification(NoticeConst.SC_DELETE_TITLE,_loc2_);
      }
   }
}

