package copy.commands
{
   import game.modules.formation.commands.CommandsType;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class CopyReplayListCommand extends SimpleCommand
   {
      
      public function CopyReplayListCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_COPY_GETREPLAYLIST,this.getReplayHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_COPY_GETREPLAYLIST,new SocketCallback(NetConst.RE_COPY_GETREPLAYLIST),param1.getBody());
      }
      
      private function getReplayHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_COPY_GETREPLAYLIST,this.getReplayHandler);
         if(param1.data.replayList)
         {
            sendNotification(NoticeConst.SC_COPY_REPLAYLIST,[param1.data.replayList,param1.data.rankList],CommandsType.COPY_FORMATION);
         }
      }
   }
}

