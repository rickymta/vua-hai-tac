package user.commands.achievement
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import user.proxy.achievement.AchievementProxy;
   
   public class CmdAchieveGetEnemiesDefeatNum extends SimpleCommand
   {
      
      public function CmdAchieveGetEnemiesDefeatNum()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:AchievementProxy = facade.retrieveProxy(AchievementProxy.NAME) as AchievementProxy;
         _loc2_.RegCbAndSendMsgCmdAchieveGetEnemiesDefeatNum();
      }
   }
}

