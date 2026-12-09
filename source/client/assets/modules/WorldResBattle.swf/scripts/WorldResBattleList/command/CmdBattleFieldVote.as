package WorldResBattleList.command
{
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class CmdBattleFieldVote extends SimpleCommand
   {
      
      public function CmdBattleFieldVote()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BATTLEFIELD_VOTE,this.callback);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BATTLEFIELD_VOTE,new SocketCallback(NetConst.RE_BATTLEFIELD_VOTE),_loc2_.guildId,_loc2_.isFlower);
      }
      
      private function callback(param1:SocketDataEvent) : void
      {
         if(param1.data != "voted")
         {
            this.sendNotification(NoticeConst.SC_BATTLEFIELD_VOTE);
         }
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BATTLEFIELD_VOTE,this.callback);
      }
   }
}

