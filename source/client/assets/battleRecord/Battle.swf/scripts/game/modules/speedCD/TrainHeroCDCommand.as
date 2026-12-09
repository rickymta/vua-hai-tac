package game.modules.speedCD
{
   import game.data.MainData;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import game.rooms.RoomsLib;
   import game.rooms.framework.templates.Template_TrainRoom;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class TrainHeroCDCommand extends SimpleCommand
   {
      
      public function TrainHeroCDCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var needGold:int = 0;
         var confirmClearCD:Function = null;
         var notification:INotification = param1;
         confirmClearCD = function():void
         {
            if(MainData.getInstance().userData.gold_num < needGold)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.CD_unEnoughGold,
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            var _loc1_:Array = notification.getBody() ? notification.getBody() as Array : [];
            BabelTimeSocket.getInstance().regCallback(NetConst.RE_TRAIN_CLEARCD,clearCDByGold_Handler);
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TRAIN_CLEARCD,new SocketCallback(NetConst.RE_TRAIN_CLEARCD,_loc1_));
         };
         needGold = this.removeCDNeedGold();
         if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.Node_RapidCD_Hero))
         {
            confirmClearCD();
            return;
         }
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.CD_confirmCostGoldNotice,needGold),confirmClearCD,null,0,true);
      }
      
      private function clearCDByGold_Handler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TRAIN_CLEARCD,this.clearCDByGold_Handler);
         if(param1.error == "ok")
         {
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - int(param1.data);
            MainData.getInstance().trainHeroGroup.cd_time = 0;
            MainData.getInstance().trainHeroGroup.cd_status = "F";
            facade.sendNotification(NoticeConst.SC_HERO_CLEARCDBYGOLD);
            if(param1.callbackParames[0])
            {
               sendNotification(param1.callbackParames[1],param1.callbackParames[0]);
            }
         }
      }
      
      private function removeCDNeedGold() : int
      {
         var _loc1_:Template_TrainRoom = Template_TrainRoom(MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.TRAIN_ROOM).templete);
         var _loc2_:int = MainData.getInstance().trainHeroGroup.cd_time - TimeManager.getInstance().getTime() / 1000;
         return Math.ceil(_loc2_ / _loc1_.timepergold);
      }
   }
}

