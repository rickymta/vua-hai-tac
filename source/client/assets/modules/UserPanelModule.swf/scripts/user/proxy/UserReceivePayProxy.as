package user.proxy
{
   import game.data.MainData;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class UserReceivePayProxy extends Proxy
   {
      
      public static const NAME:String = "user.proxy.UserReceivePayProxy";
      
      public function UserReceivePayProxy()
      {
         super(NAME);
      }
      
      public function receivePay(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_USER_FETCHSALARY,this.fetchSalaryHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_USER_FETCHSALARY,new SocketCallback(NetConst.RE_USER_FETCHSALARY,[param1]));
      }
      
      private function fetchSalaryHandler(param1:SocketDataEvent) : void
      {
         if(param1.data != "err")
         {
            BabelTimeSocket.getInstance().removeCallback(NetConst.RE_USER_FETCHSALARY,this.fetchSalaryHandler);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("user.56"),param1.callbackParames[0]),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + param1.callbackParames[0];
            MainData.getInstance().userData.last_salary_time = TimeManager.getInstance().getTime() / 1000;
            sendNotification(NoticeConst.SC_USER_RECEIVEPAY);
         }
      }
      
      public function showVip(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_USER_SHOWVIP,this.showReturn);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_USER_SHOWVIP,new SocketCallback(NetConst.RE_USER_SHOWVIP,[param1]),param1);
      }
      
      public function showReturn(param1:SocketDataEvent) : void
      {
         if(param1.data == "ok")
         {
            MainData.getInstance().userData.show_vip = param1.callbackParames[0];
            sendNotification(NoticeConst.SC_SHOWVIP_DESIGNATION);
         }
      }
      
      public function getAchievementsPoints() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ACHIEVEMENT_GETACHIEVEMENTPOINTS,this.getAchievementsPointsHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ACHIEVEMENT_GETACHIEVEMENTPOINTS,new SocketCallback(NetConst.RE_ACHIEVEMENT_GETACHIEVEMENTPOINTS));
      }
      
      private function getAchievementsPointsHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ACHIEVEMENT_GETACHIEVEMENTPOINTS,this.getAchievementsPointsHandler);
         if(param1.data != "err")
         {
            sendNotification(NoticeConst.SC_GET_ACHIEVEMENTS_POINTS,param1.data);
         }
      }
   }
}

