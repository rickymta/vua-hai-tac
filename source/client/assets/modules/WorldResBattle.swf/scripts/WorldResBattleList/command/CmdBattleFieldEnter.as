package WorldResBattleList.command
{
   import WorldResBattleList.proxy.WRBLProxy;
   import game.core.scene.GameScene;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class CmdBattleFieldEnter extends SimpleCommand
   {
      
      public function CmdBattleFieldEnter()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BATTLEFIELD_ENTER,this.callback);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BATTLEFIELD_ENTER,new SocketCallback(NetConst.RE_BATTLEFIELD_ENTER),param1.getBody());
      }
      
      private function callback(param1:SocketDataEvent) : void
      {
         var _loc3_:String = null;
         var _loc2_:WRBLProxy = facade.retrieveProxy(WRBLProxy.NAME) as WRBLProxy;
         if(!(param1.data is String))
         {
            _loc2_.setEnterInfo(param1.data);
            GameScene.enterScene(GameScene.BATTLEFILED);
            _loc3_ = "ok";
         }
         if(param1.data == "not_found")
         {
            _loc3_ = param1.data.toString();
            _loc2_.stopReceive();
         }
         if(param1.data == "full")
         {
            _loc3_ = param1.data.toString();
            _loc2_.stopReceive();
         }
         facade.sendNotification(NoticeConst.SC_BATTLEFIELD_ENTER,_loc3_);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BATTLEFIELD_ENTER,this.callback);
      }
   }
}

