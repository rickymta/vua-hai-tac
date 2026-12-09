package user.commands.achievement
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import user.proxy.achievement.AchievementProxy;
   
   public class CmdDelShowAchievements extends SimpleCommand
   {
      
      public function CmdDelShowAchievements()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:AchievementProxy = facade.retrieveProxy(AchievementProxy.NAME) as AchievementProxy;
         _loc2_.RegCbAndSendMsgCmdDelShowAchievements(param1.getBody());
      }
   }
}

