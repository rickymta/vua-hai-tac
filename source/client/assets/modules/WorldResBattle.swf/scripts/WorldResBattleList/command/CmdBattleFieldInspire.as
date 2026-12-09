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
   
   public class CmdBattleFieldInspire extends SimpleCommand
   {
      
      private var isGoldInspire:Boolean = false;
      
      public function CmdBattleFieldInspire()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         this.isGoldInspire = Boolean(param1.getBody());
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BATTLEFIELD_INSPIRE,this.callback);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BATTLEFIELD_INSPIRE,new SocketCallback(NetConst.RE_BATTLEFIELD_INSPIRE),this.isGoldInspire);
      }
      
      private function callback(param1:SocketDataEvent) : void
      {
         var _loc2_:WRBLProxy = facade.retrieveProxy(WRBLProxy.NAME) as WRBLProxy;
         if(this.isGoldInspire)
         {
            _loc2_.updateGold();
         }
         else
         {
            _loc2_.updateExperience();
         }
         facade.sendNotification(NoticeConst.SC_BATTLEFIELD_INSPIRE,param1.data);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BATTLEFIELD_INSPIRE,this.callback);
      }
   }
}

