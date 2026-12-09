package chat.mvc.mediator
{
   import chat.event.SendMessageEvent;
   import chat.mvc.view.TownTeamFightChatModule;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.modules.town.proxys.TownMapProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class TownTeamFightChatMediator extends Mediator
   {
      
      public static const NAME:String = "chat.mvc.mediator.TownTeamFightChatMediator";
      
      private var _msg:MessageReceive;
      
      private var _vc:TownTeamFightChatModule;
      
      public function TownTeamFightChatMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._vc = param1 as TownTeamFightChatModule;
         this._vc.showHander = this.showHander;
         this._vc.addEventListener(SendMessageEvent.TOWN_TEAM_SENDMSG,this.inputHandler);
      }
      
      private function inputHandler(param1:SendMessageEvent) : void
      {
         sendNotification(NoticeConst.CS_TOWN_TEAM_SENDMSG,param1.sendMsg);
      }
      
      private function showHander(param1:*) : void
      {
         this._vc.userList.clearAll();
         this._vc.userList.addItems(param1);
         this.addAllMsgs();
      }
      
      private function addAllMsgs() : void
      {
         var _loc2_:* = undefined;
         var _loc3_:String = null;
         var _loc4_:Date = null;
         var _loc5_:String = null;
         var _loc6_:String = null;
         var _loc7_:String = null;
         var _loc8_:String = null;
         var _loc1_:TownMapProxy = AppFacade.instance.retrieveProxy(TownMapProxy.NAME) as TownMapProxy;
         for each(_loc2_ in _loc1_.townTeamNewChats)
         {
            _loc3_ = _loc1_.townTeamUsersHash[_loc2_.uid].uname;
            _loc4_ = _loc2_.time;
            _loc5_ = _loc2_.content;
            _loc6_ = this.twoZeroNum(_loc4_.getHours());
            _loc7_ = this.twoZeroNum(_loc4_.getMinutes());
            _loc8_ = this.twoZeroNum(_loc4_.getSeconds());
            this._vc.addMsg(StringUtil.substitute("<font size=\'12\'><font color=\'#ffb932\'>{0}</font> <font color=\'#00ff00\'>{1}:{2}:{3}</font>\n<font color=\'#ffed89\'>{4}</font></font>",_loc3_,_loc6_,_loc7_,_loc8_,_loc5_));
         }
         _loc1_.townTeamNewChats.length = 0;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_TOWN_TEAM_SENDMSG,NoticeConst.TOWN_TEAM_FIGHT_CARD_TURN_CLOSE,NoticeConst.CS_USER_ENTER_TOWN_UPDATE_USERS];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:Array = null;
         var _loc4_:* = undefined;
         var _loc2_:TownMapProxy = this.facade.retrieveProxy(TownMapProxy.NAME) as TownMapProxy;
         switch(param1.getName())
         {
            case NoticeConst.SC_TOWN_TEAM_SENDMSG:
               this.addAllMsgs();
               break;
            case NoticeConst.TOWN_TEAM_FIGHT_CARD_TURN_CLOSE:
               this._vc.clearMsg();
               break;
            case NoticeConst.CS_USER_ENTER_TOWN_UPDATE_USERS:
               _loc3_ = [];
               for each(_loc4_ in _loc2_.townTeamUsersHash)
               {
                  _loc3_.push(_loc4_);
               }
               _loc3_.sortOn("index",Array.NUMERIC);
               this._vc.userList.clearAll();
               this._vc.userList.addItems(_loc3_);
         }
      }
      
      private function twoZeroNum(param1:int) : String
      {
         var _loc2_:String = "00" + param1;
         return _loc2_.substr(_loc2_.length - 2);
      }
   }
}

