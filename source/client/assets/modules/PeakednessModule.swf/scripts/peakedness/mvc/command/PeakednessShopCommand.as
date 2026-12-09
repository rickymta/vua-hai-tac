package peakedness.mvc.command
{
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import peakedness.mvc.proxy.PeakednessShopProxy;
   
   public class PeakednessShopCommand extends SimpleCommand
   {
      
      public function PeakednessShopCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:PeakednessShopProxy = facade.retrieveProxy(PeakednessShopProxy.NAME) as PeakednessShopProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_PEAKEDNESS_SHOP_BUYITEM:
               _loc2_.buyItem(_loc3_);
               break;
            case NoticeConst.CS_PEAKEDNESS_SHOP_GETINFO:
               _loc2_.getInfo();
         }
      }
   }
}

