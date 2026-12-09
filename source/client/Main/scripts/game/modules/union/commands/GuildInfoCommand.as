package game.modules.union.commands
{
   import game.modules.union.proxys.GuildInfoProxy;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class GuildInfoCommand extends SimpleCommand
   {
      
      public function GuildInfoCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GUILD_GETGUILDINFO,this.getGuildInfoHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GUILD_GETGUILDINFO,new SocketCallback(NetConst.RE_GUILD_GETGUILDINFO));
      }
      
      private function getGuildInfoHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GUILD_GETGUILDINFO,this.getGuildInfoHandler);
         if(param1.data)
         {
            facade.retrieveProxy(GuildInfoProxy.NAME).setData(param1.data);
         }
      }
   }
}

