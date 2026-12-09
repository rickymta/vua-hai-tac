package ServiceChallengeGuildWorship.command
{
   import ServiceChallengeGuildWorship.proxy.CrossServiceChallengeGuildWorshipProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class CrossGuildWorshipCommentCommands extends SimpleCommand
   {
      
      public function CrossGuildWorshipCommentCommands()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         var _loc3_:CrossServiceChallengeGuildWorshipProxy = facade.retrieveProxy(CrossServiceChallengeGuildWorshipProxy.NAME) as CrossServiceChallengeGuildWorshipProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_CROSSTEAM_WORSHIPCHANGELEAVE:
               _loc3_.changeLeave(_loc2_);
               return;
            default:
               throw new Error("don\'t found [" + param1.getName() + "] function");
         }
      }
   }
}

