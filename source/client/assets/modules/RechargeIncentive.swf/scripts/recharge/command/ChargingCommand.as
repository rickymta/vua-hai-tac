package recharge.command
{
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import recharge.proxy.ChargingProxy;
   
   public class ChargingCommand extends SimpleCommand
   {
      
      public function ChargingCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:ChargingProxy = facade.retrieveProxy(ChargingProxy.NAME) as ChargingProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CHARITY_GETCHARITYINFO:
               _loc2_.getCharityInfo();
               break;
            case NoticeConst.CHARITY_FETCH:
               _loc2_.fetch(int(_loc3_[0]),_loc3_[1]);
         }
      }
   }
}

