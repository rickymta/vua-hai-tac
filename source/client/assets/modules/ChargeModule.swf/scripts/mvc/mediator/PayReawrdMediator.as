package mvc.mediator
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.data.PirateMediator;
   import game.modules.mainUI.mediator.SpecialButtonMediator;
   import game.mvc.NoticeConst;
   import mmo.ui.control.grainEffect.GrainMove;
   import mvc.command.IsPayCommand;
   import mvc.command.ReceivePayRewardCommand;
   import mvc.proxy.PayRewardProxy;
   import mvc.view.FirstChargeWin;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PayReawrdMediator extends PirateMediator
   {
      
      public static const NAME:String = "mvc.mediator.PayReawrdMediator";
      
      private var srcP:Point;
      
      private var _grainMove:GrainMove;
      
      private var firstPlay:Boolean = false;
      
      public function PayReawrdMediator(param1:Object = null)
      {
         super(NAME,param1);
         FirstChargeWin(param1).showHander = this.showHandler;
         FirstChargeWin(param1).closeHander = this.closeHandler;
         FirstChargeWin(param1).receivebtn.addEventListener(MouseEvent.CLICK,this.receiveHandler);
         FirstChargeWin(param1).addEventListener(MouseEvent.CLICK,this.clickHandler);
      }
      
      private function clickHandler(param1:MouseEvent) : void
      {
         switch(param1.target.name)
         {
            case "closeBtn":
            case "okBtn":
               this.srcP = new Point(param1.target.x,param1.target.y);
               this.srcP = param1.target.parent.localToGlobal(this.srcP);
         }
      }
      
      private function closeHandler() : void
      {
         var _loc1_:Point = SpecialButtonMediator(facade.retrieveMediator(SpecialButtonMediator.NAME)).getFirstChargePoint();
         if(this.firstPlay)
         {
            return;
         }
         this.firstPlay = true;
         this._grainMove = new GrainMove(1);
         this._grainMove.addEventListener(GrainMove.PLAY_COMPLETE,this.grainMoveComplete);
         if(this.srcP == null)
         {
            this.srcP = new Point(FirstChargeWin(viewComponent).receivebtn.x,FirstChargeWin(viewComponent).receivebtn.y);
            this.srcP = FirstChargeWin(viewComponent).localToGlobal(this.srcP);
         }
         _loc1_ && this._grainMove.setGrain(this.srcP,_loc1_,15,12,1.2,60,80);
      }
      
      private function grainMoveComplete(param1:Event) : void
      {
         this._grainMove.removeEventListener(GrainMove.PLAY_COMPLETE,this.grainMoveComplete);
         this._grainMove = null;
      }
      
      private function receiveHandler(param1:MouseEvent) : void
      {
         FirstChargeWin(viewComponent).receivebtn.enabled = false;
         sendNotification(NoticeConst.CS_RECEIVEPAYREWARD);
      }
      
      private function showHandler(param1:Object = null) : void
      {
         sendNotification(NoticeConst.CS_ISPAY);
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_RECEIVEPAYREWARD,ReceivePayRewardCommand);
         facade.registerCommand(NoticeConst.CS_ISPAY,IsPayCommand);
         facade.registerProxy(new PayRewardProxy());
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy(PayRewardProxy.NAME);
         facade.removeCommand(NoticeConst.CS_RECEIVEPAYREWARD);
         facade.removeCommand(NoticeConst.CS_ISPAY);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_ISPAY];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Boolean = false;
         switch(param1.getName())
         {
            case NoticeConst.SC_ISPAY:
               _loc2_ = Boolean(param1.getBody());
               FirstChargeWin(viewComponent).receivebtn.enabled = _loc2_;
         }
      }
   }
}

