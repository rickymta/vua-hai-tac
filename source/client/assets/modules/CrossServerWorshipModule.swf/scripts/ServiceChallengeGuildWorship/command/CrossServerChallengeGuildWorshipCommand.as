package ServiceChallengeGuildWorship.command
{
   import ServiceChallengeGuildWorship.proxy.CrossServiceChallengeGuildWorshipProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class CrossServerChallengeGuildWorshipCommand extends SimpleCommand
   {
      
      public function CrossServerChallengeGuildWorshipCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:CrossServiceChallengeGuildWorshipProxy = facade.retrieveProxy(CrossServiceChallengeGuildWorshipProxy.NAME) as CrossServiceChallengeGuildWorshipProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_CROSSTEAM_WORSHIPGETINFO:
               _loc2_.getWordshipInfo();
         }
      }
   }
}

