package game.modules.pirateArena.view
{
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.manager.XmlManager;
   import game.modules.pirateArena.PirateArenaManager;
   import game.modules.pirateArena.mediator.PirateArenaWinMediator;
   import game.modules.pirateArena.proxy.PirateArenaProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModulePart;
   import game.mvc.module.ModulePart;
   import mmo.Core;
   import mmo.ui.control.button.CheckBox;
   import mmo.ui.event.ButtonEvent;
   import util.Globalization;
   
   public class PirateArenaWin extends ModulePart implements IModulePart
   {
      
      public var topUI:EscPanel;
      
      public var timeUI:FightingCountDown;
      
      public var stateUI:ResurrectionCountdown;
      
      public var inspireUI:InspireUI;
      
      public var rank:FightingRank;
      
      public var autoChekBox:CheckBox;
      
      private var _autoTimer:Timer;
      
      public function PirateArenaWin()
      {
         super();
         this.initUI();
         this.isLive = false;
         AppFacade.instance.registerMediator(new PirateArenaWinMediator(this));
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         this.timeUI.updateTimer();
      }
      
      private function initUI() : void
      {
         this.topUI = new EscPanel();
         this.topUI.x = Core.stgW - this.topUI.width;
         this.topUI.y = 10;
         this.addChild(this.topUI);
         this.timeUI = new FightingCountDown();
         this.timeUI.x = Core.stgW - this.timeUI.width >> 1;
         this.timeUI.y = 55;
         this.addChild(this.timeUI);
         this.stateUI = new ResurrectionCountdown();
         this.stateUI.y = 280;
         this.addChild(this.stateUI);
         this.inspireUI = new InspireUI();
         this.inspireUI.y = 20;
         this.addChild(this.inspireUI);
         this.rank = new FightingRank();
         this.rank.x = Core.stgW - 260;
         this.rank.y = 100;
         this.addChild(this.rank);
         this.autoChekBox = new CheckBox(Globalization.getString("pirateArena.17"));
         this.autoChekBox.x = 20;
         this.autoChekBox.y = 258;
         this.addChild(this.autoChekBox);
         this.autoChekBox.isCheck = false;
         this.autoChekBox.addEventListener(ButtonEvent.Button_Update,this.autoAttackHandler);
         var _loc1_:XML = XmlManager.getXml("arena").children()[0];
         var _loc2_:int = int(_loc1_.@refreshTime);
         this._autoTimer = new Timer(_loc2_ * 1000);
         this._autoTimer.addEventListener(TimerEvent.TIMER,this.onTimerHandler);
      }
      
      private function autoAttackHandler(param1:Event) : void
      {
         PirateArenaManager.isAutoAttack = this.autoChekBox.isCheck;
         this.rank.updateAttackLink();
         if(PirateArenaManager.isAutoAttack && PirateArenaManager.instance.returnIsOk())
         {
            AppFacade.instance.sendNotification(NoticeConst.SC_PIRATE_ARENA_AUTO_ATTACK);
         }
         else
         {
            this._autoTimer.stop();
         }
      }
      
      private function onTimerHandler(param1:Event) : void
      {
         this._autoTimer.stop();
         if(PirateArenaManager.isAutoAttack && PirateArenaManager.instance.returnIsOk())
         {
            AppFacade.instance.sendNotification(NoticeConst.SC_PIRATE_ARENA_AUTO_ATTACK);
         }
      }
      
      public function updatePos() : void
      {
         this.topUI.x = Core.stgW - this.topUI.width;
         this.topUI.y = 10;
         this.timeUI.x = Core.stgW - this.timeUI.width >> 1;
         this.timeUI.y = 55;
         this.stateUI.y = 280;
         this.inspireUI.y = 20;
         this.rank.x = Core.stgW - 260;
         this.rank.y = 100;
         this.autoChekBox.y = 258;
      }
      
      public function updateAutoTimer(param1:Boolean) : void
      {
         if(param1)
         {
            this._autoTimer.start();
         }
         else
         {
            this._autoTimer.stop();
         }
      }
      
      override public function close() : void
      {
         PirateArenaManager.isAutoAttack = false;
         this._autoTimer.stop();
         this.timeUI.close();
         this.stateUI.close();
         this.inspireUI.close();
         this.rank.close();
         super.close();
         AppFacade.instance.removeMediator(PirateArenaWinMediator.NAME);
         AppFacade.instance.removeProxy(PirateArenaProxy.NAME);
      }
   }
}

