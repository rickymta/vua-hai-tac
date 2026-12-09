package ServiceChallengeGuildWorship.command
{
   import ServiceChallengeGuildWorship.proxy.ServiceChallengeGuildWorshipProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ServiceChallengeGuildWorshipCommand extends SimpleCommand
   {
      
      public function ServiceChallengeGuildWorshipCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:ServiceChallengeGuildWorshipProxy = facade.retrieveProxy(ServiceChallengeGuildWorshipProxy.NAME) as ServiceChallengeGuildWorshipProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_CHALLENGEWORSHIPGETINFO:
               _loc2_.getWordshipInfo();
         }
      }
   }
}

