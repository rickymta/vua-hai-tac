package everyDaySalary.mvc.model
{
   import game.data.MainData;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import game.xmlParsers.onLineReward.OnLineRewardManager;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class EveryDaySalaryProxy extends Proxy
   {
      
      public static const NAME:String = "everyDaySalary.mvc.EveryDaySalaryProxy";
      
      public function EveryDaySalaryProxy()
      {
         super(NAME);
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
            sendNotification(NoticeConst.SC_GET_ACHIEVEMENTS_POINTS + "everyDay",param1.data);
         }
      }
      
      public function getInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_EVERYDAYSALARY_GETINFO,this.onGetinfoCallback);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_EVERYDAYSALARY_GETINFO,new SocketCallback(NetConst.RE_EVERYDAYSALARY_GETINFO));
      }
      
      private function onGetinfoCallback(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_EVERYDAYSALARY_GETINFO,this.onGetinfoCallback);
         if(param1.data != "err")
         {
            sendNotification(NoticeConst.SC_EVERYDAYSALARY_GETINFO,param1.data);
         }
      }
      
      public function getSalary(param1:Object) : void
      {
         var _loc2_:int = int(param1.type);
         var _loc3_:Boolean = Boolean(param1.isVipPay);
         var _loc4_:Boolean = Boolean(param1.isWantedPay);
         var _loc5_:Boolean = Boolean(param1.isPrestigePay);
         var _loc6_:Number = Number(param1.vipMoney);
         var _loc7_:Number = Number(param1.wantedMoney);
         var _loc8_:Number = Number(param1.prestigeMoney);
         switch(_loc2_)
         {
            case 0:
               BabelTimeSocket.getInstance().regCallback(NetConst.RE_EVERYDAYSALARY_GET_ALLSALARY,this.onAllSalaryCallback);
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_EVERYDAYSALARY_GET_ALLSALARY,new SocketCallback(NetConst.RE_EVERYDAYSALARY_GET_ALLSALARY,[_loc6_,_loc7_,_loc8_]));
               break;
            case 1:
               if(!_loc3_)
               {
                  BabelTimeSocket.getInstance().regCallback(NetConst.RE_EVERYDAYSALARY_GET_VIPSALARY,this.onGetVipSalaryCallback);
                  BabelTimeSocket.getInstance().sendMessage(NetConst.CS_EVERYDAYSALARY_GET_VIPSALARY,new SocketCallback(NetConst.RE_EVERYDAYSALARY_GET_VIPSALARY,[_loc6_]));
               }
               break;
            case 2:
               if(!_loc4_)
               {
                  BabelTimeSocket.getInstance().regCallback(NetConst.RE_EVERYDAYSALARY_GET_WANTEDSALARY,this.onGetWantedSalaryCallback);
                  BabelTimeSocket.getInstance().sendMessage(NetConst.CS_EVERYDAYSALARY_GET_WANTEDSALARY,new SocketCallback(NetConst.RE_EVERYDAYSALARY_GET_WANTEDSALARY,[_loc7_]));
               }
               break;
            case 3:
               if(!_loc5_)
               {
                  BabelTimeSocket.getInstance().regCallback(NetConst.RE_EVERYDAYSALARY_GET_PRESTIGESALARY,this.onGetPrestigeSalaryCallback);
                  BabelTimeSocket.getInstance().sendMessage(NetConst.CS_EVERYDAYSALARY_GET_PRESTIGESALARY,new SocketCallback(NetConst.RE_EVERYDAYSALARY_GET_PRESTIGESALARY,[_loc8_]));
               }
         }
      }
      
      private function onAllSalaryCallback(param1:SocketDataEvent) : void
      {
         var prestigeSalary:Boolean = false;
         var wantedSalary:Boolean = false;
         var vipSalary:Boolean = false;
         var vip:int = 0;
         var salary:XML = null;
         var event:SocketDataEvent = param1;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_EVERYDAYSALARY_GET_ALLSALARY,this.onAllSalaryCallback);
         if(event.data != "err")
         {
            prestigeSalary = event.data.PresigeSalary == "ok";
            wantedSalary = event.data.bountySalary == "ok";
            vipSalary = event.data.VipSalary != "err";
            if(vipSalary)
            {
               MainData.getInstance().charityData.isReceived = true;
               vip = int(MainData.getInstance().userData.vip);
               salary = XmlManager.getXml("vipSalary").children().(@vip == vip)[0];
               OnLineRewardManager.setRewards(MainData.getInstance().userData,salary.@prizeID,MainData.getInstance().groupData.roleModle.level);
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":StringUtil.substitute(Globalization.getString("user.56"),event.callbackParames[0]),
                  "textFormat":TextFormatLib.format_0x00FF00_12px
               });
            }
            if(wantedSalary)
            {
               MainData.getInstance().userData.isWantedReceived = true;
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":StringUtil.substitute(Globalization.getString("user.56"),event.callbackParames[1]),
                  "textFormat":TextFormatLib.format_0x00FF00_12px
               });
               MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + event.callbackParames[1];
               MainData.getInstance().userData.last_salary_time = TimeManager.getInstance().getTime() / 1000;
               sendNotification(NoticeConst.SC_EVERYDAYSALARY_GETSALARY,event.data);
            }
            if(prestigeSalary)
            {
               MainData.getInstance().charityData.isPrestigeReceived = true;
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":StringUtil.substitute(Globalization.getString("user.56"),event.callbackParames[2]),
                  "textFormat":TextFormatLib.format_0x00FF00_12px
               });
               MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + event.callbackParames[2];
               sendNotification(NoticeConst.SC_EVERYDAYSALARY_GETSALARY,event.data);
            }
            sendNotification(NoticeConst.SC_EVERYDAYSALARY_GETSALARY,event.data);
         }
      }
      
      private function onGetVipSalaryCallback(param1:SocketDataEvent) : void
      {
         var vip:int = 0;
         var salary:XML = null;
         var event:SocketDataEvent = param1;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_EVERYDAYSALARY_GET_VIPSALARY,this.onGetVipSalaryCallback);
         if(event.data != "err")
         {
            MainData.getInstance().charityData.isReceived = true;
            vip = int(MainData.getInstance().userData.vip);
            salary = XmlManager.getXml("vipSalary").children().(@vip == vip)[0];
            OnLineRewardManager.setRewards(MainData.getInstance().userData,salary.@prizeID,MainData.getInstance().groupData.roleModle.level);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("user.56"),event.callbackParames[0]),
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
            sendNotification(NoticeConst.SC_EVERYDAYSALARY_GETSALARY,event.data);
         }
      }
      
      private function onGetWantedSalaryCallback(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_EVERYDAYSALARY_GET_WANTEDSALARY,this.onGetWantedSalaryCallback);
         if(param1.data != "err")
         {
            MainData.getInstance().userData.isWantedReceived = true;
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("user.56"),param1.callbackParames[0]),
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + param1.callbackParames[0];
            MainData.getInstance().userData.last_salary_time = TimeManager.getInstance().getTime() / 1000;
            sendNotification(NoticeConst.SC_EVERYDAYSALARY_GETSALARY,param1.data);
         }
      }
      
      private function onGetPrestigeSalaryCallback(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_EVERYDAYSALARY_GET_PRESTIGESALARY,this.onGetPrestigeSalaryCallback);
         if(param1.data != "err")
         {
            MainData.getInstance().charityData.isPrestigeReceived = true;
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("user.56"),param1.callbackParames[0]),
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + param1.callbackParames[0];
            sendNotification(NoticeConst.SC_EVERYDAYSALARY_GETSALARY,param1.data);
         }
      }
   }
}

