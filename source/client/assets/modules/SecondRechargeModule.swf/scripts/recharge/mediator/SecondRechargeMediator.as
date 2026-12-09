package recharge.mediator
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.bag.BagData;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.interfaces.INotification;
   import recharge.command.SecondRechargeCommand;
   import recharge.proxy.SecondRechargeProxy;
   import recharge.view.SecondRechargeWindow;
   import util.Globalization;
   
   public class SecondRechargeMediator extends PirateMediator
   {
      
      public static const NAME:String = "recharge.mediator.SecondRechargeMediator";
      
      public function SecondRechargeMediator(param1:Object = null)
      {
         super(NAME,param1);
         SecondRechargeWindow(param1).showHander = this.showHandler;
         SecondRechargeWindow(param1).closeHander = this.closeHandler;
         SecondRechargeWindow(param1).receivebtn.addEventListener(MouseEvent.CLICK,this.receiveHandler);
      }
      
      private function closeHandler() : void
      {
      }
      
      private function grainMoveComplete(param1:Event) : void
      {
      }
      
      private function receiveHandler(param1:MouseEvent) : void
      {
         var _loc7_:Object = null;
         var _loc2_:BagData = MainData.getInstance().bagData.userBag;
         var _loc3_:Array = SecondRechargeWindow(viewComponent).prizes;
         var _loc4_:Array = SecondRechargeWindow(viewComponent).prizesNum;
         var _loc5_:Array = [];
         var _loc6_:int = 0;
         while(_loc6_ < _loc3_.length)
         {
            _loc7_ = new Object();
            _loc7_.itemTempId = _loc3_[_loc6_];
            _loc7_.num = _loc4_[_loc6_];
            _loc5_.push(_loc7_);
            _loc6_++;
         }
         if(_loc2_.checkBagIsFull(_loc5_))
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("valueBook.2"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         SecondRechargeWindow(viewComponent).receivebtn.enabled = false;
         sendNotification(NoticeConst.CS_GET_RECHARGE_AWARD);
      }
      
      private function showHandler(param1:Object = null) : void
      {
         sendNotification(NoticeConst.CS_IS_SECRECHARGE_PAY);
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_GET_RECHARGE_AWARD,SecondRechargeCommand);
         facade.registerCommand(NoticeConst.CS_IS_SECRECHARGE_PAY,SecondRechargeCommand);
         facade.registerProxy(new SecondRechargeProxy());
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy(SecondRechargeProxy.NAME);
         facade.removeCommand(NoticeConst.CS_GET_RECHARGE_AWARD);
         facade.removeCommand(NoticeConst.CS_IS_SECRECHARGE_PAY);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_IS_SECRECHARGE_PAY];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         var _loc3_:Boolean = false;
         switch(param1.getName())
         {
            case NoticeConst.SC_IS_SECRECHARGE_PAY:
               _loc2_ = param1.getBody();
               _loc3_ = Boolean(int(_loc2_.is_seceondpay) == 1);
               SecondRechargeWindow(viewComponent).payNum = int(_loc2_.goldsum);
               SecondRechargeWindow(viewComponent).addPayNum();
               SecondRechargeWindow(viewComponent).receivebtn.enabled = _loc3_;
         }
      }
   }
}

