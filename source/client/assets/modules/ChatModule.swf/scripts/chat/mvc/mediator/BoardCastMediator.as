package chat.mvc.mediator
{
   import chat.mvc.view.SystemBoardCastPane;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class BoardCastMediator extends Mediator
   {
      
      public static const NAME:String = "chat.mvc.mediator.BoardCastMediator";
      
      public function BoardCastMediator(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.CHAT_SYSTEM_BOARDCAST,NoticeConst.SC_ANNOUNCE_GETINFOS,NoticeConst.HORN_ON_OFF];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:MessageReceive = null;
         var _loc3_:Boolean = false;
         switch(param1.getName())
         {
            case NoticeConst.CHAT_SYSTEM_BOARDCAST:
               _loc2_ = param1.getBody() as MessageReceive;
               SystemBoardCastPane(viewComponent).addMsg(_loc2_);
               break;
            case NoticeConst.SC_ANNOUNCE_GETINFOS:
               SystemBoardCastPane(viewComponent).showAnnounceInfo(param1.getBody() as Array);
               break;
            case NoticeConst.HORN_ON_OFF:
               _loc3_ = param1.getBody() as Boolean;
               if(viewComponent)
               {
                  SystemBoardCastPane(viewComponent).visible = !_loc3_;
               }
         }
      }
   }
}

