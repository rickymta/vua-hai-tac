package copy.view
{
   import flash.display.Sprite;
   import flash.display.Stage;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.Timer;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModulePart;
   import mmo.Core;
   import mmo.ui.control.UISprite;
   
   public class AbstractCopyMapModule extends UISprite implements IModulePart
   {
      
      protected var _map:AbstractCopyMap;
      
      private var _copyNamePanel:CopyNameAndProgressModel;
      
      public var onShow:Function;
      
      public var onClose:Function;
      
      private var _bornEffectTimer:Timer;
      
      protected var _passWin:AbstractCopyPassModel;
      
      private var _stage:Stage;
      
      private var _passWinBg:Sprite;
      
      private var addCount:Number;
      
      private var appareCopyNameTimerId:uint;
      
      public function AbstractCopyMapModule()
      {
         super();
         this.initTimer();
         this.initNavigator();
         this.initNamePanel();
         addEventListener(Event.ADDED_TO_STAGE,this.onAddedToStage);
      }
      
      public function get copyNamePanel() : CopyNameAndProgressModel
      {
         return this._copyNamePanel;
      }
      
      public function get map() : AbstractCopyMap
      {
         return this._map;
      }
      
      private function initTimer() : void
      {
         this._bornEffectTimer = new Timer(2000);
         this._bornEffectTimer.addEventListener(TimerEvent.TIMER,this.onTimer);
      }
      
      private function initNamePanel() : void
      {
         this._copyNamePanel = new CopyNameAndProgressModel();
         addChild(this._copyNamePanel);
      }
      
      private function onAddedToStage(param1:Event) : void
      {
         this.setNavigatorCoordinate();
         this._stage = stage;
         this._stage.addEventListener(Event.RESIZE,this.onResize);
      }
      
      private function onResize(param1:Event) : void
      {
         if(stage)
         {
            this.setNavigatorCoordinate();
            this.setCopyNameAndProgressModel();
         }
      }
      
      private function setCopyNameAndProgressModel() : void
      {
         this._copyNamePanel.x = Core.stgW - this._copyNamePanel.width >> 1;
         this._copyNamePanel.y = Core.stgH - this._copyNamePanel.height >> 1;
      }
      
      protected function setNavigatorCoordinate() : void
      {
         this.navigator.uibg.x = stage.stageWidth - (1260 - 1045);
         this.navigator.uibg.y = 48;
         this.navigator.copyPrize_btn.x = stage.stageWidth - (1260 - 1058);
         this.navigator.copyPrize_btn.y = 20;
         this.navigator.backTown_btn.x = stage.stageWidth - (1260 - 1202);
         this.navigator.backTown_btn.y = 20;
         this.navigator.mail_btn.x = stage.stageWidth - (1260 - 1131);
         this.navigator.mail_btn.y = 20;
         this.navigator.y = 0;
      }
      
      protected function initNavigator() : void
      {
      }
      
      public function get navigator() : Object
      {
         return null;
      }
      
      public function close() : void
      {
         this.onClose && this.onClose();
         this._map.close();
         this.stopEnterEffects();
         this._stage.removeEventListener(Event.RESIZE,this.onResize);
         this._stage = null;
         this.clearAppareCopyName();
         this._bornEffectTimer.reset();
         if(this._passWin)
         {
            this._passWin.parent && this._passWin.parent.removeChild(this._passWin);
            this._passWin = null;
         }
         if(this._passWinBg)
         {
            this._passWinBg.parent && this._passWinBg.parent.removeChild(this._passWinBg);
            this._passWinBg = null;
         }
         AppFacade.instance.sendNotification(NoticeConst.STOP_BGM);
      }
      
      override public function dispose() : void
      {
         this.close();
         super.dispose();
         this._map.dispose();
      }
      
      public function show(param1:Object) : void
      {
         var _loc2_:int = int(param1.copyID);
         this.map.copyMapData = param1.cxml;
         addChildAt(this._map,0);
         this.onShow && this.onShow();
      }
      
      public function setCopyModelStateByDefeatInfo(param1:Array) : void
      {
         this.map.setCopyModelStateByDefeatInfo(param1);
      }
      
      public function setCopyEntranceStateByCopyOpenInfo(param1:Array) : void
      {
         this.map.setCopyEntranceStateByCopyOpenInfo(param1);
      }
      
      public function playBuriedCopyEffect(param1:Boolean) : void
      {
         this.map.playBuriedCopyEffect(param1);
      }
      
      public function playEnterEffects(param1:String, param2:Number) : void
      {
         stage && (stage.mouseChildren = false);
         this._copyNamePanel.setNameAndProgress(param1,param2);
         this._copyNamePanel.x = Core.stgW - this._copyNamePanel.width >> 1;
         this._copyNamePanel.y = Core.stgH - this._copyNamePanel.height >> 1;
         this._copyNamePanel.alpha = 0;
         this.addCount = 0.02;
         this.clearAppareCopyName();
         this.addEventListener(Event.ENTER_FRAME,this.appareCopyName);
         this._bornEffectTimer.delay = 1500;
         this._bornEffectTimer.start();
      }
      
      private function appareCopyName(param1:Event) : void
      {
         this._copyNamePanel.alpha += this.addCount;
         if(this._copyNamePanel.alpha >= 1)
         {
            this._copyNamePanel.alpha = 0.99;
            this.addCount *= -1;
         }
         if(this._copyNamePanel.alpha <= 0)
         {
            this._copyNamePanel.alpha = 0;
            this.clearAppareCopyName();
         }
      }
      
      private function clearAppareCopyName() : void
      {
         this.removeEventListener(Event.ENTER_FRAME,this.appareCopyName);
      }
      
      private function stopEnterEffects() : void
      {
         this.clearAppareCopyName();
         this._bornEffectTimer.reset();
      }
      
      private function onTimer(param1:TimerEvent) : void
      {
         this._bornEffectTimer.reset();
         this.playBornEffect();
      }
      
      private function playBornEffect() : void
      {
         this._map.playBornEffect();
      }
      
      public function showPassPanel(param1:Object) : void
      {
         this._passWin = this._passWin || this.getCopyPassModel();
         this._passWin.x = Core.stgW - this._passWin.getWidth() >> 1;
         this._passWin.y = Core.stgH - this._passWin.getHeight() >> 1;
         this._passWin.setData(param1);
         this._passWin.addEventListener("onConfiremed",this.onConfiremed);
         this._passWin.addEventListener("onBackTown",this.onOnBackTown);
         this._map.mouseEnabled = this._map.mouseChildren = false;
         this._passWinBg = this._passWinBg || new Sprite();
         this._passWinBg.graphics.clear();
         this._passWinBg.graphics.beginFill(16711680,0);
         this._passWinBg.graphics.drawRect(0,0,Core.stgW,Core.stgH);
         this._passWinBg.graphics.endFill();
         addChild(this._passWinBg);
         addChild(this._passWin);
      }
      
      protected function onOnBackTown(param1:Event) : void
      {
         this._map.mouseEnabled = this._map.mouseChildren = true;
         dispatchEvent(new Event("onBackTown"));
      }
      
      protected function onConfiremed(param1:Event) : void
      {
         this._map.mouseEnabled = this._map.mouseChildren = true;
         dispatchEvent(new Event("onConfiremed"));
      }
      
      protected function getCopyPassModel() : AbstractCopyPassModel
      {
         return null;
      }
      
      public function getCurrentAttArmyPosition() : Point
      {
         return this._map.currentAttackArmyPosition;
      }
   }
}

