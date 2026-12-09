package game.modules.speedCD
{
   import game.Environment;
   import game.data.MainData;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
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
   
   public class BattleCDCommand extends SimpleCommand
   {
      
      public function BattleCDCommand()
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
            BabelTimeSocket.getInstance().regCallback(NetConst.RE_START_CLEARFIGHTCDBYGOLD,clearBattleCDHandler);
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_START_CLEARFIGHTCDBYGOLD,new SocketCallback(NetConst.RE_START_CLEARFIGHTCDBYGOLD));
         };
         needGold = this.getClearCDNeedGold();
         if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.Node_BattleCD))
         {
            confirmClearCD();
            return;
         }
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.CD_confirmCostGoldNotice,needGold),confirmClearCD,null,0,true);
      }
      
      private function clearBattleCDHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_START_CLEARFIGHTCDBYGOLD,this.clearBattleCDHandler);
         if(param1.data != "err")
         {
            MainData.getInstance().userData.fight_cdtime = 0;
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - int(param1.data);
         }
      }
      
      private function getClearCDNeedGold() : int
      {
         var _loc1_:int = MainData.getInstance().userData.fight_cdtime - TimeManager.getInstance().getTime() / 1000;
         return Math.ceil(_loc1_ / Environment.FIGHTCD_PERGOLD);
      }
   }
}

