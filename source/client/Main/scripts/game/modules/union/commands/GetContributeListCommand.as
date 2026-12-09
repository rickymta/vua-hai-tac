package game.modules.union.commands
{
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class GetContributeListCommand extends SimpleCommand
   {
      
      public function GetContributeListCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GUILD_CONTRIBUTE_MEMEBERSLIST,this.getContibuteList);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GUILD_CONTRIBUTE_MEMEBERSLIST,new SocketCallback(NetConst.RE_GUILD_CONTRIBUTE_MEMEBERSLIST));
      }
      
      private function getContibuteList(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GUILD_CONTRIBUTE_MEMEBERSLIST,this.getContibuteList);
         if(param1.data)
         {
            sendNotification(NoticeConst.SC_GUILD_GET_CONTRIBUTEMEMBERLIST,param1.data);
         }
      }
   }
}

