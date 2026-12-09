package proxy
{
   import flash.geom.Point;
   import game.data.MainData;
   import game.modules.statistics.Statistics;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class CreateUserProxy extends Proxy
   {
      
      public static const NAME:String = "proxy.CreateUserProxy";
      
      public function CreateUserProxy()
      {
         super(NAME,data);
      }
      
      public function getRandomName(param1:int) : void
      {
         var sex:int = param1;
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_USER_GET_RANDOM_NAME,function(param1:SocketDataEvent):void
         {
            BabelTimeSocket.getInstance().removeCallback(NetConst.RE_USER_GET_RANDOM_NAME,arguments.callee);
            if(param1.error == "ok")
            {
               sendNotification(NoticeConst.SC_RANDOM_NAME,[sex,param1.data as Array]);
            }
         });
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_USER_GETRANDOM_NAME,new SocketCallback(NetConst.RE_USER_GET_RANDOM_NAME),20,sex);
      }
      
      public function createRole(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_USER_CREATE_USER,this.roleCreatedHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_USER_CREATE,new SocketCallback(NetConst.RE_USER_CREATE_USER),param1.roleType,param1.roleName,param1.roleImg);
      }
      
      private function roleCreatedHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_USER_CREATE_USER,this.roleCreatedHandler);
         if(param1.data == "ok")
         {
            sendNotification(NoticeConst.CS_ROLESINFO);
            MainData.getInstance().userData.isFirstGame = true;
            Statistics.GameEvent(Statistics.PLAYERCREATED);
         }
         else if(param1.data == "invalid_char")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("createRole.6"),
               "textFormat":TextFormatLib.format_0xFF0000_14px,
               "point":new Point(450,853)
            });
         }
         else if(param1.data == "sensitive_word")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("createRole.7"),
               "textFormat":TextFormatLib.format_0xFF0000_14px,
               "point":new Point(450,853)
            });
         }
         else if(param1.data == "name_used")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("createRole.8"),
               "textFormat":TextFormatLib.format_0xFF0000_14px,
               "point":new Point(450,853)
            });
         }
      }
   }
}

