package WorldResBattleList.command
{
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class CmdBattleFieldLeave extends SimpleCommand
   {
      
      public function CmdBattleFieldLeave()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BATTLEFIELD_LEAVE,this.callback);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BATTLEFIELD_LEAVE,new SocketCallback(NetConst.RE_BATTLEFIELD_LEAVE),param1.getBody());
      }
      
      private function callback(param1:SocketDataEvent) : void
      {
         facade.sendNotification(NoticeConst.SC_BATTLEFIELD_LEAVE);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BATTLEFIELD_LEAVE,this.callback);
      }
   }
}

