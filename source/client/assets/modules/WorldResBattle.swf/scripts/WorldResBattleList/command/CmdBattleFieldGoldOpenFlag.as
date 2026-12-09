package WorldResBattleList.command
{
   import WorldResBattleList.proxy.WRBLProxy;
   import game.data.MainData;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import util.Globalization;
   
   public class CmdBattleFieldGoldOpenFlag extends SimpleCommand
   {
      
      public function CmdBattleFieldGoldOpenFlag()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         if(MainData.getInstance().userData.gold_num >= 50)
         {
            BabelTimeSocket.getInstance().regCallback(NetConst.RE_BATTLEFIELD_OPENFLAG,this.callback);
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BATTLEFIELD_OPENFLAG,new SocketCallback(NetConst.RE_BATTLEFIELD_OPENFLAG));
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("worldResBattle.53"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
      
      private function callback(param1:SocketDataEvent) : void
      {
         var _loc2_:WRBLProxy = facade.retrieveProxy(WRBLProxy.NAME) as WRBLProxy;
         if(param1.error == "ok")
         {
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - 50;
            BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BATTLEFIELD_OPENFLAG,this.callback);
         }
         else if(param1.error == "lack_cost")
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("worldResBattle.53"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
   }
}

