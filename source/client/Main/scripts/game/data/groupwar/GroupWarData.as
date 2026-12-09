package game.data.groupwar
{
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.core.scene.GameScene;
   import game.modules.groupwar.warinfo.model.vo.ReportVO;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import util.Globalization;
   
   public class GroupWarData
   {
      
      public static var auto:Boolean;
      
      public static var reports:Vector.<ReportVO>;
      
      public static var notConfirm:Vector.<String> = new Vector.<String>();
      
      public function GroupWarData()
      {
         super();
      }
      
      public static function getNotConfirm(param1:String) : Boolean
      {
         var _loc2_:* = int(notConfirm.length - 1);
         while(_loc2_ > -1)
         {
            if(notConfirm[_loc2_] == param1)
            {
               return true;
            }
            _loc2_--;
         }
         return false;
      }
      
      public static function enter() : void
      {
         var timer:Timer = new Timer(1000,1);
         timer.addEventListener(TimerEvent.TIMER_COMPLETE,function():void
         {
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GROUP_WAR_ENTER,new SocketCallback(NetConst.RE_GROUP_WAR_ENTER));
            BabelTimeSocket.getInstance().regCallback(NetConst.RE_GROUP_WAR_ENTER,_battleInfoBack);
         });
         timer.start();
      }
      
      private static function _battleInfoBack(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GROUP_WAR_ENTER,_battleInfoBack);
         if(param1.data.ret == "ok")
         {
            GameScene.enterScene(GameScene.PIRATE_BATTLE_FIELD_MODULE,param1.data.res);
         }
         else if(param1.data.ret == "full")
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("activity.35"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("activity.36"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
   }
}

