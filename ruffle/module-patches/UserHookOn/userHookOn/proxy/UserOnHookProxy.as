package userHookOn.proxy
{
   import game.Environment;
   import game.data.MainData;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import game.xmlParsers.holiday.HolidayActivity;
   import game.xmlParsers.holiday.HolidayActivityManager;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import userHookOn.data.PracticeDataManager;
   import userHookOn.data.UserOnHookData;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class UserOnHookProxy extends Proxy
   {
      
      public static const NAME:String = "UserOnHookProxy";
      
      private var _hookOnTime:int = 28800;
      
      private var _userHookOnData:UserOnHookData = new UserOnHookData();
      
      public function UserOnHookProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      public function get userGold() : Number
      {
         return MainData.getInstance().userData.gold_num;
      }
      
      public function get userVip() : int
      {
         return MainData.getInstance().userData.vip;
      }
      
      public function get userEfficiency() : int
      {
         var _loc3_:int = 0;
         var _loc1_:int = 4 * MainData.getInstance().groupData.roleModle.level;
         var _loc2_:HolidayActivity = HolidayActivityManager.getInstance().getActiveHoliday();
         if(_loc2_)
         {
            _loc3_ = int(_loc2_.lilian);
            _loc1_ = Math.floor(_loc1_ * (1 + _loc3_ / 10000));
         }
         return _loc1_;
      }
      
      public function get speedEfficiency() : int
      {
         return 30 * this.userEfficiency;
      }
      
      public function get speedupAllNum() : int
      {
         var vipXMLList:XMLList = null;
         vipXMLList = XmlManager.vipConfing.vip.(@level == userVip);
         return vipXMLList.@hangSpeed_num;
      }
      
      public function get startTime() : int
      {
         return data.start_time;
      }
      
      public function get upgradeStatus() : int
      {
         return data.open_full_day;
      }
      
      public function get speedupTimes() : int
      {
         return data.acc_times;
      }
      
      public function get totalExp() : int
      {
         return data.totalExp;
      }
      
      private function get thisSpeedupNum() : int
      {
         return data.total_acc_times;
      }
      
      public function setEfficiency() : void
      {
         this._userHookOnData.efficiency = this.userEfficiency;
         this._userHookOnData.speedupExp = this.speedEfficiency;
      }
      
      public function get speedupFastNum() : int
      {
         return this.speedupAllNum - this.speedupTimes >= 10 ? 10 : int(this.speedupAllNum - this.speedupTimes);
      }
      
      public function setUserHookOnData() : UserOnHookData
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = false;
         this._userHookOnData.upgradeStatus = this.upgradeStatus;
         this._userHookOnData.surplusTime = this.surOnHookTime;
         this._userHookOnData.hookOnTime = this._hookOnTime;
         this._userHookOnData.surSpeedupNum = this.speedupAllNum - this.speedupTimes;
         this._userHookOnData.speedNumMax = this.speedupAllNum;
         if(MainData.getInstance().groupData.roleModle.level < Environment.USER_MAX_LEVEL)
         {
            _loc1_ = this.userVip >= 1 && this.upgradeStatus == 0;
            _loc2_ = this.userVip >= 3 && this.upgradeStatus == 1;
            if(_loc1_ || _loc2_)
            {
               this._userHookOnData.isUpgradeBtnView = true;
            }
            else
            {
               this._userHookOnData.isUpgradeBtnView = false;
            }
         }
         else
         {
            this._userHookOnData.isUpgradeBtnView = false;
         }
         this._userHookOnData.speedHalfGold = PracticeDataManager.getSpeedGold(this.speedupTimes);
         this._userHookOnData.speedFastGold = PracticeDataManager.getSpeedFaseGlod(this.speedupTimes,this.speedupFastNum);
         this._userHookOnData.accumulateExp = this.totalExp;
         return this._userHookOnData;
      }
      
      public function get surOnHookTime() : int
      {
         var _loc1_:int = TimeManager.getInstance().getTime() / 1000 - this.startTime + this.thisSpeedupNum * 30 * 60;
         switch(this.upgradeStatus)
         {
            case 0:
               this._hookOnTime = 8 * 3600;
               break;
            case 1:
               this._hookOnTime = 12 * 3600;
               break;
            case 2:
               this._hookOnTime = 24 * 3600;
         }
         if(this._hookOnTime - _loc1_ <= 0)
         {
            return 0;
         }
         return this._hookOnTime - _loc1_;
      }
      
      private function changeSpeedupData() : void
      {
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - PracticeDataManager.getSpeedGold(this.speedupTimes);
         ++data.acc_times;
         ++data.total_acc_times;
         data.totalExp += this.speedEfficiency;
      }
      
      private function changeSpeedupFastData(param1:int) : void
      {
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - PracticeDataManager.getSpeedFaseGlod(this.speedupTimes,param1);
         data.totalExp += param1 * this.speedEfficiency;
         data.total_acc_times += param1;
         data.acc_times += param1;
      }
      
      public function handlerCommand(param1:String, param2:Object) : void
      {
         var _loc3_:Array = param2 as Array;
         switch(param1)
         {
            case NoticeConst.CS_ENTER_PRACTICE:
               BabelTimeSocket.getInstance().regCallback(NetConst.RE_ENTER_PRACTICE,this.enterPracticeHandler);
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ENTER_PRACTICE,new SocketCallback(NetConst.RE_ENTER_PRACTICE));
               break;
            case NoticeConst.CS_SPEEDUP_HALF_HOUR:
               BabelTimeSocket.getInstance().regCallback(NetConst.RE_SPEEDUP_HALF_HOUR,this.speedupHalfHour);
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SPEEDUP_HALF_HOUR,new SocketCallback(NetConst.RE_SPEEDUP_HALF_HOUR));
               break;
            case NoticeConst.CS_SPEEDUP_FAST:
               BabelTimeSocket.getInstance().regCallback(NetConst.RE_SPEEDUP_FAST,this.speedupFastHandler);
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SPEEDUP_FAST,new SocketCallback(NetConst.RE_SPEEDUP_FAST,[_loc3_[0]]),_loc3_[0]);
               break;
            case NoticeConst.CS_UPGRADE_PRACTICE:
               BabelTimeSocket.getInstance().regCallback(NetConst.RE_OPEN_FULL_DAY,this.upgradeHandler);
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_OPEN_FULL_DAY,new SocketCallback(NetConst.RE_OPEN_FULL_DAY,[_loc3_[0],_loc3_[1]]));
               break;
            case NoticeConst.CS_GET_EXPS:
               BabelTimeSocket.getInstance().regCallback(NetConst.RE_GETEXP_PRACTICE,this.getExpsHandler);
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GETEXP_PRACTICE,new SocketCallback(NetConst.RE_GETEXP_PRACTICE));
         }
      }
      
      private function enterPracticeHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:Date = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ENTER_PRACTICE,this.enterPracticeHandler);
         if(param1.data.hasOwnProperty("start_time"))
         {
            _loc2_ = TimeManager.setTimezoneOffset(param1.data.start_time * 1000);
            param1.data.start_time = _loc2_.time / 1000;
         }
         setData(param1.data);
         sendNotification(NoticeConst.SC_ENTER_PRACTICE);
      }
      
      private function speedupHalfHour(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SPEEDUP_HALF_HOUR,this.speedupHalfHour);
         if(param1.data == "ok")
         {
            this.changeSpeedupData();
            sendNotification(NoticeConst.SC_SPEEDUP_HALF_HOUR);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("practice.10"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
      }
      
      private function speedupFastHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SPEEDUP_FAST,this.speedupFastHandler);
         if(param1.data != "err")
         {
            _loc2_ = int(param1.data);
            if(_loc2_ <= 0)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("practice.27"),
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
               return;
            }
            this.changeSpeedupFastData(_loc2_);
            sendNotification(NoticeConst.SC_SPEEDUP_FAST);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("practice.27"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
      }
      
      private function upgradeHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_OPEN_FULL_DAY,this.upgradeHandler);
         var _loc2_:int = int(param1.callbackParames[0]);
         var _loc3_:int = int(param1.callbackParames[1]);
         if(param1.data != "err")
         {
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc2_;
            sendNotification(NoticeConst.SC_GET_EXPS,[param1.data.exp,param1.data.lv]);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Gl.13"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
      }
      
      private function getExpsHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GETEXP_PRACTICE,this.getExpsHandler);
         sendNotification(NoticeConst.PRACTICE_GET_EXP);
         sendNotification(NoticeConst.SC_GET_EXPS,[param1.data.exp,param1.data.lv]);
      }
   }
}

