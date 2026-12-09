package kingChat.mvc.mediator
{
   import flash.events.DataEvent;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import flash.utils.Timer;
   import game.Environment;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.serviceChallenge.PeakFightState;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.chat.msgInfo.ChannelLib;
   import game.modules.chat.msgInfo.MessageCollection;
   import game.modules.chat.proxy.MsgReceiveCollProxy;
   import game.modules.chat.text.TextLayoutManager;
   import game.mvc.NoticeConst;
   import kingChat.mvc.command.HornCommand;
   import kingChat.mvc.command.KingPeakChatCommand;
   import kingChat.mvc.event.SendMessageEvent;
   import kingChat.mvc.proxy.ItemInfoProxy;
   import kingChat.mvc.proxy.KingPeakMsgSendCollProxy;
   import kingChat.mvc.proxy.MessageSend;
   import kingChat.mvc.proxy.NetConnectProxy;
   import kingChat.mvc.view.KingPeakChatWin;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class KingPeakChatMediator extends PirateMediator
   {
      
      public static const NAME:String = "KingPeakChat.chat.mvc.mediator.KingPeakChatMediator";
      
      private const SHOWITEM_TIME:int = 15;
      
      private var showItemTimer:Timer;
      
      private var startTime:Number;
      
      private var timerMap:Dictionary;
      
      private var freshContentTime:Timer;
      
      private var isShow:Boolean;
      
      private var startTimeMap:Dictionary;
      
      private var timeSpaceMap:Dictionary;
      
      private var siteObj:Object;
      
      private var tipSp:UISprite;
      
      public function KingPeakChatMediator(param1:Object = null)
      {
         var curId:int = 0;
         var groupCD:int = 0;
         var privateCD:int = 0;
         var groupSpace:Number = NaN;
         var privateSpace:Number = NaN;
         var viewComponent:Object = param1;
         super(NAME,viewComponent);
         this.isShow = false;
         this.view.showHandler = this.showHandler;
         this.view.closeHandler = this.closeHandler;
         this.view.addEventListener(SendMessageEvent.SENDMSG,this.sendMsgHandler);
         this.view.addEventListener(TextEvent.LINK,this.onLink);
         this.view.addEventListener(MouseEvent.MOUSE_OUT,this.outHandler);
         this.view.addEventListener(KingPeakChatWin.CHANGE_CHANNEL,this.changeChannelHandler);
         this.view.addEventListener(KeyboardEvent.KEY_UP,this.keyUPHandler);
         this.view.addEventListener(KeyboardEvent.KEY_DOWN,this.keyDownHandler);
         this.showItemTimer = new Timer(1000);
         this.showItemTimer.addEventListener(TimerEvent.TIMER,this.timerChangeHandler);
         this.timerMap = new Dictionary();
         this.timerMap[ChannelLib.KINGPEAK_GROUP] = new Timer(1000);
         this.timerMap[ChannelLib.KINGPEAK_PIRVATE] = new Timer(1000);
         this.timeSpaceMap = new Dictionary();
         curId = int(MainData.getInstance().peakFightData.id);
         groupCD = int(XmlManager.peakFight.children().(@id == curId).attribute("chat_normal_cd"));
         privateCD = int(XmlManager.peakFight.children().(@id == curId).attribute("chat_athlete_cd"));
         groupSpace = (groupCD + 1) * 1000;
         privateSpace = (privateCD + 1) * 1000;
         this.timeSpaceMap[ChannelLib.KINGPEAK_GROUP] = groupSpace;
         this.timeSpaceMap[ChannelLib.KINGPEAK_PIRVATE] = privateSpace;
         this.startTimeMap = new Dictionary();
         this.startTimeMap = MainData.getInstance().peakFightData.peakFightSpaceTimeStartDic;
         this.freshContentTime = new Timer(1000);
         this.freshContentTime.addEventListener(TimerEvent.TIMER,this.freshChatContent);
         this.refreshMsgInfo(ChannelLib.KINGPEAK_GROUP);
      }
      
      private function outHandler(param1:MouseEvent) : void
      {
         if(this.tipSp)
         {
            while(this.tipSp.numChildren > 1)
            {
               this.tipSp.removeChildAt(0);
            }
            this.view.removeChild(this.tipSp);
            this.tipSp = null;
         }
      }
      
      private function onLink(param1:TextEvent) : void
      {
         var _loc2_:Array = null;
         var _loc5_:String = null;
         var _loc6_:Point = null;
         var _loc7_:UISkin = null;
         var _loc8_:Label = null;
         if(this.tipSp)
         {
            while(this.tipSp.numChildren > 1)
            {
               this.tipSp.removeChildAt(0);
            }
            this.view.removeChild(this.tipSp);
            this.tipSp = null;
         }
         var _loc3_:String = param1.text.split("_")[0];
         var _loc4_:String = param1.text.split("_")[1];
         _loc5_ = param1.text.split("_")[2];
         switch(_loc3_)
         {
            case TextLayoutManager.LINK_USER:
               if(int(_loc4_) == MainData.getInstance().userData.uid)
               {
                  return;
               }
               _loc6_ = new Point(KingPeakChatWin(viewComponent).stage.mouseX + 10,KingPeakChatWin(viewComponent).stage.mouseY);
               this.tipSp = new UISprite();
               _loc7_ = UIManager.getUISkin("info_bg");
               this.tipSp.addChild(_loc7_);
               _loc7_.x = -5;
               _loc7_.y = -8;
               _loc8_ = new Label(_loc5_,TextFormatLib.format_0xffed89_12px);
               this.tipSp.addChild(_loc8_);
               this.view.addChild(this.tipSp);
               this.tipSp.x = 5;
               this.tipSp.y = 5;
               _loc7_.setSize(this.tipSp.width + 10,25);
               this.tipSp.x = _loc6_.x - 600;
               this.tipSp.y = _loc6_.y - 340 - 310;
         }
      }
      
      private function closeHandler() : void
      {
         this.freshContentTime.stop();
      }
      
      private function showHandler(param1:Object) : void
      {
         checkDataAvialable(this.checkOver);
         this.siteObj = param1;
         var _loc2_:int = int(this.siteObj.x);
         var _loc3_:int = int(this.siteObj.y);
         this.view.x = _loc2_;
         this.view.y = _loc3_;
      }
      
      private function checkOver() : void
      {
         this.freshChatContent(null);
         this.freshContentTime.reset();
         this.freshContentTime.start();
         sendNotification(NoticeConst.CS_PEAK_FIGHT_TOGETCHATLOGS);
      }
      
      private function freshChatContent(param1:TimerEvent) : void
      {
         var _loc2_:String = this.view.currentChannel;
         this.refreshMsgInfo(_loc2_,true);
      }
      
      private function keyDownHandler(param1:KeyboardEvent) : void
      {
         param1.stopImmediatePropagation();
      }
      
      private function keyUPHandler(param1:KeyboardEvent) : void
      {
         var _loc2_:String = null;
         param1.stopImmediatePropagation();
         switch(param1.keyCode)
         {
            case 38:
               _loc2_ = KingPeakMsgSendCollProxy(facade.retrieveProxy(KingPeakMsgSendCollProxy.NAME)).getPreMessage();
               _loc2_ && this.view.setChatInfo(_loc2_);
               break;
            case 40:
               _loc2_ = KingPeakMsgSendCollProxy(facade.retrieveProxy(KingPeakMsgSendCollProxy.NAME)).getNextMessage();
               _loc2_ && this.view.setChatInfo(_loc2_);
         }
      }
      
      private function timerChangeHandler(param1:TimerEvent) : void
      {
         var _loc2_:Number = Number(TimeManager.getInstance().getTime());
         if((_loc2_ - this.startTime) / 1000 >= this.SHOWITEM_TIME)
         {
            this.showItemTimer.stop();
            this.showItemTimer.reset();
            this.startTime = 0;
         }
      }
      
      private function changeChannelHandler(param1:DataEvent) : void
      {
         this.freshContentTime.stop();
         this.refreshMsgInfo(param1.data);
         this.freshContentTime.reset();
         this.freshContentTime.start();
         if(param1.data == ChannelLib.KINGPEAK_GROUP)
         {
            this.view.itemRabuttonLb.visible = this.view.goldRadio.visible = this.view.bellyRadio.visible = this.view.itemRadio.visible = true;
            this.view.chatTipsLb.visible = false;
         }
         else if(param1.data == ChannelLib.KINGPEAK_PIRVATE)
         {
            this.view.itemRabuttonLb.visible = this.view.goldRadio.visible = this.view.bellyRadio.visible = this.view.itemRadio.visible = false;
            this.view.chatTipsLb.visible = true;
         }
      }
      
      private function canSayInWorldAndHorn() : Boolean
      {
         if(!Environment.loadingParams.hasOwnProperty("openDateTime"))
         {
            return false;
         }
         var _loc1_:int = int(MainData.getInstance().groupData.roleModle.level);
         var _loc2_:Number = Number(TimeManager.getInstance().getTime());
         var _loc3_:Array = Environment.loadingParams.openDateTime.toString().split("-");
         var _loc4_:Number = 1440 * 3600000 + new Date(_loc3_[0],_loc3_[1] - 1,_loc3_[2],_loc3_[3],_loc3_[4],_loc3_[5]).time;
         if(_loc2_ >= _loc4_)
         {
            if(_loc1_ >= 38)
            {
               return true;
            }
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("chat.45"),38),
               "textFormat":TextFormatLib.format_0xFF0000_12px,
               "point":new Point(50,480)
            });
            return false;
         }
         if(_loc1_ < 20)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("chat.45"),20),
               "textFormat":TextFormatLib.format_0xFF0000_12px,
               "point":new Point(50,480)
            });
            return false;
         }
         return true;
      }
      
      private function refreshMsgInfo(param1:String, param2:Boolean = false) : void
      {
         var _loc3_:MsgReceiveCollProxy = MsgReceiveCollProxy(facade.retrieveProxy(MsgReceiveCollProxy.NAME));
         var _loc4_:MessageCollection = _loc3_.getPeakKingMsgListByChannel(param1);
         if(param2 && !_loc4_.hasNewMsg)
         {
            return;
         }
         _loc4_.hasNewMsg = false;
         this.view.setChatContent(_loc4_.getMessageList());
      }
      
      private function sendMsgHandler(param1:SendMessageEvent) : void
      {
         var curId:int;
         var sendMsg:MessageSend;
         var needCostNum:int;
         var chatNeedLv:int;
         var curr_state:String = null;
         var curPeakId:int = 0;
         var state:String = null;
         var cdNum:int = 0;
         var curCDStr:String = null;
         var bagNum:int = 0;
         var event:SendMessageEvent = param1;
         if(this.view.chat_input.text == "")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("chat.1"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         curId = int(MainData.getInstance().peakFightData.id);
         curr_state = PeakFightState.getCurWholeProgressState(curId);
         if(curr_state == PeakFightState.STATE_ACTIVITY_OVER)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("peakKingFight.17"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         sendMsg = event.sendMsg;
         needCostNum = 0;
         if(Boolean(this.timerMap[sendMsg.sendChannel]) && TimeManager.getInstance().getTime() - this.startTimeMap[sendMsg.sendChannel] < this.timeSpaceMap[sendMsg.sendChannel])
         {
            cdNum = Math.abs(this.timeSpaceMap[sendMsg.sendChannel] - (TimeManager.getInstance().getTime() - this.startTimeMap[sendMsg.sendChannel]));
            curCDStr = StringUtil.substitute(Globalization.getString("peakKingFight.18"),Math.ceil(cdNum / 1000));
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":curCDStr,
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         chatNeedLv = int(XmlManager.peakFight.children().(@id == curId).attribute("needLv_chat"));
         if(MainData.getInstance().groupData.roleModle.level < chatNeedLv)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("peakKingFight.5"),Environment.USER_PIRATE_CHAT_LEVEL),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(sendMsg.sendChannel == "kingPeakPrivate")
         {
            if(MainData.getInstance().peakFightData.isPromotion == 0)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("peakKingFight.10"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
         }
         curPeakId = int(MainData.getInstance().peakFightData.id);
         state = PeakFightState.getCurWholeProgressState(curPeakId);
         if(state == PeakFightState.STATE_ACTIVITY_OVER || state == PeakFightState.STATE_GET_PRIZE)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("peakKingFight.13"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(sendMsg.sendChannel == ChannelLib.KINGPEAK_GROUP)
         {
            if(this.view.sendType == 1)
            {
               needCostNum = this.view.chatNeedBellyNum;
               if(MainData.getInstance().userData.belly_num < this.view.chatNeedBellyNum)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("servicechallengeworship.5"),
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
                  return;
               }
            }
            else if(this.view.sendType == 2)
            {
               needCostNum = this.view.chatNeedGoldNum;
               if(MainData.getInstance().userData.gold_num < this.view.chatNeedGoldNum)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("servicechallengeworship.6"),
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
                  return;
               }
            }
            else if(this.view.sendType == 3)
            {
               needCostNum = this.view.chatNeedItemNum;
               bagNum = int(MainData.getInstance().bagData.getNumItemByItemTemplate(this.view.chatNeedItemId));
               if(bagNum < this.view.chatNeedItemNum)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("preciouseInherit.20"),
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
                  return;
               }
            }
            if(sendMsg.sendChannel)
            {
               this.view.chat_input.clear();
               sendNotification(NoticeConst.CS_PEAK_FIGHTCHAT_LOCALITEM,{
                  "channel":sendMsg.sendChannel,
                  "type":this.view.sendType,
                  "costNum":needCostNum,
                  "msg":sendMsg
               });
               return;
            }
         }
         else if(sendMsg.sendChannel == ChannelLib.KINGPEAK_PIRVATE)
         {
            if(sendMsg.sendChannel)
            {
               this.view.chat_input.clear();
               sendNotification(NoticeConst.CS_PEAK_FIGHTCHAT_LOCALITEM,{
                  "channel":sendMsg.sendChannel,
                  "type":this.view.sendType,
                  "costNum":0,
                  "msg":sendMsg
               });
               return;
            }
         }
      }
      
      public function sendMegWhenItemSuc(param1:MessageSend) : void
      {
         if(param1.sendChannel)
         {
            this.timerMap[param1.sendChannel] && this.timerMap[param1.sendChannel].reset();
            this.timerMap[param1.sendChannel] && this.timerMap[param1.sendChannel].start();
            this.timerMap[param1.sendChannel] && (this.startTimeMap[param1.sendChannel] = TimeManager.getInstance().getTime());
            MainData.getInstance().peakFightData.peakFightSpaceTimeStartDic = this.startTimeMap;
            sendNotification(NoticeConst.CS_PEAK_KING_SENDMSG,param1);
            return;
         }
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_PEAK_KING_SENDMSG,KingPeakChatCommand);
         facade.registerCommand(NoticeConst.CS_PEAK_FIGHTCHAT_LOCALITEM,HornCommand);
         facade.registerCommand(NoticeConst.CS_PEAK_FIGHT_TOGETCHATLOGS,HornCommand);
         facade.registerProxy(new KingPeakMsgSendCollProxy());
         facade.registerProxy(new NetConnectProxy());
         facade.registerProxy(new ItemInfoProxy());
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_PEAK_KING_SENDMSG);
         facade.removeCommand(NoticeConst.CS_PEAK_FIGHTCHAT_LOCALITEM);
         facade.removeProxy(KingPeakMsgSendCollProxy.NAME);
         facade.removeProxy(NetConnectProxy.NAME);
         facade.removeProxy(ItemInfoProxy.NAME);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.CHAT_REFRESH_CHANNELNSG,NoticeConst.CHAT_SENDMSG,NoticeConst.STAGE_RESIZE,NoticeConst.SHOW_CHAT_PANEL,NoticeConst.CHAT_INPUT_SET_FOCUS,NoticeConst.SC_PEAK_FIGHTCHAT_LOCALITEM,NoticeConst.SC_PEAK_FIGHT_TOGETCHATLOGS];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:Object = null;
         var _loc4_:MessageSend = null;
         var _loc5_:String = null;
         var _loc6_:String = null;
         var _loc7_:MessageSend = null;
         var _loc2_:String = MainData.getInstance().userData.uname;
         switch(param1.getName())
         {
            case NoticeConst.CHAT_SENDMSG:
               this.view._chatMc.btn_all.dispatchEvent(new MouseEvent(MouseEvent.CLICK,true,true));
               _loc3_ = param1.getBody();
               _loc4_ = new MessageSend();
               _loc4_.messageText = _loc3_.msg;
               _loc4_.sendChannel = _loc3_.channel;
               if(_loc3_.hasOwnProperty("ignore"))
               {
                  _loc4_.ignore = _loc3_.ignore;
               }
               _loc4_.target = "";
               this.sendMsgHandler(new SendMessageEvent(SendMessageEvent.SENDMSG,_loc4_));
               break;
            case NoticeConst.CHAT_REFRESH_CHANNELNSG:
               _loc5_ = String(param1.getBody());
               _loc6_ = this.view.currentChannel;
               if(_loc5_ == _loc6_)
               {
                  this.refreshMsgInfo(_loc5_);
               }
               break;
            case NoticeConst.SHOW_CHAT_PANEL:
            case NoticeConst.STAGE_RESIZE:
               break;
            case NoticeConst.CHAT_INPUT_SET_FOCUS:
               this.view.setInputFocus();
               break;
            case NoticeConst.SC_PEAK_FIGHTCHAT_LOCALITEM:
               _loc7_ = param1.getBody() as MessageSend;
               this.sendMegWhenItemSuc(_loc7_);
               this.view.refreshChatItemNum();
               break;
            case NoticeConst.SC_PEAK_FIGHT_TOGETCHATLOGS:
         }
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData];
      }
      
      public function get view() : KingPeakChatWin
      {
         return getViewComponent() as KingPeakChatWin;
      }
   }
}

