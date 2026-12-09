package ServiceChallengeGuildWorship.command
{
   import ServiceChallengeGuildWorship.proxy.ServiceChallengeGuildWorshipProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class GuildWorshipCommentCommands extends SimpleCommand
   {
      
      public function GuildWorshipCommentCommands()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         var _loc3_:ServiceChallengeGuildWorshipProxy = facade.retrieveProxy(ServiceChallengeGuildWorshipProxy.NAME) as ServiceChallengeGuildWorshipProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_CHALLENGEWORSHIPCHANGELEAVE:
               _loc3_.changeLeave(_loc2_);
               return;
            default:
               throw new Error("don\'t found [" + param1.getName() + "] function");
         }
      }
   }
}

