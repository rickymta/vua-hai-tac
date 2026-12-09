package game.modules.speedCD
{
   import game.Environment;
   import game.data.MainData;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.data.state.RoomBuilding;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class BuildingListCDCommand extends SimpleCommand
   {
      
      public function BuildingListCDCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var listID:int = 0;
         var roomId:int = 0;
         var needGold:int = 0;
         var confirmCLearCD:Function = null;
         var notification:INotification = param1;
         confirmCLearCD = function():void
         {
            if(MainData.getInstance().userData.gold_num < needGold)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.CD_unEnoughGold,
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            BabelTimeSocket.getInstance().regCallback(NetConst.RE_SAILBOAT_CLEARCDBYGOLD,clearCDHandler);
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SAILBOAT_CLEARCDBYGOLD,new SocketCallback(NetConst.RE_SAILBOAT_CLEARCDBYGOLD,[listID,roomId]),listID);
         };
         roomId = -1;
         if(notification.getBody() is Array)
         {
            listID = int(notification.getBody()[0]);
            roomId = int(notification.getBody()[1]);
         }
         else
         {
            listID = int(notification.getBody());
         }
         needGold = this.clearCDNeedGold(listID);
         if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.Node_SailBoat_BuildCD))
         {
            confirmCLearCD();
            return;
         }
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.CD_confirmCostGoldNotice,needGold),confirmCLearCD,null,0,true);
      }
      
      private function clearCDHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SAILBOAT_CLEARCDBYGOLD,this.clearCDHandler);
         if(param1.data != "err")
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = int(param1.callbackParames[1]);
            MainData.getInstance().roomBuild.updateBuildAll(_loc2_,0,"F");
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - int(param1.data);
            if(_loc3_ != -1)
            {
               sendNotification(NoticeConst.CS_CABIN_UPGRADE,_loc3_);
            }
            sendNotification(NoticeConst.SHOW_GREEN_ARROW);
         }
      }
      
      private function clearCDNeedGold(param1:int) : int
      {
         var _loc2_:int = RoomBuilding(MainData.getInstance().roomBuild.getBuilding()[param1]).endTime - TimeManager.getInstance().getTime() / 1000;
         return Math.ceil(_loc2_ / Environment.ROOMBUILDCD_PERGOLD);
      }
   }
}

