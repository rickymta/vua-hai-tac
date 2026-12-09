package user.commands.achievement
{
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import user.proxy.achievement.AchievementProxy;
   
   public class CmdGetAchievementsPointsByType extends SimpleCommand
   {
      
      public function CmdGetAchievementsPointsByType()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GET_ACHIEVEMENTS_POINTS_BY_TYPE,this.callback);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_ACHIEVEMENTS_POINTS_BY_TYPE,new SocketCallback(NetConst.RE_GET_ACHIEVEMENTS_POINTS_BY_TYPE));
      }
      
      private function callback(param1:SocketDataEvent) : void
      {
         var _loc2_:AchievementProxy = facade.retrieveProxy(AchievementProxy.NAME) as AchievementProxy;
         _loc2_.parentScoreMap = param1.data;
         facade.sendNotification(NoticeConst.SC_GET_ACHIEVEMENTS_POINTS_BY_TYPE);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GET_ACHIEVEMENTS_POINTS_BY_TYPE,this.callback);
      }
   }
}

