package game.modules.mainUI.view.mc
{
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.Environment;
   import game.behavior.BehaviorManager;
   import game.behavior.effects.FloatBehavior;
   import game.behavior.effects.GlowBehavior;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.group.HeroDetailData;
   import game.data.serviceChallenge.PeakFightState;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.modules.activity.proxy.ActivityProxy;
   import game.modules.mainUI.view.LatestActivityModule;
   import game.modules.task.model.TeamTools;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.xmlParsers.activity.Activity;
   import game.xmlParsers.activity.ActivityAction;
   import game.xmlParsers.activity.ActivityManager;
   import game.xmlParsers.activity.ActivityType;
   import game.xmlParsers.activity.categoryActivity.BoatChallengeActi;
   import game.xmlParsers.activity.categoryActivity.GuildDefendActi;
   import game.xmlParsers.activity.categoryActivity.PirateArenaActi;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.utils.CountTimer;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class ActivityLatestIcon extends UISprite
   {
      
      private var _imgSp:Sprite;
      
      private var _imgIcon:Icon;
      
      private var _closeBtn:ImgButton;
      
      private var _tipsLabel:Label;
      
      private var _startCountTimer:CountTimer;
      
      private var _endCountTimer:CountTimer;
      
      private var _isActivite:Boolean = false;
      
      private var _parentCon:DisplayObjectContainer;
      
      public var activityId:int;
      
      public var isClose:Boolean = false;
      
      public var changeFun:Function;
      
      public function ActivityLatestIcon(param1:int, param2:DisplayObjectContainer)
      {
         super();
         this.activityId = param1;
         this._parentCon = param2;
         this._imgSp = new Sprite();
         this._imgSp.x = 17;
         this.addChild(this._imgSp);
         this._imgSp.buttonMode = true;
         this._imgSp.mouseChildren = false;
         this._imgSp.addEventListener(MouseEvent.CLICK,this.onClickImgBtn);
         var _loc3_:UISkin = UIManager.getUISkin("latestActivityBorder");
         this._imgSp.addChild(_loc3_);
         var _loc4_:Activity = ActivityManager.getActivityByID(this.activityId);
         this._imgIcon = new Icon();
         this._imgIcon.setData(UrlManager.getActivityIconUrl(_loc4_.icon));
         this._imgIcon.x = 8;
         this._imgIcon.y = 8;
         this._imgSp.addChild(this._imgIcon);
         this._closeBtn = new ImgButton(UIManager.getMultiUISkin("latestCloseBtn"));
         this._closeBtn.x = 72;
         this._closeBtn.y = -8;
         this.addChild(this._closeBtn);
         this._closeBtn.visible = false;
         this._closeBtn.addEventListener(MouseEvent.CLICK,this.onClickCloseBtn);
         var _loc5_:UISkin = UIManager.getUISkin("latestActivityBg");
         _loc5_.y = _loc3_.height;
         this.addChild(_loc5_);
         this._tipsLabel = new Label("",TextFormatLib.format_0xFFF000_12px);
         this._tipsLabel.y = _loc3_.height;
         this._tipsLabel.autoSize = "center";
         this._tipsLabel.width = _loc5_.width;
         this.addChild(this._tipsLabel);
         this._startCountTimer = new CountTimer();
         this._startCountTimer.addEventListener(CountTimer.EVENT_TIMER,this.onCountTimer);
         this._startCountTimer.addEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.onStartTimerComplete);
         this._endCountTimer = new CountTimer();
         this._endCountTimer.addEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.onEndTimerComplete);
         this.addEventListener(MouseEvent.ROLL_OVER,this.onOverHandler);
         this.addEventListener(MouseEvent.ROLL_OUT,this.onOverHandler);
      }
      
      private function onClickCloseBtn(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         this.isClose = true;
         this.parent && this.parent.removeChild(this);
         this.dispose();
         this._startCountTimer.stop();
         this._startCountTimer = null;
         this._endCountTimer.stop();
         this._endCountTimer = null;
         this._isActivite = false;
         this.changeFun && this.changeFun();
         this.removeBtnLight();
      }
      
      private function onClickImgBtn(param1:MouseEvent) : void
      {
         var _loc3_:HeroDetailData = null;
         var _loc4_:int = 0;
         var _loc5_:ActivityProxy = null;
         var _loc6_:Array = null;
         var _loc7_:Date = null;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:int = 0;
         var _loc14_:int = 0;
         var _loc15_:Number = NaN;
         var _loc16_:int = 0;
         var _loc17_:int = 0;
         var _loc18_:String = null;
         var _loc19_:int = 0;
         var _loc20_:String = null;
         var _loc21_:Point = null;
         var _loc22_:String = null;
         var _loc2_:Activity = ActivityManager.getActivityByID(this.activityId);
         if(this._isActivite)
         {
            if(_loc2_.type == ActivityType.LEITAI)
            {
               GameScene.enterScene(GameScene.CHALLENGE);
               return;
            }
            _loc3_ = MainData.getInstance().groupData.roleModle;
            _loc4_ = _loc3_.level;
            if(_loc2_.type == ActivityType.BATTLE_GROUND)
            {
               if(TeamTools.isMopup())
               {
                  return;
               }
               if(_loc4_ < LatestActivityModule.PIRATE_BATTLE_LEVEL_LIMIT)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("activity.37"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               if(Environment.loadingParams.hasOwnProperty("openDateTime"))
               {
                  _loc6_ = Environment.loadingParams.openDateTime.toString().split("-");
                  _loc7_ = new Date(_loc6_[0],_loc6_[1] - 1,_loc6_[2],_loc6_[3],_loc6_[4],_loc6_[5]);
                  _loc8_ = TimeManager.getInstance().getTime();
                  _loc9_ = 6 * 24 * 60 * 60 * 1000;
                  _loc10_ = _loc8_ - _loc7_.getTime();
                  if(_loc10_ < _loc9_)
                  {
                     _loc11_ = _loc9_ - _loc10_;
                     _loc12_ = _loc11_ / 1000;
                     _loc13_ = _loc12_ / (24 * 3600);
                     _loc14_ = (_loc12_ - _loc13_ * 24 * 3600) / 3600;
                     AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":StringUtil.substitute(Globalization.getString("activity.38"),_loc13_,_loc14_),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     return;
                  }
               }
               if(_loc2_.isInSecondBattle())
               {
                  _loc15_ = _loc2_.secondStartTime();
                  _loc16_ = int(_loc15_ / 60);
                  _loc17_ = _loc15_ % 60;
                  _loc18_ = StringUtil.substitute(Globalization.getString("activity.39"),_loc16_,_loc17_);
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":_loc18_,
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               _loc5_ = AppFacade.instance.retrieveProxy(ActivityProxy.NAME) as ActivityProxy;
               _loc5_.getBattleFightBot("activityLatest");
               return;
            }
            if(int(_loc2_.action) == ActivityAction.BOSS)
            {
               if(TeamTools.isMopup())
               {
                  return;
               }
               _loc5_ = AppFacade.instance.retrieveProxy(ActivityProxy.NAME) as ActivityProxy;
               _loc5_.getBossBot(int(_loc2_.actionID),"activityLatest");
               return;
            }
            if(_loc2_.type == ActivityType.PIRATE_ARENA_BATTLE)
            {
               if(TeamTools.isMopup())
               {
                  return;
               }
               if(PopUpCenter.containsWin(ModuleName.COPY_HOOKON_ATTACK))
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.fubenguajitishi});
                  return;
               }
               AppFacade.instance.sendNotification(NoticeConst.CS_ACTIVITY_PIRATE_ARENA_LOGIN);
               return;
            }
            if(_loc2_.type == ActivityType.STRIDE_BOAT_BATTLE)
            {
               if(TeamTools.isMopup())
               {
                  return;
               }
               if(PopUpCenter.containsWin(ModuleName.COPY_HOOKON_ATTACK))
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.fubenguajitishi});
                  return;
               }
               AppFacade.instance.sendNotification(LatestActivityModule.JOIN_BOAT_BATTLE);
               return;
            }
            if(_loc2_.type == ActivityType.GUILD_DEFEND)
            {
               if(GameScene.getCurrentScene() == GameScene.CLUB)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("activity.127")});
                  return;
               }
               AppFacade.instance.sendNotification(NoticeConst.ENTER_CLUB);
               return;
            }
            if(_loc2_.type == ActivityType.PEAK_FIGHT)
            {
               _loc19_ = MainData.getInstance().peakFightData.id;
               _loc20_ = PeakFightState.getCurWholeProgressState(_loc19_);
               if(_loc20_ != PeakFightState.STATE_SIGN)
               {
                  _loc21_ = new Point(1024,440);
                  this.clearActivityStatus();
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("PeakFightActivity.15"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px,
                     "point":_loc21_
                  });
                  return;
               }
               if(_loc4_ < LatestActivityModule.PIRATE_BATTLE_LEVEL_LIMIT)
               {
                  _loc22_ = StringUtil.substitute(Globalization.getString("PeakFightActivity.31"),LatestActivityModule.PIRATE_BATTLE_LEVEL_LIMIT);
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":_loc22_,
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               if(PopUpCenter.containsWin(ModuleName.MODULE_ACTIVITY))
               {
                  PopUpCenter.removePopUp(ModuleName.MODULE_ACTIVITY);
               }
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.MODULE_ACTIVITY,ModuleParams.act_Open,"peakFight_applyWin"));
               return;
            }
         }
         else
         {
            if(_loc2_.type == ActivityType.STRIDE_BOAT_BATTLE)
            {
               if((_loc2_ as BoatChallengeActi).isApply() || (_loc2_ as BoatChallengeActi).isAssginRoom())
               {
                  if(PopUpCenter.containsWin(ModuleName.MODULE_ACTIVITY))
                  {
                     return;
                  }
                  AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.MODULE_ACTIVITY,ModuleParams.act_Open,"boat"));
                  return;
               }
            }
            if(_loc2_.type == ActivityType.PIRATE_ARENA_BATTLE)
            {
               if(_loc2_.isApplyStep() || (_loc2_ as PirateArenaActi).isAssginRoom())
               {
                  if(PopUpCenter.containsWin(ModuleName.MODULE_ACTIVITY))
                  {
                     return;
                  }
                  AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.MODULE_ACTIVITY,ModuleParams.act_Open,"pirateArena"));
                  return;
               }
            }
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("latestActivity.2"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      private function onStartTimerComplete(param1:Event) : void
      {
         if(this.activityId == 13)
         {
            this.parent && this.parent.removeChild(this);
            return;
         }
         this._tipsLabel.text = Globalization.getString("latestActivity.1");
         this.addBtnLight();
         var _loc2_:Activity = ActivityManager.getActivityByID(this.activityId);
         var _loc3_:Number = _loc2_.surplusTime();
         this.setActivityStatus(_loc3_,LatestActivityModule.END_COUNT_TIMER_TYPE);
         if(this.activityId == 17 && GameScene.getCurrentScene() == GameScene.CLUB)
         {
            if(!(_loc2_ as GuildDefendActi).canJoinActivity())
            {
               return;
            }
            this.guildDefendHandler(true);
         }
      }
      
      private function onCountTimer(param1:Event) : void
      {
         this._tipsLabel.text = this._startCountTimer.nextTimeFormat;
         if(this._startCountTimer.nextTime <= LatestActivityModule.LATEST_ACTIVITY_TIME)
         {
            if(!this.parent)
            {
               this._parentCon.addChild(this);
               this.changeFun && this.changeFun();
            }
         }
      }
      
      private function onEndTimerComplete(param1:Event) : void
      {
         this.parent && this.parent.removeChild(this);
         this._isActivite = false;
         this.removeBtnLight();
         this.changeFun && this.changeFun();
         if(this.activityId == 17 && GameScene.getCurrentScene() == GameScene.CLUB)
         {
            this.guildDefendHandler(false);
            AppFacade.instance.sendNotification(NoticeConst.SC_GUILD_DEFEND_END);
         }
      }
      
      private function onOverHandler(param1:MouseEvent) : void
      {
         switch(param1.type)
         {
            case MouseEvent.ROLL_OVER:
               this._closeBtn.visible = true;
               break;
            case MouseEvent.ROLL_OUT:
               this._closeBtn.visible = false;
         }
      }
      
      private function addBtnLight() : void
      {
         BehaviorManager.getInstance().addBehaviorAt(FloatBehavior,this._imgSp,0.5,0,3);
         BehaviorManager.getInstance().addBehaviorAt(GlowBehavior,this._imgSp,{
            "duration":0.5,
            "strength":1.5,
            "color":9561600
         });
      }
      
      private function removeBtnLight() : void
      {
         BehaviorManager.getInstance().removeBehavior(FloatBehavior,this._imgSp);
         BehaviorManager.getInstance().removeBehavior(GlowBehavior,this._imgSp);
      }
      
      private function guildDefendHandler(param1:Boolean) : void
      {
         var _loc4_:int = 0;
         var _loc2_:int = param1 ? ModuleParams.act_Close : ModuleParams.act_Open;
         var _loc3_:int = param1 ? ModuleParams.act_Open : ModuleParams.act_Close;
         var _loc5_:int = 0;
         var _loc6_:Array = [ModuleName.module_TopSpecialButtonModule,ModuleName.module_TaskTrack];
         _loc4_ = int(_loc6_.length);
         while(_loc5_ < _loc4_)
         {
            AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(_loc6_[_loc5_],_loc2_));
            _loc5_++;
         }
         var _loc7_:Array = [ModuleName.GUILD_DEFEND_CD_MODULE,ModuleName.GUILD_DEFEND_RANK_MODULE];
         _loc4_ = int(_loc7_.length);
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(_loc7_[_loc5_],_loc3_));
            _loc5_++;
         }
      }
      
      public function setActivityStatus(param1:Number, param2:String) : void
      {
         if(param2 == LatestActivityModule.START_COUNT_TIMER_TYPE)
         {
            this._startCountTimer.start(param1);
            this._isActivite = false;
         }
         else if(param2 == LatestActivityModule.END_COUNT_TIMER_TYPE)
         {
            this._endCountTimer.start(param1);
            this._isActivite = true;
            this._tipsLabel.text = Globalization.getString("latestActivity.1");
            this.addBtnLight();
         }
      }
      
      public function clearActivityStatus() : void
      {
         this.parent && this.parent.removeChild(this);
         this.removeBtnLight();
         if(this._startCountTimer)
         {
            this._startCountTimer.stop();
         }
         if(this._endCountTimer)
         {
            this._endCountTimer.stop();
         }
         this._isActivite = false;
      }
   }
}

