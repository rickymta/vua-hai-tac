package game.modules.serviceChallenge.command
{
   import game.modules.serviceChallenge.proxy.ServerChallengeProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ServerChallengeCommand extends SimpleCommand
   {
      
      public function ServerChallengeCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         if(!facade.retrieveProxy(ServerChallengeProxy.NAME))
         {
            facade.registerProxy(new ServerChallengeProxy());
         }
         var _loc2_:ServerChallengeProxy = facade.retrieveProxy(ServerChallengeProxy.NAME) as ServerChallengeProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_STRIDE_WORSHIP_PERDAY:
               _loc2_.getWorshipPerday(int(param1.getBody()));
               break;
            case NoticeConst.CS_GET_STRIDE_WORSHIP_PERDAY:
               _loc2_.getWorshipPrizeInfo(int(param1.getBody()));
         }
      }
   }
}

