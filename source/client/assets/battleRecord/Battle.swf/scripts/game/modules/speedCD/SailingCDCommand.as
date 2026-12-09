package game.modules.speedCD
{
   import game.data.MainData;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import game.rooms.RoomsLib;
   import game.rooms.framework.templates.Template_CaptainRoom;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class SailingCDCommand extends SimpleCommand
   {
      
      public function SailingCDCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var needGold:int = 0;
         var confirmClearCDTime:Function = null;
         var notification:INotification = param1;
         confirmClearCDTime = function():void
         {
            if(needGold > MainData.getInstance().userData.gold_num)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.CD_unEnoughGold,
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            BabelTimeSocket.getInstance().regCallback(NetConst.RE_CAPTAIN_DELSAILCD,delSailCDHandler);
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_CAPTAIN_DELSAILCD,new SocketCallback(NetConst.RE_CAPTAIN_DELSAILCD));
         };
         needGold = this.getClearCDNeedGold();
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.CD_confirmCostGoldNotice,needGold),confirmClearCDTime,null,0,true);
      }
      
      private function delSailCDHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_CAPTAIN_DELSAILCD,this.delSailCDHandler);
         if(param1.data != "err")
         {
            this.clearCDByGold(int(param1.data));
         }
      }
      
      public function clearCDByGold(param1:int) : void
      {
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - param1;
         MainData.getInstance().captainData.cd_time = 0;
      }
      
      public function getClearCDNeedGold() : int
      {
         var _loc1_:Template_CaptainRoom = MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.CAPTAIN_ROOM).templete as Template_CaptainRoom;
         return Math.ceil(int(MainData.getInstance().captainData.cd_time - TimeManager.getInstance().getTime() / 1000) / _loc1_.timepergold);
      }
   }
}

