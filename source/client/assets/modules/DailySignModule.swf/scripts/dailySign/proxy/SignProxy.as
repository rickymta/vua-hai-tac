package dailySign.proxy
{
   import game.data.MainData;
   import game.items.framework.items.ItemFactory;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class SignProxy extends Proxy
   {
      
      public static const NAME:String = "game.modules.dailySign.proxy.SignProxy";
      
      private var monthDay:Array = [31,28,31,30,31,30,31,31,30,31,30,31];
      
      public var signData:Object;
      
      public function SignProxy()
      {
         super(NAME);
      }
      
      public function sign(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_REWARD_SIGN,this.signHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_REWARD_SIGN,new SocketCallback(NetConst.RE_REWARD_SIGN),param1);
      }
      
      private function signHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:String = null;
         var _loc3_:* = undefined;
         var _loc4_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_REWARD_SIGN,this.signHandler);
         if(param1.data.ret == "ok")
         {
            this.getSign();
            _loc2_ = Globalization.getString("sign.1");
            param1.data.reward.belly && (MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + int(param1.data.reward.belly));
            _loc2_ = _loc2_ + ("\n" + Globalization.beili + " +" + param1.data.reward.belly);
            param1.data.reward.belly && (_loc2_);
            param1.data.reward.experience && (MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num + int(param1.data.reward.experience));
            _loc2_ = _loc2_ + ("\n" + Globalization.yueli + " +" + param1.data.reward.experience);
            param1.data.reward.experience && (_loc2_);
            param1.data.reward.gold && (MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num + int(param1.data.reward.gold));
            _loc2_ = _loc2_ + ("\n" + Globalization.jinbi + " +" + param1.data.reward.gold);
            param1.data.reward.gold && (_loc2_);
            param1.data.reward.execution && (MainData.getInstance().userData.cur_execution = MainData.getInstance().userData.cur_execution + int(param1.data.reward.execution));
            _loc2_ = _loc2_ + ("\n" + Globalization.xingdongli + " +" + param1.data.reward.execution);
            param1.data.reward.execution && (_loc2_);
            param1.data.reward.prestige && (MainData.getInstance().userData.prestige_num = MainData.getInstance().userData.prestige_num + int(param1.data.reward.prestige));
            _loc2_ = _loc2_ + ("\n" + Globalization.shengwang + " +" + param1.data.reward.prestige);
            param1.data.reward.prestige && (_loc2_);
            for(_loc3_ in param1.data.reward.grid)
            {
               _loc4_ = int(MainData.getInstance().bagData.userBag.numItem(param1.data.reward.grid[_loc3_].item_id));
               MainData.getInstance().bagData.setGridItem(_loc3_,ItemFactory.creatItem(param1.data.reward.grid[_loc3_]));
               _loc2_ += "\n" + MainData.getInstance().bagData.userBag.getGridByIndex(_loc3_).name + "*" + String(param1.data.reward.grid[_loc3_].item_num - _loc4_);
            }
            MainData.getInstance().signData.step = MainData.getInstance().signData.step + 1;
            MainData.getInstance().signData.sign_time = TimeManager.getInstance().getTime();
            MainData.getInstance().signData.canSign = false;
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc2_,
               "textFormat":TextFormatLib.format_0x00FF00_14px,
               "runTime":4
            });
            sendNotification(NoticeConst.SC_SIGN_UPGRADE);
         }
         else if(param1.data.ret == "signed")
         {
            MainData.getInstance().signData.canSign = false;
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("sign.2"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         else if(param1.data.ret == "out_of_date")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("sign.3"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            MainData.getInstance().signData.runing = false;
            MainData.getInstance().signData.canSign = false;
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("sign.4"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
      
      public function upgrade() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SIGN_UPGRADE,this.upgradeHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SIGN_UPGRADE,new SocketCallback(NetConst.RE_SIGN_UPGRADE));
      }
      
      private function upgradeHandler(param1:SocketDataEvent) : void
      {
         if(param1.data.ret == "ok")
         {
            MainData.getInstance().signData.id = param1.data.res.id;
            MainData.getInstance().signData.step = param1.data.res.step;
            MainData.getInstance().signData.sign_time = TimeManager.setTimezoneOffset(param1.data.res.sign_time * 1000).time;
            MainData.getInstance().signData.canSign = true;
            sendNotification(NoticeConst.SC_SIGN_UPGRADE);
         }
      }
      
      public function getSignInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_DAY_SIGN_INFO,this.signInfo);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_DAY_SIGN_INFO,new SocketCallback(NetConst.RE_DAY_SIGN_INFO));
      }
      
      public function signInfo(param1:SocketDataEvent) : void
      {
         this.signData = param1.data.va_signInfo.sign;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_DAY_SIGN_INFO,this.signInfo);
         sendNotification(NoticeConst.SC_SIGN_PANEL_INIT,param1.data);
      }
      
      public function getSign() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_DAILY_SIGN,this.updateSign);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_DAILY_SIGN,new SocketCallback(NetConst.RE_DAILY_SIGN));
      }
      
      public function updateSign(param1:SocketDataEvent) : void
      {
         var _loc2_:String = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_DAILY_SIGN,this.updateSign);
         if(param1.data == "ok")
         {
            if(TimeManager.getInstance().getHour() <= 4)
            {
               if(TimeManager.getInstance().getDate() == 1)
               {
                  _loc2_ = String(TimeManager.getInstance().getYear()) + this.getNum(TimeManager.getInstance().getMonth()) + this.monthDay[TimeManager.getInstance().getMonth() - 1];
               }
               else
               {
                  _loc2_ = String(TimeManager.getInstance().getYear()) + this.getNum(TimeManager.getInstance().getMonth() + 1) + this.getNum(TimeManager.getInstance().getDate() - 1);
               }
               this.signData[_loc2_] = _loc2_;
            }
            else
            {
               _loc2_ = String(TimeManager.getInstance().getYear()) + this.getNum(TimeManager.getInstance().getMonth() + 1) + this.getNum(TimeManager.getInstance().getDate());
               this.signData[_loc2_] = _loc2_;
            }
            sendNotification(NoticeConst.SC_SIGN_DAY,this.signData);
         }
      }
      
      private function getNum(param1:int) : String
      {
         return param1 < 10 ? String("0" + param1) : String(param1);
      }
      
      public function plusSign(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_DAILY_FILL_SIGN,this.plusFun);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_DAILY_FILL_SIGN,new SocketCallback(NetConst.RE_DAILY_FILL_SIGN,[param1]),param1[0]);
      }
      
      public function plusFun(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_DAILY_FILL_SIGN,this.plusFun);
         if(param1.data == "ok")
         {
            _loc2_ = int(param1.callbackParames[0][0]);
            _loc3_ = int(param1.callbackParames[0][1]);
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc3_;
            this.signData[_loc2_] = String(_loc2_);
            sendNotification(NoticeConst.SC_PLUS_SIGN,this.signData);
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("daySign.2")});
         }
      }
      
      public function gainReward(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_DAILY_SIGN_REWARD,this.getSignReward);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_DAILY_SIGN_REWARD,new SocketCallback(NetConst.RE_DAILY_SIGN_REWARD,[param1]),param1[0],param1[1]);
      }
      
      public function getSignReward(param1:SocketDataEvent) : void
      {
         var _loc2_:String = null;
         var _loc3_:* = undefined;
         var _loc4_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_DAILY_SIGN_REWARD,this.getSignReward);
         if(param1.data != "err")
         {
            _loc2_ = Globalization.getString("sign.1");
            param1.data.belly && (MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + int(param1.data.belly));
            _loc2_ = _loc2_ + ("\n" + Globalization.beili + " +" + param1.data.belly);
            param1.data.belly && (_loc2_);
            param1.data.experience && (MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num + int(param1.data.experience));
            _loc2_ = _loc2_ + ("\n" + Globalization.yueli + " +" + param1.data.experience);
            param1.data.experience && (_loc2_);
            param1.data.gold && (MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num + int(param1.data.gold));
            _loc2_ = _loc2_ + ("\n" + Globalization.jinbi + " +" + param1.data.gold);
            param1.data.gold && (_loc2_);
            param1.data.execution && (MainData.getInstance().userData.cur_execution = MainData.getInstance().userData.cur_execution + int(param1.data.execution));
            _loc2_ = _loc2_ + ("\n" + Globalization.xingdongli + " +" + param1.data.execution);
            param1.data.execution && (_loc2_);
            param1.data.prestige && (MainData.getInstance().userData.prestige_num = MainData.getInstance().userData.prestige_num + int(param1.data.prestige));
            _loc2_ = _loc2_ + ("\n" + Globalization.shengwang + " +" + param1.data.prestige);
            param1.data.prestige && (_loc2_);
            _loc2_ = _loc2_ + ("\n" + Globalization.getString("split.24") + " +" + param1.data.jew_element);
            param1.data.jew_element && (_loc2_);
            _loc2_ = _loc2_ + ("\n" + Globalization.getString("split.25") + " +" + param1.data.jew_energy);
            param1.data.jew_energy && (_loc2_);
            for(_loc3_ in param1.data.grid)
            {
               _loc4_ = int(MainData.getInstance().bagData.userBag.numItem(param1.data.grid[_loc3_].item_id));
               MainData.getInstance().bagData.setGridItem(_loc3_,ItemFactory.creatItem(param1.data.grid[_loc3_]));
               _loc2_ += "\n" + MainData.getInstance().bagData.userBag.getGridByIndex(_loc3_).name + "*" + String(param1.data.grid[_loc3_].item_num - _loc4_);
            }
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc2_,
               "textFormat":TextFormatLib.format_0x00FF00_14px,
               "runTime":4
            });
            sendNotification(NoticeConst.SC_SIGN_REWARD,param1.callbackParames[0]);
         }
      }
   }
}

