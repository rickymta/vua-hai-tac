package activity.view.activityItem
{
   import activity.data.PeakFightGLData;
   import activity.view.mc.peakFight.PeakFightBtns;
   import activity.view.win.peakFight.BattleRecordWin;
   import activity.view.win.peakFight.PeakFightApplyWin;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.serviceChallenge.PeakFightState;
   import game.manager.AssetManager;
   import game.modules.activity.view.win.help.KingFightActivityHelp;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.xmlParsers.activity.Activity;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.utils.CountTimer;
   import mx.utils.StringUtil;
   import util.openModule;
   import util.time.TimeManager;
   
   public class PeakFightActivityItem extends BaseActicityItem
   {
      
      public static const STATE_APPLY:uint = 1;
      
      public static const STATE_READ_INFO:uint = 2;
      
      public static const STATE_START:uint = 3;
      
      public static const STATE_ACT_OVER:uint = 4;
      
      private var _data:Activity;
      
      private var _peakBtns:PeakFightBtns;
      
      private const PEAK_FIGHT_NAME:String = "peak_fight";
      
      private var _peakFightData:Object;
      
      private var _applyWin:PeakFightApplyWin;
      
      private var _kingFightHelpWin:KingFightActivityHelp;
      
      private var hallOfFameMc:MovieClip;
      
      private var _updateBattle_cdTimer:CountTimer;
      
      private var _isClickedUpdateBtn:Boolean;
      
      public var isFirstApplyOk:Boolean = false;
      
      private var signned:Boolean;
      
      private var curr_state:String;
      
      private var id:int;
      
      public function PeakFightActivityItem(param1:Activity)
      {
         super(param1);
         this._data = param1;
         this._updateBattle_cdTimer = this._updateBattle_cdTimer || new CountTimer();
         this._updateBattle_cdTimer.nextTime = 0;
         this.createHallMc();
         this.initBtnUI();
      }
      
      private function createHallMc() : void
      {
         this.hallOfFameMc = AssetManager.getMc("HallOfFrameMc");
         this.hallOfFameMc.x = 310;
         this.hallOfFameMc.buttonMode = true;
         this.hallOfFameMc.mouseChildren = false;
      }
      
      public function initBtnUI() : void
      {
         this._peakBtns = this._peakBtns || new PeakFightBtns();
         this.id = MainData.getInstance().peakFightData.id;
         this.curr_state = PeakFightState.getCurWholeProgressState(this.id);
         this.signned = MainData.getInstance().peakFightData.hasSignnedUp;
         var _loc1_:XML = PeakFightState.getXML();
         var _loc2_:String = String(_loc1_.@signTime).split("|")[0];
         var _loc3_:Number = Number(PeakFightState.parseDate(_loc2_).time);
         var _loc4_:Number = Number(TimeManager.getInstance().getTime());
         this._peakBtns.showWinnerBtn.visible = false;
         if(this.id == 1)
         {
            if(this.curr_state == PeakFightState.STATE_SIGN_BEFORE)
            {
               this._peakBtns.showWinnerBtn.visible = false;
            }
            else if(this.curr_state == PeakFightState.STATE_GET_PRIZE || this.curr_state == PeakFightState.STATE_ACTIVITY_OVER)
            {
               this._peakBtns.showWinnerBtn.visible = true;
            }
         }
         else if(this.id > 1)
         {
            if(_loc4_ < _loc3_ || this.curr_state == PeakFightState.STATE_ACTIVITY_OVER)
            {
               this._peakBtns.showWinnerBtn.visible = true;
            }
         }
         if(this.curr_state == PeakFightState.STATE_ACTIVITY_OVER || this.curr_state == PeakFightState.STATE_SIGN_BEFORE)
         {
            this._peakBtns.applyBtn.visible = false;
         }
         else if(this.curr_state == PeakFightState.STATE_SIGN || this.curr_state == PeakFightState.STATE_APPLY$SELECT_GAP)
         {
            this._peakBtns.changeApplyBtnState(PeakFightBtns.STATE_APPLY_1);
            this._peakBtns.showWinnerBtn.visible = false;
         }
         else if(this.curr_state == PeakFightState.STATE_SELECT_WINNER)
         {
            this._peakBtns.changeApplyBtnState(PeakFightBtns.STATE_APPLY_2);
         }
         else if(this.curr_state == PeakFightState.STATE_SELECT$PROMOTION_GAP || this.curr_state == PeakFightState.STATE_PROMOTION_WINNER || this.curr_state == PeakFightState.STATE_PROMOTION$FINAL_WINNER_GAP || this.curr_state == PeakFightState.STATE_FINAL_WINNER)
         {
            this._peakBtns.changeApplyBtnState(PeakFightBtns.STATE_APPLY_3);
         }
         this._peakBtns.updateBtns();
         if(!this._peakBtns.hasEventListener(MouseEvent.CLICK))
         {
            this._peakBtns.addEventListener(MouseEvent.CLICK,this.applyBtnClickHandler);
         }
         if(!this.hallOfFameMc.hasEventListener(MouseEvent.CLICK))
         {
            this.hallOfFameMc.addEventListener(MouseEvent.CLICK,this.applyBtnClickHandler);
         }
         this.hallOfFameMc.gotoAndPlay(2);
         this.setPeakFightBtnsAlignMiddle();
      }
      
      private function setPeakFightBtnsAlignMiddle() : void
      {
         var _loc1_:int = 420;
         if(this._peakBtns.viewBtnNum == 5)
         {
            this._peakBtns.x = 0;
         }
         else if(this._peakBtns.viewBtnNum < 5)
         {
            this._peakBtns.x = (_loc1_ - this._peakBtns.width) / 2;
         }
      }
      
      protected function applyBtnClickHandler(param1:MouseEvent) : void
      {
         switch(param1.target)
         {
            case this._peakBtns.rankRewardsBtn:
            case this._peakBtns.showWinnerBtn:
            case this.hallOfFameMc:
               if(!this.checkLevel())
               {
                  this.showUserTip(PeakFightGLData.lv_is_low);
                  return;
               }
         }
         switch(param1.target)
         {
            case this._peakBtns.rankRewardsBtn:
               openModule(ModuleName.KINGPEAK_PRIZE_WINDOW,true,null,true,true);
               break;
            case this._peakBtns.showWinnerBtn:
               this.curr_state = PeakFightState.getCurWholeProgressState(this.id);
               if(this.curr_state == PeakFightState.STATE_ACTIVITY_OVER || this.curr_state == PeakFightState.STATE_SIGN_BEFORE)
               {
                  GameScene.enterScene(GameScene.KINGPEAKMAINSENCE);
               }
               else
               {
                  AppFacade.instance.sendNotification(NoticeConst.CS_ACTIVITY_PEAKKING_LOGIN);
               }
               break;
            case this._peakBtns.applyBtn:
               this.handleApplyBtnclick();
               break;
            case this._peakBtns.activityRuleBtn:
               this.showHelpWin();
               break;
            case this._peakBtns.exhangeShopBtn:
               if(this.curr_state == PeakFightState.STATE_ACTIVITY_OVER || this.curr_state == PeakFightState.STATE_GET_PRIZE || this.curr_state == PeakFightState.STATE_SIGN_BEFORE)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":PeakFightGLData.is_not_activity,
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               openModule(ModuleName.PEAKEDNESSWINDOW);
               break;
            case this.hallOfFameMc:
               this.curr_state = PeakFightState.getCurWholeProgressState(this.id);
               this.id = MainData.getInstance().peakFightData.id;
               if(this.id == 1)
               {
                  if(this.curr_state == PeakFightState.STATE_ACTIVITY_OVER)
                  {
                     GameScene.enterScene(GameScene.HALLOFFAMEMAINSENCE);
                  }
                  else
                  {
                     this.showUserTip(PeakFightGLData.click_hallOfMc_fail);
                  }
               }
               else
               {
                  GameScene.enterScene(GameScene.HALLOFFAMEMAINSENCE);
               }
         }
      }
      
      private function handleApplyBtnclick() : void
      {
         var _loc1_:int = this._peakBtns.curr_apply_state;
         if(!this.checkLevel())
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":PeakFightGLData.lv_is_low,
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         switch(_loc1_)
         {
            case PeakFightBtns.STATE_APPLY_1:
               this.openPeakFightApplyWin();
               break;
            case PeakFightBtns.STATE_APPLY_2:
               if(!this.signned)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":PeakFightGLData.is_not_signed,
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               AppFacade.instance.sendNotification(NoticeConst.CS_WORLDFIGHT_GETSELECT_INFO);
               break;
            case PeakFightBtns.STATE_APPLY_3:
               AppFacade.instance.sendNotification(NoticeConst.CS_ACTIVITY_PEAKKING_LOGIN);
               break;
            case PeakFightBtns.STATE_APPLY_4:
         }
      }
      
      public function showWinnerWin(param1:Object) : void
      {
         var _loc2_:BattleRecordWin = new BattleRecordWin();
         var _loc3_:Boolean = Boolean(MainData.getInstance().peakFightData.isAdvanceSign);
         _loc2_.state = _loc3_ ? BattleRecordWin.APPLY_ADVANCE : BattleRecordWin.APPLY_NORMAL;
         PopUpCenter.addPopUp(BattleRecordWin.NAME,_loc2_,true,true,param1);
      }
      
      private function showHelpWin() : void
      {
         this._kingFightHelpWin = new KingFightActivityHelp();
         var _loc1_:String = KingFightActivityHelp.NAME;
         PopUpCenter.addPopUp(_loc1_,this._kingFightHelpWin,true,true);
      }
      
      private function showUserTip(param1:String) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":param1,
            "textFormat":TextFormatLib.format_0x00FF00_14px
         });
      }
      
      private function checkLevel() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:int = int(MainData.getInstance().groupData.roleModle.level);
         var _loc3_:int = int(PeakFightState.getXMLById(1).@needLv_sign);
         if(_loc2_ >= _loc3_)
         {
            _loc1_ = true;
         }
         return _loc1_;
      }
      
      public function openPeakFightApplyWin() : void
      {
         var _loc2_:int = 0;
         var _loc3_:String = null;
         if(!this.checkLevel())
         {
            _loc2_ = int(PeakFightState.getXML().@needLv_sign);
            _loc3_ = StringUtil.substitute(PeakFightGLData.lv_is_low_notSign,_loc2_);
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc3_,
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(PopUpCenter.containsWin(PeakFightApplyWin.NAME))
         {
            PopUpCenter.removePopUp(PeakFightApplyWin.NAME);
         }
         this._applyWin = new PeakFightApplyWin();
         this._applyWin.applyBtn.enabled = true;
         this._applyWin.addEventListener(MouseEvent.CLICK,this.applyWinClickHandler);
         var _loc1_:Object = {};
         _loc1_.sign = MainData.getInstance().peakFightData.hasSignnedUp;
         _loc1_.rest = MainData.getInstance().peakFightData.restAdvanceNum;
         PopUpCenter.addPopUp(PeakFightApplyWin.NAME,this._applyWin,true,true,_loc1_);
         if(this._updateBattle_cdTimer.nextTime > 0)
         {
            this._applyWin.updateBattleInfoBtn.enabled = false;
            this._applyWin.updateBattleTimerLab.visible = true;
         }
         if(this.isFirstApplyOk)
         {
            this.startCountTimer();
         }
      }
      
      public function closePeakFIghtApplyWin() : void
      {
         if(!this._applyWin)
         {
            return;
         }
         this._applyWin.close();
      }
      
      protected function applyWinClickHandler(param1:MouseEvent) : void
      {
         switch(param1.target)
         {
            case this._applyWin.applyBtn:
               this.handleApply();
               break;
            case this._applyWin.cancelBtn:
               this.closePeakFIghtApplyWin();
               break;
            case this._applyWin.updateBattleInfoBtn:
               this.updateBattleVal();
         }
      }
      
      private function updateBattleVal() : void
      {
         var _loc2_:String = null;
         var _loc3_:XML = null;
         var _loc4_:Number = NaN;
         var _loc1_:Boolean = this.getUpdateBattleRestTime();
         if(!_loc1_)
         {
            _loc2_ = PeakFightGLData.not_updateBattleVal;
            _loc3_ = PeakFightState.getXMLById(this.id);
            _loc4_ = Number(_loc3_.@cd_time_fresh.split("|")[1]);
            _loc2_ = StringUtil.substitute(_loc2_,_loc4_);
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc2_,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         this.startCountTimer();
         AppFacade.instance.sendNotification(NoticeConst.CS_WORLDFIGHT_UPDATE_SIGNUPINFO);
      }
      
      public function startCountTimer() : void
      {
         if(this._applyWin)
         {
            this._applyWin.updateBattleInfoBtn.enabled = false;
            this._applyWin.updateBattleTimerLab.visible = true;
         }
         if(this._updateBattle_cdTimer.nextTime > 0)
         {
            return;
         }
         this._updateBattle_cdTimer.addEventListener(CountTimer.EVENT_TIMER,this.cd_timerHandler);
         this._updateBattle_cdTimer.addEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.cd_timerHandler);
         this._updateBattle_cdTimer.start(this.getCdTime());
      }
      
      private function getCdTime() : Number
      {
         var _loc1_:int = int(MainData.getInstance().peakFightData.id);
         var _loc2_:XML = PeakFightState.getXMLById(_loc1_);
         return _loc2_.@cd_time_fresh.split("|")[0];
      }
      
      private function getUpdateBattleRestTime() : Boolean
      {
         var _loc1_:int = int(MainData.getInstance().peakFightData.id);
         var _loc2_:XML = PeakFightState.getXMLById(_loc1_);
         var _loc3_:Number = Number(_loc2_.@cd_time_fresh.split("|")[1]);
         var _loc4_:Number = Number(PeakFightState.getFirstTime(0)[0]);
         var _loc5_:Number = Number(TimeManager.getInstance().getTime());
         if(_loc5_ + _loc3_ * 1000 < _loc4_)
         {
            return true;
         }
         return false;
      }
      
      private function cd_timerHandler(param1:Event) : void
      {
         switch(param1.type)
         {
            case CountTimer.EVENT_TIMER:
               this._applyWin.updateBattleTimerLab.text = this._updateBattle_cdTimer.nextTimeFormat;
               break;
            case CountTimer.EVENT_TIMERCOMPLETE:
               this.isFirstApplyOk = false;
               this._updateBattle_cdTimer.removeEventListener(CountTimer.EVENT_TIMER,this.cd_timerHandler);
               this._updateBattle_cdTimer.removeEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.cd_timerHandler);
               this._applyWin.updateBattleTimerLab.visible = false;
               this._applyWin.updateBattleInfoBtn.enabled = true;
         }
      }
      
      public function peakFightApplyBtn(param1:Boolean) : void
      {
         this._peakBtns.applyBtn.enabled = param1;
      }
      
      private function checkTimeInSign() : Boolean
      {
         var _loc1_:int = int(MainData.getInstance().peakFightData.id);
         var _loc2_:String = PeakFightState.getCurWholeProgressState(_loc1_);
         if(_loc2_ != PeakFightState.STATE_SIGN)
         {
            return false;
         }
         return true;
      }
      
      private function handleApply() : void
      {
         if(!this.checkTimeInSign())
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":PeakFightGLData.sign_over,
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(this._applyWin.isCanApply())
         {
            this._applyWin.applyBtn.enabled = false;
            this.closePeakFIghtApplyWin();
            if(this._applyWin.currApplyState == PeakFightApplyWin.STATE_NORMAL)
            {
               AppFacade.instance.sendNotification(NoticeConst.CS_GET_WORLDFIGHT_SIGNUP_NORMAL);
            }
            else if(this._applyWin.currApplyState == PeakFightApplyWin.STATE_SPECIAL)
            {
               AppFacade.instance.sendNotification(NoticeConst.CS_GET_WORLDFIGHT_SIGNUP_ADANCE);
            }
            this.peakFightApplyBtn(false);
         }
      }
      
      private function checkActive() : Boolean
      {
         return false;
      }
      
      override public function showBtns() : void
      {
         this.removeBtns();
         addChild(this._peakBtns);
         addChild(this.hallOfFameMc);
      }
      
      override public function removeBtns() : void
      {
         super.removeBtns();
      }
      
      override public function get diffX() : int
      {
         return 340;
      }
   }
}

