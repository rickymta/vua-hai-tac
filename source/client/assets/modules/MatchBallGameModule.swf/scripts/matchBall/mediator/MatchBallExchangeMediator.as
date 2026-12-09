package matchBall.mediator
{
   import game.data.PirateMediator;
   import game.mvc.NoticeConst;
   import matchBall.command.MatchBallCommand;
   import matchBall.proxy.MatchBallProxy;
   import matchBall.view.ExchangeConfirmWin;
   import matchBall.view.MatchBallExchangeWin;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MatchBallExchangeMediator extends PirateMediator
   {
      
      public static const NAME:String = "matchBall.mediator.MatchBallExchangeMediator";
      
      public function MatchBallExchangeMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.exchangeWin().showHander = this.showHandler;
      }
      
      private function showHandler(param1:Object = null) : void
      {
         this.exchangeWin().exchangeScore = int(param1);
         this.exchangeWin().elementNumCont.content = String(param1);
      }
      
      public function exchangeWin() : MatchBallExchangeWin
      {
         return this.viewComponent as MatchBallExchangeWin;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.EXCHANGE_BALL_TELL:
               this.exchangeItemHandler(_loc2_);
               break;
            case NoticeConst.EXCHANGE_BALL_ITEMINFO:
               sendNotification(NoticeConst.CS_EXCHANGE_BALL,_loc2_);
               break;
            case NoticeConst.SC_EXCHANGE_BALL:
               this.exchangeWin().exchangeScore = int(_loc2_.resource);
               this.exchangeWin().elementNumCont.content = String(_loc2_.resource);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.EXCHANGE_BALL_TELL,NoticeConst.EXCHANGE_BALL_ITEMINFO,NoticeConst.SC_EXCHANGE_BALL];
      }
      
      private function exchangeItemHandler(param1:Object) : void
      {
         if(PopUpCenter.containsWin(ExchangeConfirmWin.NAME))
         {
            PopUpCenter.removePopUp(ExchangeConfirmWin.NAME);
         }
         var _loc2_:ExchangeConfirmWin = new ExchangeConfirmWin();
         _loc2_.updateData(param1,this.exchangeWin().exchangeScore);
         PopUpCenter.addPopUp(ExchangeConfirmWin.NAME,_loc2_,true,true);
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_EXCHANGE_BALL,MatchBallCommand);
         facade.registerProxy(new MatchBallProxy());
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy(MatchBallProxy.NAME);
         facade.removeCommand(NoticeConst.CS_EXCHANGE_BALL);
         super.onRemove();
      }
   }
}

