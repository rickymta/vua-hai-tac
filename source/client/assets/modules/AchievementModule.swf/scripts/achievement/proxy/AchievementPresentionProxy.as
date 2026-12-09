package achievement.proxy
{
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class AchievementPresentionProxy extends Proxy
   {
      
      public static const NAME:String = "AchievementPresentionProxy";
      
      public var onlineAchieveObjs:Object;
      
      public function AchievementPresentionProxy()
      {
         super(NAME);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_GET_ACHIEVEMENT,this.reGetAchievement);
      }
      
      private function reGetAchievement(param1:SocketDataEvent) : void
      {
         var _loc2_:int = int(param1.data);
         this.sendNotification(NoticeConst.ACHIEVEMENT_GET,_loc2_);
      }
      
      public function RegCbAndSendMsgCmdGetKeepOnlineAchievements() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GET_KEEP_ONLINE_ACHIEVEMENTS,this.CallbackCmdGetKeepOnlineAchievements);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_KEEP_ONLINE_ACHIEVEMENTS,new SocketCallback(NetConst.RE_GET_KEEP_ONLINE_ACHIEVEMENTS));
      }
      
      private function CallbackCmdGetKeepOnlineAchievements(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.SC_GET_KEEP_ONLINE_ACHIEVEMENTS,param1.data);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GET_KEEP_ONLINE_ACHIEVEMENTS,this.CallbackCmdGetKeepOnlineAchievements);
      }
      
      public function RegCbAndSendMsgCmdGetLastOnlineAchievements() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GET_LAST_ONLINE_ACHIEVEMENTS,this.CallbackCmdGetLastOnlineAchievements);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_LAST_ONLINE_ACHIEVEMENTS,new SocketCallback(NetConst.RE_GET_LAST_ONLINE_ACHIEVEMENTS));
      }
      
      private function CallbackCmdGetLastOnlineAchievements(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.SC_GET_LAST_ONLINE_ACHIEVEMENTS,param1.data);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GET_LAST_ONLINE_ACHIEVEMENTS,this.CallbackCmdGetLastOnlineAchievements);
      }
   }
}

