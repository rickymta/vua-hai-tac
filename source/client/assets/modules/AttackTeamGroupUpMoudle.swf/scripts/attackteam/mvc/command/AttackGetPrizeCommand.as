package attackteam.mvc.command
{
   import attackteam.mvc.proxy.AttackGetPrizeProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class AttackGetPrizeCommand extends SimpleCommand
   {
      
      public function AttackGetPrizeCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         var _loc3_:AttackGetPrizeProxy = facade.retrieveProxy(AttackGetPrizeProxy.NAME) as AttackGetPrizeProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_ATTACKGETPRIZEINFO:
               _loc3_.getPrizeInfo();
               break;
            case NoticeConst.CS_ATTACKGETHERO:
               _loc3_.getHero(_loc2_);
               break;
            case NoticeConst.CS_ATTACKEXCHANGEPRIZE:
               _loc3_.exchangePrize(_loc2_);
         }
      }
   }
}

