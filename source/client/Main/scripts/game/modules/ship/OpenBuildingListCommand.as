package game.modules.ship
{
   import game.data.MainData;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import game.xmlParsers.user.VIPManager;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import util.Globalization;
   
   public class OpenBuildingListCommand extends SimpleCommand
   {
      
      public function OpenBuildingListCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SAILBOAT_ADDNEWBUILDLIST,this.addNewBuildHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SAILBOAT_ADDNEWBUILDLIST,new SocketCallback(NetConst.RE_SAILBOAT_ADDNEWBUILDLIST));
      }
      
      private function addNewBuildHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SAILBOAT_ADDNEWBUILDLIST,this.addNewBuildHandler);
         if(param1.data == "ok")
         {
            MainData.getInstance().roomBuild.addNewRoomBuild();
            _loc2_ = int(MainData.getInstance().roomBuild.getBuilding().length);
            _loc3_ = MainData.getInstance().userData.vip;
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - VIPManager.instance.getVIPDataByVIP(_loc3_).getOpenBuilding_gold(_loc2_);
            sendNotification(NoticeConst.SHOW_GREEN_ARROW);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("state.1"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
   }
}

