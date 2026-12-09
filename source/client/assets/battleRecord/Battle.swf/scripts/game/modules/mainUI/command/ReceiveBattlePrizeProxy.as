package game.modules.mainUI.command
{
   import game.data.MainData;
   import game.items.framework.items.ItemFactory;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import game.xmlParsers.onLineReward.OnLineRewardManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class ReceiveBattlePrizeProxy extends Proxy
   {
      
      public static const NAME:String = "game.modules.mainUI.command.ReceiveBattlePrizeProxy";
      
      private var regressData:Object;
      
      public var growInfo:Object;
      
      public function ReceiveBattlePrizeProxy()
      {
         super(NAME);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ARENA_REWARDREFRESH,this.refreshPrizeButtonHandler);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ISGETPAYREWARD,this.isGetPayRewardHandler);
      }
      
      private function refreshPrizeButtonHandler(param1:SocketDataEvent) : void
      {
         if(param1.data == 1)
         {
            sendNotification(NoticeConst.SHOW_BATTLEAREAPRIZE,true);
         }
      }
      
      public function receiveBattlePrize() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GET_GETPOSITIONREWARD,this.getPositionReward);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_GETPOSITIONREWARD,new SocketCallback(NetConst.RE_GET_GETPOSITIONREWARD));
      }
      
      private function getPositionReward(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GET_GETPOSITIONREWARD,this.getPositionReward);
         if(param1.data.ret == "ok")
         {
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + int(param1.data.res.belly);
            MainData.getInstance().userData.prestige_num = MainData.getInstance().userData.prestige_num + int(param1.data.res.prestige);
            MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num + int(param1.data.res.experience);
            PopUpCenter.alertWin(StringUtil.substitute(Globalization.getString("sign.14"),param1.data.res.round,param1.data.res.position,param1.data.res.belly,param1.data.res.prestige,param1.data.res.experience),null,null,true);
         }
         else if(param1.data.ret == "out_of_date")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("sign.15"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         else if(param1.data.ret == "fail")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("sign.16"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         sendNotification(NoticeConst.SHOW_BATTLEAREAPRIZE,false);
      }
      
      public function hasBattlePrize() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GET_HASREWARD,this.hasRewardHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_HASREWARD,new SocketCallback(NetConst.RE_GET_HASREWARD));
      }
      
      private function hasRewardHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GET_HASREWARD,this.hasRewardHandler);
         if(param1.data == 1)
         {
            sendNotification(NoticeConst.SHOW_BATTLEAREAPRIZE,true);
         }
      }
      
      public function getRewardGold() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_REWARD_GETREWARDGOLD,this.getRewardGoldHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_REWARD_GETREWARDGOLD,new SocketCallback(NetConst.RE_REWARD_GETREWARDGOLD));
      }
      
      private function getRewardGoldHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_REWARD_GETREWARDGOLD,this.getRewardGoldHandler);
         if(param1.data.ret == "ok")
         {
            MainData.getInstance().userData.gold_num = param1.data.res.gold_num;
            MainData.getInstance().userData.charge_gold = param1.data.res.charge_gold;
            MainData.getInstance().userData.vip = param1.data.res.vip;
            MainData.getInstance().goldPackData.receive_time = TimeManager.getInstance().getTime() / 1000;
            MainData.getInstance().goldPackData.step = MainData.getInstance().goldPackData.step + 1;
            sendNotification(NoticeConst.SC_REWARD_GETREWARDGOLD);
         }
         else if(param1.data.ret == "rewarded")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("sign.17"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
      
      public function isGetPayReward() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ISGETPAYREWARD,new SocketCallback(NetConst.RE_ISGETPAYREWARD));
      }
      
      private function isGetPayRewardHandler(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.SC_ISGETPAYREWARD,param1.data);
      }
      
      public function getVipSalary() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GIFT_GETVIPSALARY,this.getVipSalaryHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GIFT_GETVIPSALARY,new SocketCallback(NetConst.RE_GIFT_GETVIPSALARY));
      }
      
      private function getVipSalaryHandler(param1:SocketDataEvent) : void
      {
         var vip:int = 0;
         var salary:XML = null;
         var e:SocketDataEvent = param1;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GIFT_GETVIPSALARY,this.getVipSalaryHandler);
         if(e.data != "err")
         {
            MainData.getInstance().charityData.isReceived = true;
            vip = MainData.getInstance().userData.vip;
            salary = XmlManager.getXml("vipSalary").children().(@vip == vip)[0];
            OnLineRewardManager.setRewards(MainData.getInstance().userData,salary.@prizeID,MainData.getInstance().groupData.roleModle.level);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("openprize.2"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            sendNotification(NoticeConst.SC_GIFT_GETVIPSALARY);
         }
         else if(MainData.getInstance().charityData.isReceived)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("openprize.9"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("valueBook.4"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      public function isRegressPlayer() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_FESTIVAL_GETFEEDBACKUSERINFO,this.isRegressHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_FESTIVAL_GETFEEDBACKUSERINFO,new SocketCallback(NetConst.CS_FESTIVAL_GETFEEDBACKUSERINFO));
      }
      
      private function isRegressHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:Array = null;
         var _loc3_:String = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_FESTIVAL_GETFEEDBACKUSERINFO,this.isRegressHandler);
         if(param1.data.ret == "ok")
         {
            this.regressData = param1.data.res;
            if(this.regressData.hasOwnProperty("prizeInfo"))
            {
               _loc2_ = [];
               for(_loc3_ in this.regressData.prizeInfo.days)
               {
                  _loc2_[int(_loc3_) - 1] = this.regressData.prizeInfo.days[_loc3_];
               }
               this.regressData.prizeInfo.days = _loc2_;
               sendNotification(NoticeConst.SC_REWARD_ISREGRESSPLAYER,this.regressData.prizeInfo.step <= _loc2_.length && _loc2_[_loc2_.length - 1] == 0);
            }
         }
      }
      
      public function isReturnPlayer() : Boolean
      {
         return int(this.regressData.prizeInfo["class"]) != 0;
      }
      
      public function getPlayerPrizeInfo() : Object
      {
         return this.regressData;
      }
      
      public function getReturnAndPlayingPrize(param1:int, param2:int, param3:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_FESTIVAL_TAKERETURNFEEDBACK,this.getReturnPrizeHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_FESTIVAL_TAKERETURNFEEDBACK,new SocketCallback(NetConst.CS_FESTIVAL_TAKERETURNFEEDBACK,[param1,param2,param3]),param2,param1);
      }
      
      private function getReturnPrizeHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:String = null;
         var _loc7_:* = undefined;
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_FESTIVAL_TAKERETURNFEEDBACK,this.getReturnPrizeHandler);
         if(param1.data.ret == "ok")
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = int(param1.callbackParames[1]);
            this.regressData.prizeInfo.days[_loc2_ - 1] = 1;
            if(_loc2_ == this.regressData.prizeInfo.days.length)
            {
               sendNotification(NoticeConst.SC_REWARD_ISREGRESSPLAYER,false);
            }
            _loc4_ = int(param1.callbackParames[2]);
            _loc5_ = MainData.getInstance().groupData.roleModle.level;
            _loc6_ = OnLineRewardManager.getAllRewardInfo(_loc4_,_loc5_,65280);
            for(_loc7_ in param1.data.grid)
            {
               MainData.getInstance().bagData.setGridItem(_loc7_,ItemFactory.creatItem(param1.data.grid[_loc7_]));
            }
            OnLineRewardManager.setRewards(MainData.getInstance().userData,_loc4_,_loc5_);
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc6_,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            sendNotification(NoticeConst.SC_REWARD_GETRETURNPRIZE);
         }
      }
      
      public function getGrowPlanInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_GROWUPPLAN_GETINFO,this.getInfoHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GROWUPPLAN_GETINFO,new SocketCallback(NetConst.CS_GROWUPPLAN_GETINFO));
      }
      
      private function getInfoHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:String = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_GROWUPPLAN_GETINFO,this.getInfoHandler);
         this.growInfo = param1.data;
         if(param1.data != -1 && !(param1.data.prized is Array))
         {
            _loc2_ = 0;
            for(_loc3_ in param1.data.prized)
            {
               _loc2_ += 1;
            }
            this.growInfo.prized.length = _loc2_;
         }
         sendNotification(NoticeConst.SC_GROWPLAN_GETINFO,Boolean(this.growInfo != -1));
      }
      
      public function canRecieveGrowPlaneReward(param1:Array) : Boolean
      {
         var _loc2_:int = int(param1.length);
         var _loc3_:int = Math.floor((TimeManager.getInstance().getTime() - TimeManager.setTimezoneOffset(this.growInfo.days * 1000).time) / (24 * 3600000));
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            if(!this.growInfo.prized[_loc4_])
            {
               if(param1[_loc4_].split("|")[0] <= _loc3_)
               {
                  return true;
               }
            }
            _loc4_++;
         }
         return false;
      }
   }
}

