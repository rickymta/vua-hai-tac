package wanted.mediator
{
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.utils.CountTimer;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   import util.time.TimeManager;
   import wanted.command.WantedActCommand;
   import wanted.proxy.WantedActProxy;
   import wanted.view.WantedActWindow;
   import wanted.view.WantedDetailComp;
   
   public class WantedActWindowMediator extends PirateMediator
   {
      
      public static const NAME:String = "wanted.mediator.WantedActWindowMediator";
      
      private var refTimer:Timer;
      
      private var nowTime:Number;
      
      private var endTime:Number;
      
      public function WantedActWindowMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.wantedWin().showHander = this.showHandler;
         this.wantedWin().explaneBtn.addEventListener(MouseEvent.CLICK,this.explainHandler);
         this.wantedWin().exchangeBtn.addEventListener(MouseEvent.CLICK,this.exchangeHandler);
         this.wantedWin().refreshBtn.addEventListener(MouseEvent.CLICK,this.refreshHandler);
      }
      
      private function showHandler(param1:Object = null) : void
      {
         sendNotification(NoticeConst.CS_GET_WANTED_INFO);
      }
      
      private function refreshHandler(param1:MouseEvent) : void
      {
         this.nowTime = TimeManager.getInstance().getTime();
         if(this.endTime > this.nowTime)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("wantedModule.13"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         this.clearTime();
         this.refTimer = new Timer(1000);
         this.refTimer.addEventListener(TimerEvent.TIMER,this.timerHandler);
         this.endTime = this.nowTime + this.wantedWin().coolTime * 1000;
         this.refTimer.start();
         this.updataTimeLb();
         sendNotification(NoticeConst.CS_GET_WANTED_INFO);
      }
      
      private function clearTime() : void
      {
         if(this.refTimer)
         {
            this.refTimer.reset();
            this.refTimer.removeEventListener(TimerEvent.TIMER,this.timerHandler);
            this.refTimer = null;
         }
      }
      
      private function updataTimeLb() : void
      {
         var _loc1_:Number = Number(TimeManager.getInstance().getTime());
         if(_loc1_ > this.endTime)
         {
            this.clearTime();
         }
         var _loc2_:int = (this.endTime - _loc1_) / 1000;
         this.wantedWin().timeLb.text = CountTimer.formatTime(_loc2_,CountTimer.showType_minutes_seconds);
      }
      
      private function timerHandler(param1:TimerEvent) : void
      {
         this.updataTimeLb();
      }
      
      private function explainHandler(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.CS_WANTED_DETAIL_EXPLAIN);
      }
      
      private function exchangeHandler(param1:MouseEvent) : void
      {
         if(int(this.wantedWin().exchangeValueLb.text) < this.wantedWin().exchangeNum)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("wantedModule.14"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         sendNotification(NoticeConst.CS_EXCHANGE_WANTED);
      }
      
      public function wantedWin() : WantedActWindow
      {
         return this.viewComponent as WantedActWindow;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         var _loc3_:WantedDetailComp = null;
         _loc2_ = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_WANTED_ACHIVMENT:
               break;
            case NoticeConst.SC_GET_WANTED_INFO:
               this.updateInfo(_loc2_);
               this.wantedWin().userReward.setData(MainData.getInstance().userData);
               break;
            case NoticeConst.SC_WANTED_DETAIL_EXPLAIN:
               _loc3_ = new WantedDetailComp(_loc2_);
               PopUpCenter.addPopUp(WantedDetailComp.NAME,_loc3_,true,true);
               break;
            case NoticeConst.SC_EXCHANGE_WANTED:
               this.wantedWin().exchangeValueLb.text = _loc2_.vailintrgrals;
         }
      }
      
      private function updateInfo(param1:Object) : void
      {
         if(param1.ranks[0] != null)
         {
            this.wantedWin().firstLb.updateLb(1,param1.ranks[0]);
         }
         else
         {
            this.wantedWin().firstLb.updateLb(1,null);
         }
         if(param1.ranks[1] != null)
         {
            this.wantedWin().secondLb.updateLb(2,param1.ranks[1]);
         }
         else
         {
            this.wantedWin().secondLb.updateLb(2,null);
         }
         if(param1.ranks[2] != null)
         {
            this.wantedWin().thirdLb.updateLb(3,param1.ranks[2]);
         }
         else
         {
            this.wantedWin().thirdLb.updateLb(3,null);
         }
         this.wantedWin().myRankValueLb.text = param1.myrank.lastintegral;
         this.wantedWin().curRankValue.text = param1.myrank.count;
         this.wantedWin().exchangeValueLb.text = param1.available;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_WANTED_ACHIVMENT,NoticeConst.SC_GET_WANTED_INFO,NoticeConst.SC_WANTED_DETAIL_EXPLAIN,NoticeConst.SC_EXCHANGE_WANTED];
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_WANTED_ACHIVMENT,WantedActCommand);
         facade.registerCommand(NoticeConst.CS_GET_WANTED_INFO,WantedActCommand);
         facade.registerCommand(NoticeConst.CS_WANTED_DETAIL_EXPLAIN,WantedActCommand);
         facade.registerCommand(NoticeConst.CS_EXCHANGE_WANTED,WantedActCommand);
         facade.registerProxy(new WantedActProxy());
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy(WantedActProxy.NAME);
         facade.removeCommand(NoticeConst.CS_STRENGTHEN_WORLDBOAT);
         facade.removeCommand(NoticeConst.CS_GET_WANTED_INFO);
         facade.removeCommand(NoticeConst.CS_WANTED_DETAIL_EXPLAIN);
         facade.removeCommand(NoticeConst.CS_EXCHANGE_WANTED);
         this.wantedWin().explaneBtn.removeEventListener(MouseEvent.CLICK,this.explainHandler);
         this.clearTime();
      }
   }
}

