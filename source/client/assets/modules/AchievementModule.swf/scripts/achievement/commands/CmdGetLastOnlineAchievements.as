package achievement.commands
{
   import achievement.proxy.AchievementPresentionProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class CmdGetLastOnlineAchievements extends SimpleCommand
   {
      
      public function CmdGetLastOnlineAchievements()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:AchievementPresentionProxy = facade.retrieveProxy(AchievementPresentionProxy.NAME) as AchievementPresentionProxy;
         _loc2_.RegCbAndSendMsgCmdGetLastOnlineAchievements();
      }
   }
}

