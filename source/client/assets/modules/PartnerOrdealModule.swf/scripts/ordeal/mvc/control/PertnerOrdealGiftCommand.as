package ordeal.mvc.control
{
   import game.mvc.NoticeConst;
   import ordeal.mvc.proxy.PertnerOrdealGiftProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class PertnerOrdealGiftCommand extends SimpleCommand
   {
      
      public static const NAME:String = "ordeal.mvc.control.PertnerOrdealGiftCommand";
      
      public function PertnerOrdealGiftCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:PertnerOrdealGiftProxy = facade.retrieveProxy(PertnerOrdealGiftProxy.NAME) as PertnerOrdealGiftProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_PERTNERORDEAL_GIFT_INIT:
               _loc2_.initGift(_loc3_);
               break;
            case NoticeConst.CS_PERTNERORDEAL_GET_BOSS_GIFT:
               _loc2_.getBossGift(_loc3_);
         }
      }
   }
}

