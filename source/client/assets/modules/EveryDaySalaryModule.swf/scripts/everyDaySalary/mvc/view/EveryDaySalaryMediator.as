package everyDaySalary.mvc.view
{
   import everyDaySalary.mvc.controller.EveryDaySalaryCommand;
   import everyDaySalary.mvc.model.EveryDaySalaryProxy;
   import flash.events.MouseEvent;
   import game.CheckIsToday;
   import game.Environment;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.xmlParsers.user.VIPData;
   import game.xmlParsers.user.VIPManager;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class EveryDaySalaryMediator extends PirateMediator implements IMediator
   {
      
      public static const NAME:String = "everyDaySalary.mvc.EveryDaySalaryMediator";
      
      private var _isVipPay:Boolean;
      
      private var _isPrestigePay:Boolean;
      
      private var _isWantedPay:Boolean;
      
      private var _vipBelly:Number;
      
      private var _prestigeBelly:Number;
      
      private var _wantedBelly:Number;
      
      public function EveryDaySalaryMediator(param1:EveryDaySalaryWindow)
      {
         super(NAME,param1);
         this.view.showHander = this.showHander;
      }
      
      private function showHander(param1:Object) : void
      {
         checkDataAvialable(this.checkOver);
      }
      
      private function checkOver() : void
      {
         sendNotification(NoticeConst.CS_EVERYDAYSALARY_GETINFO);
         this.initEvent();
      }
      
      private function initEvent() : void
      {
         this.view.vipButton.addEventListener(MouseEvent.CLICK,this.onGetPayEvent);
         this.view.wantedButton.addEventListener(MouseEvent.CLICK,this.onGetPayEvent);
         this.view.prestigeButton.addEventListener(MouseEvent.CLICK,this.onGetPayEvent);
         this.view.allButton.addEventListener(MouseEvent.CLICK,this.onGetPayEvent);
         this.view.vipPayBtn.addEventListener(MouseEvent.CLICK,function(param1:MouseEvent):void
         {
            AppFacade.instance.sendNotification(NoticeConst.ONLINE_GIVE_GOLD);
         });
      }
      
      protected function onGetPayEvent(param1:MouseEvent) : void
      {
         var _loc2_:int = -1;
         switch(param1.currentTarget)
         {
            case this.view.vipButton:
               _loc2_ = 1;
               break;
            case this.view.wantedButton:
               _loc2_ = 2;
               break;
            case this.view.prestigeButton:
               _loc2_ = 3;
               break;
            case this.view.allButton:
               _loc2_ = 0;
         }
         var _loc3_:Object = {
            "type":_loc2_,
            "isVipPay":this._isVipPay,
            "isWantedPay":this._isWantedPay,
            "isPrestigePay":this._isPrestigePay,
            "vipMoney":this._vipBelly,
            "wantedMoney":this._wantedBelly,
            "prestigeMoney":this._prestigeBelly
         };
         sendNotification(NoticeConst.CS_EVERYDAYSALARY_GETSALARY,_loc3_);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_EVERYDAYSALARY_GETINFO:
               this.update(_loc2_);
               break;
            case NoticeConst.SC_EVERYDAYSALARY_GETSALARY:
               sendNotification(NoticeConst.CS_EVERYDAYSALARY_GETINFO);
               sendNotification(NoticeConst.SC_GIFT_GETVIPSALARY);
               break;
            case NoticeConst.SC_GET_ACHIEVEMENTS_POINTS + "everyDay":
               this.initWantedData(_loc2_);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_EVERYDAYSALARY_GETINFO,NoticeConst.SC_EVERYDAYSALARY_GETSALARY,NoticeConst.SC_GET_ACHIEVEMENTS_POINTS + "everyDay"];
      }
      
      override public function onRegister() : void
      {
         AppFacade.instance.registerProxy(new EveryDaySalaryProxy());
         AppFacade.instance.registerCommand(NoticeConst.CS_EVERYDAYSALARY_GETINFO,EveryDaySalaryCommand);
         AppFacade.instance.registerCommand(NoticeConst.CS_EVERYDAYSALARY_GETSALARY,EveryDaySalaryCommand);
         AppFacade.instance.registerCommand(NoticeConst.CS_GET_ACHIEVEMENTS_POINTS + "everyDay",EveryDaySalaryCommand);
      }
      
      override public function onRemove() : void
      {
         AppFacade.instance.removeProxy(EveryDaySalaryProxy.NAME);
         AppFacade.instance.removeCommand(NoticeConst.CS_EVERYDAYSALARY_GETINFO);
         AppFacade.instance.removeCommand(NoticeConst.CS_EVERYDAYSALARY_GETSALARY);
         AppFacade.instance.removeCommand(NoticeConst.CS_GET_ACHIEVEMENTS_POINTS + "everyDay");
      }
      
      public function update(param1:Object) : void
      {
         this.setButtonEnabled(param1);
         this.initVipData();
         this.initPrestigeData();
         sendNotification(NoticeConst.CS_GET_ACHIEVEMENTS_POINTS + "everyDay");
      }
      
      private function setButtonEnabled(param1:Object) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = false;
         var _loc7_:int = 0;
         if(param1)
         {
            _loc2_ = Number(param1.salary_time);
            _loc3_ = Number(param1.prestige_salary_time);
            this._isVipPay = CheckIsToday.isTodayUse(_loc2_ * 1000);
            this._isPrestigePay = CheckIsToday.isTodayUse(_loc3_ * 1000);
            _loc4_ = !CheckIsToday.isTodayUse(_loc2_ * 1000);
            _loc5_ = !CheckIsToday.isTodayUse(_loc3_ * 1000);
            _loc6_ = !CheckIsToday.isTodayUse(MainData.getInstance().userData.last_salary_time * 1000);
            this.view.vipButton.enabled = _loc4_;
            this.view.prestigeButton.enabled = _loc5_;
            this.view.wantedButton.enabled = _loc6_;
            this.view.allButton.enabled = _loc4_ || _loc5_ || _loc6_;
            _loc7_ = int(MainData.getInstance().userData.vip);
            this.view.vipButton.visible = _loc7_ > 0;
            this.view.vipPayBtn.visible = _loc7_ <= 0;
            if(_loc7_ < 5)
            {
               this.view.allButton.enabled = false;
            }
         }
      }
      
      private function initPrestigeData() : void
      {
         var prestige:int = 0;
         var prestigeXML:XML = null;
         var lv:int = 0;
         var curXML:XMLList = null;
         var nextXML:XMLList = null;
         var getPrestigeLv:Function = function(param1:int):int
         {
            var needReward:int = 0;
            var prestige:int = param1;
            var level:int = 1;
            var len:int = prestigeXML.children().length();
            while(true)
            {
               needReward = int(prestigeXML.children().(@level == level).@nextLv_need);
               if(prestige < needReward)
               {
                  break;
               }
               if(level >= len)
               {
                  level = len;
                  break;
               }
               level++;
            }
            return level;
         };
         prestige = int(MainData.getInstance().userData.prestige_num);
         prestigeXML = XmlManager.getXml("prestige_salary");
         lv = getPrestigeLv(prestige);
         curXML = prestigeXML.children().(@level == lv);
         nextXML = prestigeXML.children().(@level == lv + 1);
         this.view._tfPrestigeLv.text = lv.toString();
         this.view.prestige.x = this.view._tfPrestigeLv.x + this.view._tfPrestigeLv.textWidth + 2;
         this.view._tfPrestigeAward.htmlText = StringUtil.substitute(Globalization.getString("everydaySalary.9"),int(curXML.@pay));
         this._prestigeBelly = Number(curXML.@pay);
         if(nextXML.length() == 0)
         {
            this.view._tfPrestigeLvCondition.htmlText = Globalization.getString("user.92");
            this.view._tfPrestigeLvCondition.textColor = 16711680;
         }
         else
         {
            this.view._tfPrestigeNextAward.htmlText = StringUtil.substitute(Globalization.getString("everydaySalary.9"),String(nextXML.@pay));
            this.view._tfPrestigeLvCondition.textColor = 65280;
            this.view._tfPrestigeLvCondition.htmlText = StringUtil.substitute(Globalization.getString("everydaySalary.11"),int(curXML.@nextLv_need));
         }
      }
      
      private function initWantedData(param1:Object) : void
      {
         var achieve:int = 0;
         var rewardXML:XML = null;
         var lv:int = 0;
         var curXML:XMLList = null;
         var nextXML:XMLList = null;
         var body:Object = param1;
         var getRewardLv:Function = function(param1:int):int
         {
            var needReward:int = 0;
            var achieve:int = param1;
            var level:int = 1;
            var len:int = rewardXML.children().length();
            while(true)
            {
               needReward = int(rewardXML.children().(@level == level).@nextLv_need);
               if(achieve <= needReward)
               {
                  break;
               }
               if(level >= len)
               {
                  level = len;
                  break;
               }
               level++;
            }
            return level;
         };
         achieve = body as int;
         rewardXML = XmlManager.getXml("salary");
         lv = getRewardLv(achieve * Environment.USER_REWARD_BASE);
         curXML = rewardXML.children().(@level == lv);
         nextXML = rewardXML.children().(@level == lv + 1);
         this.view._tfWantedLv.text = lv.toString();
         this.view.star.x = this.view._tfWantedLv.x + this.view._tfWantedLv.textWidth + 2;
         this.view._tfWantedAward.htmlText = StringUtil.substitute(Globalization.getString("everydaySalary.9"),int(curXML.@pay));
         this._wantedBelly = Number(curXML.@pay);
         if(nextXML.length() == 0)
         {
            this.view._tfWantedLvCondition.htmlText = Globalization.getString("user.92");
            this.view._tfWantedLvCondition.textColor = 16711680;
         }
         else
         {
            this.view._tfWantedNextAward.htmlText = StringUtil.substitute(Globalization.getString("everydaySalary.9"),String(nextXML.@pay));
            this.view._tfWantedLvCondition.textColor = 65280;
            this.view._tfWantedLvCondition.htmlText = StringUtil.substitute(Globalization.getString("user.26"),int(curXML.@nextLv_need) / 10000);
         }
         this._isWantedPay = CheckIsToday.isTodayUse(MainData.getInstance().userData.last_salary_time * 1000);
         MainData.getInstance().userData.isWantedReceived = this._isWantedPay;
         if(this._isWantedPay)
         {
            this.view.wantedButton.enabled = false;
         }
         else
         {
            this.view.wantedButton.enabled = true;
         }
      }
      
      private function initVipData() : void
      {
         var vip:int = 0;
         var lv:int = 0;
         var salarys:XMLList = null;
         var salary1:XML = null;
         var salary2:XML = null;
         var curGold:int = 0;
         var curVipData:VIPData = null;
         var nextVipData:VIPData = null;
         var curVipDiffGold:int = 0;
         var nextVipDiffGold:int = 0;
         var upgradeNeedGold:int = 0;
         vip = int(MainData.getInstance().userData.vip);
         lv = int(MainData.getInstance().groupData.roleModle.level);
         salarys = XmlManager.getXml("vipSalary").children();
         salary1 = XmlManager.getXml("vipSalary").children().(@vip == vip)[0];
         salary2 = XmlManager.getXml("vipSalary").children().(@vip == vip + 1)[0];
         this.view._vip_txt.text = String(vip);
         if(vip + 1 <= salarys.length())
         {
            this.view._tfVipCondition.htmlText = StringUtil.substitute(Globalization.getString("everydaySalary.3"),vip + 1,this.getPrizeInfo(salary2.@prizeID,lv));
         }
         else
         {
            this.view._tfVipCondition.htmlText = Globalization.getString("vipSalary.3");
         }
         if(salary1)
         {
            this.view._tfVipAward.htmlText = StringUtil.substitute(Globalization.getString("everydaySalary.9"),this.getPrizeInfo(salary1.@prizeID,lv));
            this._vipBelly = Number(this.getPrizeInfo(salary1.@prizeID,lv));
         }
         else
         {
            this.view._tfVipAward.htmlText = StringUtil.substitute(Globalization.getString("everydaySalary.9"),0);
            this._vipBelly = 0;
         }
         curGold = int(MainData.getInstance().userData.charge_gold);
         curVipData = VIPManager.instance.getVIPDataByVIP(vip);
         nextVipData = VIPManager.instance.getVIPDataByVIP(vip + 1);
         curVipDiffGold = curGold - curVipData.rechargeValue;
         nextVipDiffGold = nextVipData.rechargeValue - curVipData.rechargeValue;
         upgradeNeedGold = nextVipData.rechargeValue - curGold;
         if(nextVipDiffGold <= 0)
         {
            this.view._rechargeProgress.updateProgressByVal(curGold,curVipData.rechargeValue);
            this.view._progressLabel.text = StringUtil.substitute("{0}/{1}",curGold,curVipData.rechargeValue);
         }
         else
         {
            this.view._rechargeProgress.updateProgressByVal(curVipDiffGold,nextVipDiffGold,true);
            this.view._progressLabel.text = StringUtil.substitute("{0}/{1}",curGold,nextVipData.rechargeValue);
         }
      }
      
      private function getPrizeInfo(param1:int, param2:int) : String
      {
         var _loc3_:XML = XmlManager.giftPrize[param1];
         var _loc4_:String = "";
         var _loc5_:int = int(XmlManager.giftPrize[param1].attribute("type_1"));
         var _loc6_:String = XmlManager.giftPrize[param1].attribute("value_1");
         return _loc4_ + int(_loc6_) * param2;
      }
      
      public function get view() : EveryDaySalaryWindow
      {
         return viewComponent as EveryDaySalaryWindow;
      }
   }
}

