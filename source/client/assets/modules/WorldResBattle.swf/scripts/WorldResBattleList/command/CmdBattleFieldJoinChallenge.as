package WorldResBattleList.command
{
   import WorldResBattleList.proxy.WRBLProxy;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class CmdBattleFieldJoinChallenge extends SimpleCommand
   {
      
      public function CmdBattleFieldJoinChallenge()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BATTLEFIELD_JOIN_CHALLENGE,this.callback);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BATTLEFIELD_JOIN_CHALLENGE,new SocketCallback(NetConst.RE_BATTLEFIELD_JOIN_CHALLENGE),param1.getBody());
      }
      
      private function callback(param1:SocketDataEvent) : void
      {
         var _loc2_:WRBLProxy = facade.retrieveProxy(WRBLProxy.NAME) as WRBLProxy;
         facade.sendNotification(NoticeConst.SC_BATTLEFIELD_JOIN_CHALLENGE,param1.data);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BATTLEFIELD_JOIN_CHALLENGE,this.callback);
      }
   }
}

