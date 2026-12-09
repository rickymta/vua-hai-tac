package chat.mvc.mediator
{
   import chat.event.WorldBoatMessageEvent;
   import chat.mvc.proxy.WorldBoatWarChatProxy;
   import chat.mvc.view.WorldBoatWarChatModule;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class WorldBoatWarChatMediator extends Mediator
   {
      
      public static const NAME:String = "chat.mvc.mediator.WorldBoatWarChatMediator";
      
      private var _msg:MessageReceive;
      
      private var _vc:WorldBoatWarChatModule;
      
      public function WorldBoatWarChatMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._vc = param1 as WorldBoatWarChatModule;
         this._vc.showHander = this.showHander;
         this._vc.addEventListener(WorldBoatMessageEvent.WORLD_BOAT_SENDMSG,this.inputHandler);
      }
      
      private function inputHandler(param1:WorldBoatMessageEvent) : void
      {
         sendNotification(NoticeConst.CS_WORLD_BOAT_TALKMSG,param1.sendMsg);
      }
      
      private function showHander(param1:*) : void
      {
         this._vc.x = 750;
         this._vc.y = 330;
         sendNotification(NoticeConst.CS_GET_WORLDBOAT_CHAT);
      }
      
      private function addPreMsgs() : void
      {
         var _loc2_:* = undefined;
         var _loc3_:String = null;
         var _loc4_:String = null;
         var _loc1_:WorldBoatWarChatProxy = AppFacade.instance.retrieveProxy(WorldBoatWarChatProxy.NAME) as WorldBoatWarChatProxy;
         for each(_loc2_ in _loc1_.bigLaBaChats)
         {
            _loc3_ = String(_loc2_.uid);
            _loc4_ = _loc2_.content;
            this._vc.addMsg(StringUtil.substitute("<font size=\'12\'><font color=\'#ffb932\'>{0}：</font><font color=\'#ffed89\'>{1}</font></font>",_loc3_,_loc4_));
         }
         _loc1_.bigLaBaChats.length = 0;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_WORLD_BOAT_SENDMSG,NoticeConst.SC_GET_WORLDBOAT_CHAT,NoticeConst.CROSS_SERVER_SHIP_FIGHT_CLEARING,NoticeConst.WORLD_BOAT_CHAT_REFRESH_NUM];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         var _loc2_:WorldBoatWarChatProxy = this.facade.retrieveProxy(WorldBoatWarChatProxy.NAME) as WorldBoatWarChatProxy;
         switch(param1.getName())
         {
            case NoticeConst.SC_WORLD_BOAT_SENDMSG:
               this.addPreMsgs();
               break;
            case NoticeConst.SC_GET_WORLDBOAT_CHAT:
               _loc3_ = param1.getBody();
               this._vc.freeNum = _loc3_.free_count;
               if(int(this._vc.freeNum) > 0)
               {
                  this.judeB(false);
               }
               else
               {
                  this.judeB(true);
               }
               this._vc.updateNum();
               this.addPreMsgs();
               break;
            case NoticeConst.CROSS_SERVER_SHIP_FIGHT_CLEARING:
               this._vc.close();
               break;
            case NoticeConst.WORLD_BOAT_CHAT_REFRESH_NUM:
               _loc4_ = int(param1.getBody());
               this._vc.freeNum = _loc4_;
               if(int(this._vc.freeNum) > 0)
               {
                  this.judeB(false);
               }
               else
               {
                  this.judeB(true);
               }
               this._vc.updateNum();
         }
      }
      
      private function judeB(param1:Boolean) : void
      {
         this._vc.goldCostLb.visible = param1;
         this._vc.goldSkin.visible = param1;
         this._vc.freeLb.visible = !param1;
         this._vc.goldSendNum.visible = param1;
      }
      
      private function twoZeroNum(param1:int) : String
      {
         var _loc2_:String = "00" + param1;
         return _loc2_.substr(_loc2_.length - 2);
      }
   }
}

