package talks.command
{
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import talks.proxy.TalksModuleProxy;
   
   public class RefreshAllCommand extends SimpleCommand
   {
      
      public function RefreshAllCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:int = int(param1.getBody());
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TALKS_REFRESH_ALL,this.callback);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TALKS_REFRESH_ALL,new SocketCallback(NetConst.RE_TALKS_REFRESH_ALL),_loc2_);
      }
      
      private function callback(param1:SocketDataEvent) : void
      {
         var _loc2_:TalksModuleProxy = facade.retrieveProxy(TalksModuleProxy.NAME) as TalksModuleProxy;
         _loc2_.setAllTalkEventId(Array(param1.data));
         _loc2_.updateUserGold(_loc2_.count);
         facade.sendNotification(NoticeConst.SC_TALKS_REFRESH_ALL);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TALKS_REFRESH_ALL,this.callback);
      }
   }
}

