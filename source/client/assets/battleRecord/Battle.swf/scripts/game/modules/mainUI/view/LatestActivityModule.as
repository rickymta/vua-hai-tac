package game.modules.mainUI.view
{
   import game.modules.mainUI.mediator.LatestActivityMediator;
   import game.modules.mainUI.view.mc.ActivityLatestIcon;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModulePart;
   import game.xmlParsers.activity.Activity;
   import game.xmlParsers.activity.ActivityAction;
   import game.xmlParsers.activity.ActivityManager;
   import game.xmlParsers.activity.ActivityType;
   import mmo.Core;
   import mmo.ui.control.UISprite;
   
   public class LatestActivityModule extends UISprite implements IModulePart
   {
      
      public static const START_COUNT_TIMER_TYPE:String = "StartTimer";
      
      public static const END_COUNT_TIMER_TYPE:String = "EndTimer";
      
      public static const ENTER_PIRATE_BATTLE:String = "game.modules.mainUI.view.ENTER_PIRATE_BATTLE_SPEED";
      
      public static const JOIN_PIRATE_ARENA:String = "game.modules.mainUI.view.ENTER_PIRATE_ARENA";
      
      public static const JOIN_BOAT_BATTLE:String = "game.modules.mainUI.view.JOIN_BOAT_BATTLE";
      
      public static const PIRATE_BATTLE_LEVEL_LIMIT:int = 40;
      
      public static const LATEST_ACTIVITY_TIME:int = 900;
      
      public static const JOIN_KING_PEAK:String = "game.modules.mainUI.view.JOIN_KING_PEAK";
      
      public static const KING_PEAK_LEVEL_LIMIT:uint = 70;
      
      private var _activityIconArr:Array = [];
      
      private var _julongBossBtn:ActivityLatestIcon;
      
      private var _xiaoyaoBossBtn:ActivityLatestIcon;
      
      private var _challengeBtn:ActivityLatestIcon;
      
      private var _pirateBtn:ActivityLatestIcon;
      
      private var _randomBossBtn:ActivityLatestIcon;
      
      private var _boatBtn:ActivityLatestIcon;
      
      private var _pirateArenaBtn:ActivityLatestIcon;
      
      private var _guildDefendBtn:ActivityLatestIcon;
      
      private var _kingPeakBtn:ActivityLatestIcon;
      
      public var showHandler:Function;
      
      public function LatestActivityModule()
      {
         super();
         this.initUI();
      }
      
      private function initUI() : void
      {
         this._julongBossBtn = new ActivityLatestIcon(1,this);
         this._julongBossBtn.changeFun = this.resetButton;
         this._xiaoyaoBossBtn = new ActivityLatestIcon(3,this);
         this._xiaoyaoBossBtn.changeFun = this.resetButton;
         this._challengeBtn = new ActivityLatestIcon(6,this);
         this._challengeBtn.changeFun = this.resetButton;
         this._pirateBtn = new ActivityLatestIcon(8,this);
         this._pirateBtn.changeFun = this.resetButton;
         this._randomBossBtn = new ActivityLatestIcon(13,this);
         this._randomBossBtn.changeFun = this.resetButton;
         this._boatBtn = new ActivityLatestIcon(15,this);
         this._boatBtn.changeFun = this.resetButton;
         this._pirateArenaBtn = new ActivityLatestIcon(16,this);
         this._pirateArenaBtn.changeFun = this.resetButton;
         this._guildDefendBtn = new ActivityLatestIcon(17,this);
         this._guildDefendBtn.changeFun = this.resetButton;
         this._kingPeakBtn = new ActivityLatestIcon(21,this);
         this._kingPeakBtn.changeFun = this.resetButton;
         this._activityIconArr.push(this._julongBossBtn,this._xiaoyaoBossBtn,this._challengeBtn,this._pirateBtn,this._randomBossBtn,this._pirateArenaBtn,this._boatBtn,this._guildDefendBtn,this._kingPeakBtn);
         AppFacade.instance.registerMediator(new LatestActivityMediator(this));
      }
      
      private function resetButton() : void
      {
         var _loc1_:int = 0;
         var _loc2_:ActivityLatestIcon = null;
         for each(_loc2_ in this._activityIconArr)
         {
            if(_loc2_.parent)
            {
               _loc1_ -= 90;
               _loc2_.x = _loc1_;
            }
         }
         this.stageResizeHandler();
      }
      
      private function setBossStatus(param1:ActivityLatestIcon, param2:Boolean) : void
      {
         var _loc3_:Activity = ActivityManager.getActivityByID(param1.activityId);
         var _loc4_:Number = _loc3_.surplusTime();
         if(param2 && _loc3_.isActive())
         {
            this.addChild(param1);
            param1.setActivityStatus(_loc4_,LatestActivityModule.END_COUNT_TIMER_TYPE);
         }
         else
         {
            param1.clearActivityStatus();
         }
         this.resetButton();
      }
      
      public function showLatestActivity() : void
      {
         var _loc1_:ActivityLatestIcon = null;
         var _loc2_:Activity = null;
         var _loc3_:Number = NaN;
         var _loc4_:Boolean = false;
         for each(_loc1_ in this._activityIconArr)
         {
            if(!_loc1_.isClose)
            {
               _loc2_ = ActivityManager.getActivityByID(_loc1_.activityId);
               if(_loc2_.isShow())
               {
                  _loc4_ = false;
                  if(_loc2_.isActive())
                  {
                     if(_loc2_.type == 0 && int(_loc2_.action) == ActivityAction.BOSS)
                     {
                        AppFacade.instance.sendNotification(NoticeConst.CS_BOSS_CANTERCHECK,_loc2_.actionID);
                     }
                     else if(_loc2_.type != ActivityType.ROB_MONSTER)
                     {
                        _loc4_ = true;
                        _loc3_ = _loc2_.surplusTime();
                        _loc1_.setActivityStatus(_loc3_,LatestActivityModule.END_COUNT_TIMER_TYPE);
                     }
                  }
                  else
                  {
                     _loc3_ = _loc2_.surplusOpenTime();
                     if(_loc3_ == Number.MAX_VALUE)
                     {
                        continue;
                     }
                     if(_loc3_ <= LATEST_ACTIVITY_TIME * 1000)
                     {
                        _loc4_ = true;
                     }
                     _loc3_ = int(_loc3_ / 1000);
                     _loc1_.setActivityStatus(_loc3_,LatestActivityModule.START_COUNT_TIMER_TYPE);
                  }
                  if(_loc4_)
                  {
                     this.addChild(_loc1_);
                  }
               }
            }
         }
         this.resetButton();
      }
      
      public function showBossActivity(param1:Boolean, param2:int) : void
      {
         var _loc3_:ActivityLatestIcon = null;
         if(param2 == 15)
         {
            _loc3_ = this._julongBossBtn;
         }
         else if(param2 == 16)
         {
            _loc3_ = this._xiaoyaoBossBtn;
         }
         if(_loc3_.isClose)
         {
            return;
         }
         this.setBossStatus(_loc3_,param1);
      }
      
      public function stageResizeHandler() : void
      {
         this.x = Core.stgW - 4;
         this.y = Core.stgH - 170;
      }
      
      public function show(param1:Object) : void
      {
         this.showHandler && this.showHandler(param1);
      }
      
      public function close() : void
      {
         var _loc1_:ActivityLatestIcon = null;
         for each(_loc1_ in this._activityIconArr)
         {
            _loc1_.clearActivityStatus();
         }
      }
   }
}

