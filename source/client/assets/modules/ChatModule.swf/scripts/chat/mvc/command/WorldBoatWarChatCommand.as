package chat.mvc.command
{
   import chat.mvc.proxy.MessageSend;
   import chat.mvc.proxy.WorldBoatWarChatProxy;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import util.Globalization;
   
   public class WorldBoatWarChatCommand extends SimpleCommand
   {
      
      private var timerMap:Dictionary;
      
      private var msgSend:MessageSend;
      
      public function WorldBoatWarChatCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:WorldBoatWarChatProxy = AppFacade.instance.retrieveProxy(WorldBoatWarChatProxy.NAME) as WorldBoatWarChatProxy;
         var _loc3_:String = "";
         switch(param1.getName())
         {
            case NoticeConst.CS_WORLD_BOAT_TALKMSG:
               this.msgSend = param1.getBody() as MessageSend;
               if(this.msgSend.messageText == "")
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("chat.1"),
                     "textFormat":TextFormatLib.format_0xFF0000_12px,
                     "point":new Point(50,480)
                  });
                  return;
               }
               _loc2_.send(this.msgSend.messageText);
               break;
            case NoticeConst.CS_GET_WORLDBOAT_CHAT:
               _loc2_.worldChatInfo();
         }
      }
   }
}

