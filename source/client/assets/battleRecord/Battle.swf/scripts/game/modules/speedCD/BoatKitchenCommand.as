package game.modules.speedCD
{
   import game.data.MainData;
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
   
   public class BoatKitchenCommand extends SimpleCommand
   {
      
      public function BoatKitchenCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var dishParameters:String = null;
         var userGold:int = 0;
         var needGold:int = 0;
         var confirmClearCDTime:Function = null;
         var notification:INotification = param1;
         confirmClearCDTime = function():void
         {
            if(userGold < needGold)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.chufangxiaochulengqueshibai,
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            BabelTimeSocket.getInstance().regCallback(NetConst.RE_CDTIME_KITCHEN,onClearCoolTimeComplete);
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_CDTIME_KITCHEN,new SocketCallback(NetConst.RE_CDTIME_KITCHEN),dishParameters);
         };
         dishParameters = notification.getBody() as String;
         userGold = MainData.getInstance().userData.gold_num;
         needGold = MainData.getInstance().kitchenData.clearCoolTimeNeedGold;
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.chufangxiaochulengque,needGold),confirmClearCDTime,null,0,true);
      }
      
      private function onClearCoolTimeComplete(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_CDTIME_KITCHEN,this.onClearCoolTimeComplete);
         var _loc2_:int = MainData.getInstance().kitchenData.clearCoolTimeNeedGold;
         if(param1.data != "err")
         {
            MainData.getInstance().kitchenData.changeCoolTime(param1.data);
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc2_;
            sendNotification(NoticeConst.SC_CDTIME_KITCHEN);
         }
      }
   }
}

