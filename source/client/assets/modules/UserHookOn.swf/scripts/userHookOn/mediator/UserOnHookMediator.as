package userHookOn.mediator
{
   import game.Environment;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.modules.guide.manager.GuideManager;
   import game.modules.guide.step.Step;
   import game.modules.onhook.proxy.PracticeProxy;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.window.VIPPopWindow;
   import mmo.utils.Guid;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import userHookOn.command.userOnHookCommand;
   import userHookOn.data.PracticeDataManager;
   import userHookOn.event.UserOnHookEvent;
   import userHookOn.proxy.UserOnHookProxy;
   import userHookOn.view.UserOnHookWindow;
   import util.Globalization;
   
   public class UserOnHookMediator extends PirateMediator
   {
      
      public static const NAME:String = "UserOnHookMediator";
      
      private var _userHookOnWindow:UserOnHookWindow;
      
      private var _getExp:int = 0;
      
      private var _level:int = 0;
      
      public function UserOnHookMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._userHookOnWindow = param1 as UserOnHookWindow;
         this._userHookOnWindow.showHander = this.showHandler;
         this._userHookOnWindow.addEventListener(UserOnHookEvent.SPEEDUP_HALF_HOUR,this.speedupHandler);
         this._userHookOnWindow.addEventListener(UserOnHookEvent.SPEEDUP_FAST,this.speedupFastHandler);
         this._userHookOnWindow.addEventListener(UserOnHookEvent.UPGRADE_PRACTICE,this.upgradeHandler);
         this._userHookOnWindow.addEventListener(UserOnHookEvent.GET_EXPS,this.getExpsHandler);
         this._userHookOnWindow.addEventListener(UserOnHookEvent.GET_EXPS_COMPLETE,this.getExpsComHandler);
      }
      
      private function showHandler(param1:Object) : void
      {
         checkDataAvialable(this.onComplete);
      }
      
      private function onComplete() : void
      {
         this.bindUserData();
         sendNotification(NoticeConst.CS_ENTER_PRACTICE);
         GuideManager.getInstance().getRunningGuide(Step.PRACTICE,this._userHookOnWindow);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData,MainData.getInstance().groupData];
      }
      
      private function bindUserData() : void
      {
         MainData.getInstance().groupData.roleModle.bindSetter("level",this.changeLevelHandler);
      }
      
      private function changeLevelHandler(param1:int) : void
      {
         var _loc2_:UserOnHookProxy = facade.retrieveProxy(UserOnHookProxy.NAME) as UserOnHookProxy;
         _loc2_.setEfficiency();
         this._userHookOnWindow.refreshEfficiency(_loc2_.userEfficiency,_loc2_.speedEfficiency);
      }
      
      private function setHookOnWindow() : void
      {
         var _loc1_:UserOnHookProxy = facade.retrieveProxy(UserOnHookProxy.NAME) as UserOnHookProxy;
         this._userHookOnWindow.setUserHookOn(_loc1_.setUserHookOnData());
         var _loc2_:PracticeProxy = facade.retrieveProxy(PracticeProxy.NAME) as PracticeProxy;
         if(MainData.getInstance().groupData.roleModle.level >= Environment.USER_MAX_LEVEL)
         {
            _loc2_.stopTimerWhenLevelMax();
            return;
         }
         _loc2_.changeTimer(_loc1_.surOnHookTime);
      }
      
      private function speedupHandler(param1:UserOnHookEvent) : void
      {
         var _loc2_:UserOnHookProxy = facade.retrieveProxy(UserOnHookProxy.NAME) as UserOnHookProxy;
         var _loc3_:int = PracticeDataManager.getSpeedGold(_loc2_.speedupTimes);
         var _loc4_:Boolean = _loc2_.userGold >= _loc3_ ? true : false;
         var _loc5_:Boolean = _loc2_.speedupAllNum - _loc2_.speedupTimes > 0 ? true : false;
         var _loc6_:Boolean = _loc2_.surOnHookTime >= 30 * 60 ? true : false;
         if(!_loc4_)
         {
            this._userHookOnWindow.speedupTips(PracticeDataManager.GOLD_NOTENOUGH,1);
            return;
         }
         if(!_loc5_)
         {
            this._userHookOnWindow.speedupTips(PracticeDataManager.NUM_NOTENOUGH,1);
            return;
         }
         if(!_loc6_)
         {
            this._userHookOnWindow.speedupTips(PracticeDataManager.TIME_NOTENOUGH,1);
            return;
         }
         sendNotification(NoticeConst.CS_SPEEDUP_HALF_HOUR);
      }
      
      private function speedupFastHandler(param1:UserOnHookEvent) : void
      {
         var proxy:UserOnHookProxy = null;
         var canSpeedNum:int = 0;
         var event:UserOnHookEvent = param1;
         var getCanSpeedNum:Function = function(param1:int, param2:String = "time"):int
         {
            var _loc4_:Boolean = false;
            var _loc5_:int = 0;
            var _loc3_:* = param1;
            while(_loc3_ > 0)
            {
               if(param2 == "gold")
               {
                  _loc5_ = PracticeDataManager.getSpeedFaseGlod(proxy.speedupTimes,_loc3_);
                  _loc4_ = proxy.userGold >= _loc5_ ? true : false;
               }
               else
               {
                  _loc4_ = proxy.surOnHookTime >= 30 * 60 * _loc3_ ? true : false;
               }
               if(_loc4_)
               {
                  return _loc3_;
               }
               _loc3_--;
            }
            return 0;
         };
         proxy = facade.retrieveProxy(UserOnHookProxy.NAME) as UserOnHookProxy;
         var surSpeedNum:int = proxy.speedupFastNum;
         var needGold:int = PracticeDataManager.getSpeedFaseGlod(proxy.speedupTimes,surSpeedNum);
         var goldEnough:Boolean = proxy.userGold >= needGold ? true : false;
         var timeEnough:Boolean = proxy.surOnHookTime >= 30 * 60 * surSpeedNum ? true : false;
         canSpeedNum = 0;
         if(!goldEnough)
         {
            canSpeedNum = getCanSpeedNum(surSpeedNum - 1,"gold");
            if(canSpeedNum > 0)
            {
               canSpeedNum = getCanSpeedNum(canSpeedNum);
               if(canSpeedNum > 0)
               {
                  needGold = PracticeDataManager.getSpeedFaseGlod(proxy.speedupTimes,canSpeedNum);
                  PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("practice.25"),canSpeedNum,needGold),function():void
                  {
                     sendNotification(NoticeConst.CS_SPEEDUP_FAST,[canSpeedNum]);
                  },null,0,true);
                  return;
               }
               this._userHookOnWindow.speedupTips(PracticeDataManager.TIME_NOTENOUGH,2);
               return;
            }
            this._userHookOnWindow.speedupTips(PracticeDataManager.GOLD_NOTENOUGH,2);
            return;
         }
         if(!timeEnough)
         {
            canSpeedNum = getCanSpeedNum(surSpeedNum - 1);
            if(canSpeedNum > 0)
            {
               needGold = PracticeDataManager.getSpeedFaseGlod(proxy.speedupTimes,canSpeedNum);
               PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("practice.26"),canSpeedNum,needGold),function():void
               {
                  sendNotification(NoticeConst.CS_SPEEDUP_FAST,[canSpeedNum]);
               },null,0,true);
               return;
            }
            this._userHookOnWindow.speedupTips(PracticeDataManager.TIME_NOTENOUGH,2);
            return;
         }
         sendNotification(NoticeConst.CS_SPEEDUP_FAST,[surSpeedNum]);
      }
      
      private function upgradeHandler(param1:UserOnHookEvent) : void
      {
         var proxy:UserOnHookProxy = null;
         var upgradeNeedGold:int = 0;
         var upgradeHour:int = 0;
         var vipWin:VIPPopWindow = null;
         var event:UserOnHookEvent = param1;
         proxy = facade.retrieveProxy(UserOnHookProxy.NAME) as UserOnHookProxy;
         upgradeNeedGold = 0;
         upgradeHour = 12;
         var userVip:int = proxy.userVip;
         if(userVip < 3 && proxy.upgradeStatus == 0)
         {
            vipWin = new VIPPopWindow(Globalization.getString("practice.5"));
            PopUpCenter.addPopUp(Guid.getUID(),vipWin,true,true);
            return;
         }
         if(userVip < 5 && proxy.upgradeStatus == 1)
         {
            vipWin = new VIPPopWindow(Globalization.getString("practice.6"));
            PopUpCenter.addPopUp(Guid.getUID(),vipWin,true,true);
            return;
         }
         if(proxy.upgradeStatus == 0)
         {
            upgradeNeedGold = PracticeDataManager.getUpgrade12Gold(proxy.userVip);
            upgradeHour = 12;
         }
         else if(proxy.upgradeStatus == 1)
         {
            upgradeNeedGold = PracticeDataManager.getUpgrade24Gold(proxy.userVip);
            upgradeHour = 24;
         }
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("practice.7"),upgradeHour,upgradeNeedGold),function():void
         {
            if(proxy.userGold < upgradeNeedGold)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("practice.8"),
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
               return;
            }
            sendNotification(NoticeConst.CS_UPGRADE_PRACTICE,[upgradeNeedGold,upgradeHour]);
         },null,0,true);
      }
      
      private function getExpsHandler(param1:UserOnHookEvent) : void
      {
         if(MainData.getInstance().groupData.roleModle.level >= Environment.USER_MAX_LEVEL)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("practice.9"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         sendNotification(NoticeConst.CS_GET_EXPS);
      }
      
      private function getExpsBack() : void
      {
         this._userHookOnWindow.updateGetExps();
         sendNotification(NoticeConst.CS_ENTER_PRACTICE);
      }
      
      private function getExpsComHandler(param1:UserOnHookEvent) : void
      {
         MainData.getInstance().groupData.addRoleHeroExpTo(this._getExp,this._level);
      }
      
      override public function onRegister() : void
      {
         if(!facade.hasProxy(UserOnHookProxy.NAME))
         {
            facade.registerProxy(new UserOnHookProxy());
         }
         facade.registerCommand(NoticeConst.CS_ENTER_PRACTICE,userOnHookCommand);
         facade.registerCommand(NoticeConst.CS_SPEEDUP_HALF_HOUR,userOnHookCommand);
         facade.registerCommand(NoticeConst.CS_SPEEDUP_FAST,userOnHookCommand);
         facade.registerCommand(NoticeConst.CS_UPGRADE_PRACTICE,userOnHookCommand);
         facade.registerCommand(NoticeConst.CS_GET_EXPS,userOnHookCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_SPEEDUP_HALF_HOUR);
         facade.removeCommand(NoticeConst.CS_SPEEDUP_FAST);
         facade.removeCommand(NoticeConst.CS_ENTER_PRACTICE);
         facade.removeCommand(NoticeConst.CS_UPGRADE_PRACTICE);
         facade.removeCommand(NoticeConst.CS_GET_EXPS);
         MainData.getInstance().groupData.roleModle.unBindSetter("level",this.changeLevelHandler);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.SC_ENTER_PRACTICE:
               this.setHookOnWindow();
               break;
            case NoticeConst.SC_SPEEDUP_HALF_HOUR:
               this.setHookOnWindow();
               break;
            case NoticeConst.SC_SPEEDUP_FAST:
               this.setHookOnWindow();
               break;
            case NoticeConst.SC_GET_EXPS:
               this._getExp = param1.getBody()[0];
               this._level = param1.getBody()[1];
               this.getExpsBack();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_ENTER_PRACTICE,NoticeConst.SC_SPEEDUP_HALF_HOUR,NoticeConst.SC_GET_EXPS,NoticeConst.SC_SPEEDUP_FAST];
      }
   }
}

