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
   
   public class CmdGetWorldResBattleInfo extends SimpleCommand
   {
      
      public function CmdGetWorldResBattleInfo()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GET_WORLDRES_BATTLE_INFO,this.callback);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_WORLDRES_BATTLE_INFO,new SocketCallback(NetConst.RE_GET_WORLDRES_BATTLE_INFO));
      }
      
      private function callback(param1:SocketDataEvent) : void
      {
         var _loc2_:WRBLProxy = facade.retrieveProxy(WRBLProxy.NAME) as WRBLProxy;
         _loc2_.setContent(param1.data);
         facade.sendNotification(NoticeConst.SC_GET_WORLDRES_BATTLE_INFO);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GET_WORLDRES_BATTLE_INFO,this.callback);
      }
   }
}

