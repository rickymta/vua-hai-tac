package user.commands
{
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import user.proxy.UserReceivePayProxy;
   
   public class ReceivePayCommand extends SimpleCommand
   {
      
      public function ReceivePayCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:UserReceivePayProxy = facade.retrieveProxy(UserReceivePayProxy.NAME) as UserReceivePayProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_GET_ACHIEVEMENTS_POINTS:
               _loc2_.getAchievementsPoints();
               break;
            case NoticeConst.CS_USER_RECEIVEPAY:
               _loc2_.receivePay(int(param1.getBody()));
               break;
            case NoticeConst.CS_SHOWVIP_DESIGNATION:
               _loc2_.showVip(int(param1.getBody()));
         }
      }
   }
}

