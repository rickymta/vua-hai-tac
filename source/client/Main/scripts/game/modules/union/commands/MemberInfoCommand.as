package game.modules.union.commands
{
   import game.modules.union.proxys.MemberInfoProxy;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class MemberInfoCommand extends SimpleCommand
   {
      
      public function MemberInfoCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GUILD_GETMEMEBERIFNO,this.getMemberInfoHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GUILD_GETMEMBERINFO,new SocketCallback(NetConst.RE_GUILD_GETMEMEBERIFNO));
      }
      
      private function getMemberInfoHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GUILD_GETMEMEBERIFNO,this.getMemberInfoHandler);
         if(param1.data)
         {
            MemberInfoProxy(facade.retrieveProxy(MemberInfoProxy.NAME)).setRoleType(param1.data);
            sendNotification(NoticeConst.SC_GUILD_GETMEMEBER);
            sendNotification(NoticeConst.UNION_POSITION,param1.data);
         }
      }
   }
}

