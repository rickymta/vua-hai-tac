package chat.mvc.mediator
{
   import chat.mvc.proxy.WorldBoatBoardProxy;
   import chat.mvc.view.WorldBoatBoardPane;
   import game.data.PirateMediator;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   
   public class WorldBoatBoardMediator extends PirateMediator
   {
      
      public static const NAME:String = "chat.mvc.mediator.WorldBoatBoardMediator";
      
      public function WorldBoatBoardMediator(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.CHAT_SYSTEM_BOARDCAST,NoticeConst.HORN_ON_OFF,NoticeConst.CHAT_HORN_BOARDCAST,NoticeConst.SC_WORLD_BOAT_BOARD_MSG,NoticeConst.CROSS_SERVER_SHIP_FIGHT_CLEARING,NoticeConst.CROSS_SERVER_SHIP_FIGHT_QUIT];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:WorldBoatBoardProxy = null;
         var _loc3_:Boolean = false;
         var _loc4_:* = undefined;
         var _loc5_:String = null;
         var _loc6_:String = null;
         var _loc7_:String = null;
         var _loc8_:String = null;
         var _loc9_:String = null;
         var _loc10_:String = null;
         switch(param1.getName())
         {
            case NoticeConst.SC_WORLD_BOAT_BOARD_MSG:
               _loc2_ = AppFacade.instance.retrieveProxy(WorldBoatBoardProxy.NAME) as WorldBoatBoardProxy;
               if(_loc2_ == null)
               {
                  return;
               }
               for each(_loc4_ in _loc2_.worldBoatChats)
               {
                  _loc5_ = String(_loc4_.uid);
                  _loc6_ = _loc4_.content;
                  _loc7_ = "12";
                  _loc8_ = _loc6_.replace(_loc7_,"25");
                  _loc9_ = "FFFFFF";
                  _loc10_ = _loc8_.replace(_loc9_,"F6FF08");
                  WorldBoatBoardPane(viewComponent).addMsg(StringUtil.substitute("<font size=\'25\'><font color=\'#fc09e2\'>{0}：</font></font><font size=\'25\'><font color=\'#f6ff08\'>{1}</font></font>",_loc5_,_loc10_));
               }
               _loc2_.worldBoatChats.length = 0;
               break;
            case NoticeConst.HORN_ON_OFF:
               _loc3_ = param1.getBody() as Boolean;
               if(viewComponent)
               {
                  WorldBoatBoardPane(viewComponent).visible = !_loc3_;
               }
               break;
            case NoticeConst.CROSS_SERVER_SHIP_FIGHT_CLEARING:
               WorldBoatBoardPane(viewComponent).changeVisble(false);
               break;
            case NoticeConst.CROSS_SERVER_SHIP_FIGHT_QUIT:
               WorldBoatBoardPane(viewComponent).changeVisble(false);
         }
      }
   }
}

