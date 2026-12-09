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
   
   public class StrengthCDCommand extends SimpleCommand
   {
      
      public function StrengthCDCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var needGold:int = 0;
         var okFun:Function = null;
         var notification:INotification = param1;
         okFun = function():void
         {
            if(MainData.getInstance().userData.gold_num < needGold)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.CD_unEnoughGold,
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            BabelTimeSocket.getInstance().regCallback(NetConst.RE_FORGE_RESETREINFORCETIME,onGetData);
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_FORGE_RESETREINFORCETIME,new SocketCallback(NetConst.RE_FORGE_RESETREINFORCETIME,[notification.getBody()]));
         };
         var leftTime:int = MainData.getInstance().strengthenCD.reinforce_time - TimeManager.getInstance().getTime() / 1000;
         if(leftTime <= 0)
         {
            return;
         }
         needGold = Math.ceil(leftTime / Environment.baseStrengthenCD);
         if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.Node_Strengthen))
         {
            okFun();
            return;
         }
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.CD_confirmCostGoldNotice,needGold),okFun,null,0,true);
      }
      
      private function onGetData(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_FORGE_RESETREINFORCETIME,this.onGetData);
         if(param1.data)
         {
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - int(param1.data);
            this.resetCDTime();
            if(param1.callbackParames[0])
            {
               sendNotification(NoticeConst.SC_STRENGTHEN_CD,param1.callbackParames[0]);
            }
         }
      }
      
      public function resetCDTime() : void
      {
         MainData.getInstance().strengthenCD.reinforce_freeze = 0;
         MainData.getInstance().strengthenCD.reinforce_time = 0;
      }
   }
}

