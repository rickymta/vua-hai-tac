package userHookOn.view
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.Timer;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.grainEffect.GrainMove;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.utils.CountTimer;
   import userHookOn.data.PracticeDataManager;
   import userHookOn.data.UserOnHookData;
   import userHookOn.event.UserOnHookEvent;
   import userHookOn.mediator.UserOnHookMediator;
   import userHookOn.view.ui.UserOnHookUI;
   
   public class UserOnHookWindow extends PopUpWindow
   {
      
      private var _efficiency:int = 0;
      
      private var _userupSeconds:int = 0;
      
      private var _openMode:int = 0;
      
      private var _totalExpOpen:int = 0;
      
      private var _mask8HourTimer:Timer;
      
      private var _mask12HourTimer:Timer;
      
      private var _mask24HourTimer:Timer;
      
      private var _countTimer:CountTimer;
      
      private var _userOnHookUI:UserOnHookUI;
      
      private var _expSprite:Sprite;
      
      private var _expCircleMc:MovieClip;
      
      private var _explodeSwf:MovieClip;
      
      private var _expValue:Label;
      
      private var _grainMove:GrainMove;
      
      public function UserOnHookWindow()
      {
         super(455,323);
         this.isLive = false;
         this.setTitleImageData(UIManager.getUISkin("practice").bitmapData);
         this._userOnHookUI = new UserOnHookUI();
         pane.addChild(this._userOnHookUI);
         this.init();
         AppFacade.instance.registerMediator(new UserOnHookMediator(this));
      }
      
      private function init() : void
      {
         this._expSprite = new Sprite();
         this._expSprite.graphics.beginFill(4076070);
         this._expSprite.graphics.drawCircle(352,79,65);
         this._expSprite.graphics.endFill();
         this._expSprite.buttonMode = true;
         this._expSprite.addEventListener(MouseEvent.CLICK,this.getExpHandler);
         pane.addChild(this._expSprite);
         this._expCircleMc = AssetManager.getMc("ExpEnergeBall");
         this._expCircleMc.x = 265;
         this._expCircleMc.y = 45;
         this._expCircleMc.buttonMode = true;
         this._expCircleMc.addEventListener(MouseEvent.CLICK,this.getExpHandler);
         pane.addChild(this._expCircleMc);
         this._expCircleMc.mask = this._expSprite;
         this._expValue = new Label("",TextFormatLib.format_verdana_0xfff04a_14px,null,true);
         this._expValue.x = 276;
         this._expValue.y = 96;
         this._expValue.autoSize = "center";
         this._expValue.width = 151;
         this._expValue.mouseEnabled = false;
         pane.addChild(this._expValue);
         this._explodeSwf = AssetManager.getMc("ExplodeGrain");
         this._explodeSwf.x = 351;
         this._explodeSwf.y = 72;
         this._explodeSwf.gotoAndStop(1);
         this._countTimer = new CountTimer();
         this._mask8HourTimer = new Timer(1000 * 60 * 3.7);
         this._mask8HourTimer.addEventListener(TimerEvent.TIMER,this.maskMoveHandler);
         this._mask12HourTimer = new Timer(1000 * 60 * 5.6);
         this._mask12HourTimer.addEventListener(TimerEvent.TIMER,this.maskMoveHandler);
         this._mask24HourTimer = new Timer(1000 * 60 * 11);
         this._mask24HourTimer.addEventListener(TimerEvent.TIMER,this.maskMoveHandler);
         this._userOnHookUI.addEventListener(UserOnHookEvent.UPGRADE_PRACTICE,this.upgradeHandler);
         this._grainMove = new GrainMove(0,"grainBlue");
      }
      
      public function setUserHookOn(param1:UserOnHookData) : void
      {
         this._expCircleMc.visible = true;
         this._expCircleMc.play();
         this._userOnHookUI.setOnHookInfo(param1);
         if(param1.surplusTime > 0)
         {
            this._countTimer.start(param1.surplusTime);
            this._countTimer.addEventListener(CountTimer.EVENT_TIMER,this.countTimeHandler);
            this._countTimer.addEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.countCompleteHandler);
         }
         else
         {
            this._userOnHookUI.onHookList2.textValue.text = "00:00:00";
         }
         this._expValue.text = param1.accumulateExp.toString();
         this._totalExpOpen = param1.accumulateExp;
         this._userOnHookUI.speedHalfBtn.addEventListener(MouseEvent.CLICK,this.speedupHandler);
         this._userOnHookUI.speedHalfBtn.unSetToolTip();
         this._userOnHookUI.speedFastBtn.unSetToolTip();
         if(param1.surSpeedupNum <= 0)
         {
            this._userOnHookUI.speedFastBtn.mouseEnabled = false;
            this._userOnHookUI.speedFastBtn.filters = [FilterLib.enbaleFilter];
         }
         else
         {
            this._userOnHookUI.speedFastBtn.mouseEnabled = true;
            this._userOnHookUI.speedFastBtn.filters = [];
            this._userOnHookUI.speedFastBtn.addEventListener(MouseEvent.CLICK,this.speedFastHandler);
         }
         this._userupSeconds = 0;
         var _loc2_:int = param1.hookOnTime - param1.surplusTime;
         this._openMode = param1.upgradeStatus;
         this._expCircleMc.y = 45 - 130 * (_loc2_ / param1.hookOnTime);
         this.getMoveTimer(this._openMode).start();
      }
      
      public function refreshEfficiency(param1:int, param2:int) : void
      {
         this._efficiency = param1;
         this._userOnHookUI.onHookList1.textValue.text = param1.toString();
         this._userOnHookUI.onHookList4.textValue.text = param2.toString();
      }
      
      private function getMoveTimer(param1:int) : Timer
      {
         switch(param1)
         {
            case 0:
               return this._mask8HourTimer;
            case 1:
               return this._mask12HourTimer;
            case 2:
               return this._mask24HourTimer;
            default:
               return this._mask8HourTimer;
         }
      }
      
      private function countTimeHandler(param1:Event) : void
      {
         this._userOnHookUI.onHookList2.textValue.text = this._countTimer.nextTimeFormat;
         ++this._userupSeconds;
         this._expValue.text = (this._totalExpOpen + int(this._userupSeconds / 60) * this._efficiency).toString();
      }
      
      private function countCompleteHandler(param1:Event) : void
      {
         this.getMoveTimer(this._openMode).reset();
         this._userOnHookUI.speedHalfBtn.removeEventListener(MouseEvent.CLICK,this.speedupHandler);
         this._expCircleMc.y = -85;
      }
      
      private function maskMoveHandler(param1:TimerEvent) : void
      {
         --this._expCircleMc.y;
         if(this._expCircleMc.y <= -85)
         {
            (param1.target as Timer).reset();
         }
      }
      
      private function speedupHandler(param1:MouseEvent) : void
      {
         this.dispatchEvent(new UserOnHookEvent(UserOnHookEvent.SPEEDUP_HALF_HOUR));
      }
      
      private function speedFastHandler(param1:MouseEvent) : void
      {
         this.dispatchEvent(new UserOnHookEvent(UserOnHookEvent.SPEEDUP_FAST));
      }
      
      public function speedupTips(param1:String, param2:int) : void
      {
         var _loc3_:String = null;
         if(param1 != "")
         {
            _loc3_ = PracticeDataManager.getSpeedFailText(param1);
            if(param2 == 1)
            {
               this._userOnHookUI.speedHalfBtn.setToolTip(_loc3_,UISprite.CENTER_BOTTOM);
            }
            else
            {
               this._userOnHookUI.speedFastBtn.setToolTip(_loc3_,UISprite.CENTER_BOTTOM);
            }
         }
      }
      
      private function upgradeHandler(param1:UserOnHookEvent) : void
      {
         this.dispatchEvent(new UserOnHookEvent(UserOnHookEvent.UPGRADE_PRACTICE));
      }
      
      private function getExpHandler(param1:MouseEvent) : void
      {
         this.dispatchEvent(new UserOnHookEvent(UserOnHookEvent.GET_EXPS));
      }
      
      public function updateGetExps() : void
      {
         this._countTimer.stop();
         this.getMoveTimer(this._openMode).reset();
         this._expCircleMc.visible = false;
         this._expCircleMc.stop();
         this._grainMove.addEventListener(GrainMove.PLAY_COMPLETE,this.grainMoveComplete);
         pane.addChild(this._explodeSwf);
         this._explodeSwf.gotoAndPlay(1);
         var _loc1_:Point = this._explodeSwf.localToGlobal(new Point(-40,0));
         this._grainMove.setGrain(_loc1_,new Point(Core.stgW - 300,Core.stgH - 12),15,12,1.2,60,80);
      }
      
      private function grainMoveComplete(param1:Event) : void
      {
         this._grainMove.removeEventListener(GrainMove.PLAY_COMPLETE,this.grainMoveComplete);
         this.dispatchEvent(new UserOnHookEvent(UserOnHookEvent.GET_EXPS_COMPLETE));
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(UserOnHookMediator.NAME);
         this._mask8HourTimer.stop();
         this._mask12HourTimer.stop();
         this._mask24HourTimer.stop();
         this._countTimer.stop();
         super.dispose();
      }
   }
}

