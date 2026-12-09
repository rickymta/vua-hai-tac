package talks.command
{
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class StartTalksCommand extends SimpleCommand
   {
      
      private var winId:int = 0;
      
      public function StartTalksCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         this.winId = int(param1.getBody());
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TALKS_START,new SocketCallback(NetConst.RE_TALKS_START,[this.winId]),this.winId);
      }
   }
}

