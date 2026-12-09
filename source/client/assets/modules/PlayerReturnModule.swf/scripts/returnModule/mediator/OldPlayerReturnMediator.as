package returnModule.mediator
{
   import flash.events.DataEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.modules.mainUI.command.ReceiveBattlePrizeCommand;
   import game.modules.mainUI.command.ReceiveBattlePrizeProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.xmlParsers.onLineReward.OnLineRewardManager;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.interfaces.INotification;
   import returnModule.view.OldPlayerReturnWin;
   import returnModule.view.PlayerReturnPrizeSlot;
   import util.Globalization;
   
   public class OldPlayerReturnMediator extends PirateMediator
   {
      
      public static const NAME:String = "returnModule.mediator.OldPlayerReturnMediator";
      
      public function OldPlayerReturnMediator(param1:Object = null)
      {
         super(NAME,param1);
         OldPlayerReturnWin(param1).showHander = this.showHandler;
         OldPlayerReturnWin(param1).addEventListener(PlayerReturnPrizeSlot.EVENT_RECIEVE,this.recieveHandler);
      }
      
      private function showHandler(param1:Object) : void
      {
         var _loc2_:ReceiveBattlePrizeProxy = ReceiveBattlePrizeProxy(facade.retrieveProxy(ReceiveBattlePrizeProxy.NAME));
         OldPlayerReturnWin(viewComponent).setData(_loc2_.getPlayerPrizeInfo().prizeInfo);
      }
      
      private function recieveHandler(param1:DataEvent) : void
      {
         var _loc2_:int = int(param1.data);
         var _loc3_:int = int(OnLineRewardManager.getRewardItemNum(_loc2_));
         if(MainData.getInstance().bagData.userBag.getLastGridsNum() < _loc3_)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("valueBook.2"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         OldPlayerReturnWin(viewComponent).removeEventListener(PlayerReturnPrizeSlot.EVENT_RECIEVE,this.recieveHandler);
         var _loc4_:Object = {
            "step":OldPlayerReturnWin(viewComponent).currentSignNum,
            "grade":OldPlayerReturnWin(viewComponent).prize_class,
            "prizeID":_loc2_
         };
         sendNotification(NoticeConst.CS_REWARD_GETRETURNPRIZE,_loc4_);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_REWARD_GETRETURNPRIZE];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:ReceiveBattlePrizeProxy = null;
         switch(param1.getName())
         {
            case NoticeConst.SC_REWARD_GETRETURNPRIZE:
               _loc2_ = ReceiveBattlePrizeProxy(facade.retrieveProxy(ReceiveBattlePrizeProxy.NAME));
               OldPlayerReturnWin(viewComponent).setData(_loc2_.getPlayerPrizeInfo().prizeInfo);
         }
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_REWARD_GETRETURNPRIZE,ReceiveBattlePrizeCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_REWARD_GETRETURNPRIZE);
      }
   }
}

