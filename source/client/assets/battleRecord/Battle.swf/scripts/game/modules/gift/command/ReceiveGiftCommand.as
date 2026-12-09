package game.modules.gift.command
{
   import game.modules.gift.proxy.ReceiveGiftProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ReceiveGiftCommand extends SimpleCommand
   {
      
      public function ReceiveGiftCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:ReceiveGiftProxy = facade.retrieveProxy(ReceiveGiftProxy.NAME) as ReceiveGiftProxy;
         var _loc3_:Array = param1.getBody() as Array;
         _loc2_.getGift(_loc3_[0],_loc3_[1]);
      }
   }
}

