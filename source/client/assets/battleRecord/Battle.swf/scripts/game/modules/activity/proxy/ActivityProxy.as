package game.modules.activity.proxy
{
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.SecurityErrorEvent;
   import flash.geom.Point;
   import flash.utils.Timer;
   import game.Environment;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.manager.XmlManager;
   import game.modules.activity.dataVo.ActivitySocketData;
   import game.modules.card.manager.CardManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.modules.mainUI.mediator.BottomCapabilityMediator;
   import game.modules.mainUI.view.LatestActivityModule;
   import game.modules.pirateArena.PirateArenaManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.mvc.module.ModuleUtil;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import game.xmlParsers.activity.Activity;
   import game.xmlParsers.activity.ActivityAction;
   import game.xmlParsers.activity.ActivityManager;
   import game.xmlParsers.activity.ActivityType;
   import game.xmlParsers.activity.categoryActivity.BoatChallengeActi;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.utils.CountTimer;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class ActivityProxy extends Proxy
   {
      
      public static const NAME:String = "ActivityProxy";
      
      private var _activityList:Vector.<Activity>;
      
      private var _timer:Timer;
      
      private var _honourIntegral:int;
      
      private var _exchangeItemArr:Array = [];
      
      private var _strideCountDown:CountTimer;
      
      private var _guildCountDown:CountTimer;
      
      private var _activityCountTimer:CountTimer;
      
      private var _boatSocketData:ActivitySocketData = new ActivitySocketData();
      
      private var _pirateArenaSocketData:ActivitySocketData;
      
      private var _cardHost:String;
      
      private var _cardPort:int;
      
      private var _cardToken:String;
      
      private var _uid:int;
      
      private var _groupID:String;
      
      private var _db:String;
      
      private var _peakHost:String;
      
      private var _peakPort:int;
      
      private var _peakToken:String;
      
      private var _peakuid:int;
      
      private var _peakdb:String;
      
      public function ActivityProxy()
      {
         super(NAME);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).addEventListener(Event.CONNECT,this.cardSocketConnectedHandler);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).addEventListener("timeCheckedError",this.onTimeCheckedError);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).addEventListener(IOErrorEvent.IO_ERROR,this.onIoError);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).addEventListener(SecurityErrorEvent.SECURITY_ERROR,this.onSecurityError);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_BOAT_CHALLENGE).addEventListener(Event.CONNECT,this.boatSocketConnectedHandler);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_BOAT_CHALLENGE).addEventListener("timeCheckedError",this.onTimeCheckedError);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_BOAT_CHALLENGE).addEventListener(IOErrorEvent.IO_ERROR,this.onIoError);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_BOAT_CHALLENGE).addEventListener(SecurityErrorEvent.SECURITY_ERROR,this.onSecurityError);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_PIRATE_ARENA).addEventListener(Event.CONNECT,this.pirateArenaSocketConnectedHandler);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_PIRATE_ARENA).addEventListener("timeCheckedError",this.onTimeCheckedError);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_PIRATE_ARENA).addEventListener(IOErrorEvent.IO_ERROR,this.onIoError);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_PIRATE_ARENA).addEventListener(SecurityErrorEvent.SECURITY_ERROR,this.onSecurityError);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_PEAK_KINGFIGHT).addEventListener(Event.CONNECT,this.peakKingFightConnectedHandler);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_PEAK_KINGFIGHT).addEventListener("timeCheckedError",this.onTimeCheckedError);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_PEAK_KINGFIGHT).addEventListener(IOErrorEvent.IO_ERROR,this.onIoError);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_PEAK_KINGFIGHT).addEventListener(SecurityErrorEvent.SECURITY_ERROR,this.onSecurityError);
         BabelTimeSocket.getInstance().regCallback("sc.guildBoss.setGuildBossTime",this.setGuildDefendTimeBack);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SET_GUILD_DEFEND_TIME,this.resetGuildData);
         BabelTimeSocket.getInstance().regCallback("sc.guildDefend.over",this.guildDefendOverHandler);
         this.getOffset();
      }
      
      public function get honourIntegral() : int
      {
         return this._honourIntegral;
      }
      
      public function getItemExchangeTimes(param1:int) : int
      {
         var _loc2_:Object = null;
         for each(_loc2_ in this._exchangeItemArr)
         {
            if(_loc2_.exchangeId == param1)
            {
               return _loc2_.exchangeTimes;
            }
         }
         return 0;
      }
      
      private function getOffset() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_GETOFFSET,this.getOffsetResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GETOFFSET,new SocketCallback(NetConst.CS_GETOFFSET));
      }
      
      private function getOffsetResult(param1:SocketDataEvent) : void
      {
         var _loc5_:Activity = null;
         var _loc6_:XML = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         if(param1.error != "ok")
         {
            throw new Error("get Offset Result error !");
         }
         this._activityList = ActivityManager.getAllActivities();
         var _loc2_:int = int(this._activityList.length);
         var _loc3_:int = int(param1.data);
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc5_ = this._activityList[_loc4_];
            if(_loc5_.type == ActivityType.DAILY && int(_loc5_.action) == ActivityAction.BOSS)
            {
               _loc5_.offSet = int(param1.data) * 1000;
            }
            else if(_loc5_.type == ActivityType.LEITAI)
            {
               _loc5_.offSet = int(param1.data) * 1000;
            }
            else if(_loc5_.type == ActivityType.BATTLE_GROUND)
            {
               if(_loc3_ >= 1800)
               {
                  _loc6_ = XmlManager.getXml("group_battle").group_battle[0];
                  _loc7_ = int(_loc6_.@duration);
                  _loc8_ = int(_loc6_.@restTime);
                  _loc5_.offSet = (_loc7_ * 2 + _loc8_) * 1000;
               }
            }
            else if(_loc5_.type == ActivityType.STRIDE_BATTLE)
            {
               if(_loc5_.surplusOpenTime() != Number.MAX_VALUE)
               {
                  this._strideCountDown = new CountTimer();
                  this._strideCountDown.addEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.onStrideCountComplete);
                  this._strideCountDown.start(int(_loc5_.surplusOpenTime() / 1000));
               }
            }
            else if(_loc5_.type == ActivityType.STRIDE_GUILD_BATTLE)
            {
               if(_loc5_.surplusOpenTime() != Number.MAX_VALUE)
               {
                  this._guildCountDown = new CountTimer();
                  this._guildCountDown.addEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.onStrideCountComplete);
                  this._guildCountDown.start(int(_loc5_.surplusOpenTime() / 1000));
               }
            }
            _loc4_ += 1;
         }
         Environment.offsetTime = int(param1.data) * 1000;
         this.checkLatestActicity();
         sendNotification(NoticeConst.SC_GET_BOSS_OFFSET);
      }
      
      private function onCountDownComplete(param1:Event) : void
      {
         this.checkLatestActicity();
      }
      
      private function checkLatestActicity() : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Boolean = false;
         var _loc5_:Activity = null;
         var _loc1_:Number = Number.MAX_VALUE;
         var _loc4_:Array = ActivityManager.NEED_EFFECT_ACTI;
         if(MainData.getInstance().userData.isCloseBlackShopMC != 0)
         {
            if(MainData.getInstance().blackShopData.highExist == 1 || MainData.getInstance().blackShopData.lowExist == 1)
            {
               sendNotification(NoticeConst.BLACKSHOP_SHOW_EFFECT,true);
            }
         }
         else
         {
            sendNotification(NoticeConst.SHOW_ACTIVITY_EFFECT,false);
         }
         for each(_loc5_ in this._activityList)
         {
            _loc3_ = _loc5_.isActive();
            if(_loc5_.type == 0 && int(_loc5_.action) == ActivityAction.BOSS)
            {
               if(_loc3_)
               {
                  _loc2_ = _loc5_.surplusTime() * 1000;
                  sendNotification(NoticeConst.CS_BOSS_CANTERCHECK,_loc5_.actionID);
               }
               else
               {
                  _loc2_ = _loc5_.surplusOpenTime();
               }
            }
            if(_loc5_.type == ActivityType.STRIDE_BOAT_BATTLE)
            {
               if(BoatChallengeActi(_loc5_).isShowEffect())
               {
                  _loc2_ = (_loc5_ as BoatChallengeActi).surplusFlickerTime() * 1000;
                  sendNotification(NoticeConst.SHOW_ACTIVITY_EFFECT,true);
               }
               else
               {
                  _loc2_ = (_loc5_ as BoatChallengeActi).surplusFickerOpenTime();
               }
            }
            if(_loc4_.indexOf(_loc5_.type) != -1)
            {
               if(_loc3_)
               {
                  _loc2_ = _loc5_.surplusTime() * 1000;
                  sendNotification(NoticeConst.SHOW_ACTIVITY_EFFECT,true);
               }
               else
               {
                  _loc2_ = _loc5_.surplusOpenTime();
               }
            }
            if(_loc2_ < _loc1_)
            {
               _loc1_ = _loc2_;
            }
         }
         if(_loc1_ != Number.MAX_VALUE && _loc1_ != 0)
         {
            if(!this._activityCountTimer)
            {
               this._activityCountTimer = new CountTimer();
               this._activityCountTimer.addEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.onCountDownComplete);
            }
            this._activityCountTimer.start(int(_loc1_ / 1000));
         }
         else if(this._activityCountTimer)
         {
            this._activityCountTimer.stop();
            this._activityCountTimer = null;
         }
      }
      
      private function onStrideCountComplete(param1:Event) : void
      {
         if(param1.target == this._guildCountDown)
         {
            ++MainData.getInstance().guildChallengeData.id;
            this._guildCountDown = null;
         }
         else if(param1.target == this._strideCountDown)
         {
            ++MainData.getInstance().serviceChallengeData.id;
            this._strideCountDown = null;
         }
         this.checkLatestActicity();
      }
      
      public function setBossBot(param1:int, param2:Boolean, param3:Boolean) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_SETBOSSBOT,this.setBossBotResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SETBOSSBOT,new SocketCallback(NetConst.CS_SETBOSSBOT,[param1]),param1,param2,int(param3));
      }
      
      private function setBossBotResult(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            throw new Error("set Boss Bot Result error !");
         }
         if(param1.data)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("activity.18"),
               "textFormat":TextFormatLib.format_0x00FF00_16px_bold,
               "runTime":2
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("activity.19"),
               "textFormat":TextFormatLib.format_0xFF0000_14px,
               "runTime":2
            });
         }
         this.getBossBot(int(param1.callbackParames[0]));
      }
      
      public function unsetBossBot(param1:int, param2:Boolean, param3:Boolean, param4:Boolean) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_UNSETBOSSBOT,this.unsetBossBotResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_UNSETBOSSBOT,new SocketCallback(NetConst.CS_UNSETBOSSBOT,[param1,param2,param3,param4]),param1);
      }
      
      private function unsetBossBotResult(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            throw new Error("unset Boss Bot Result error !");
         }
         if(param1.data)
         {
            if(Boolean(param1.callbackParames[1]))
            {
               this.setBossBot(int(param1.callbackParames[0]),Boolean(param1.callbackParames[2]),Boolean(int(param1.callbackParames[3])));
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("activity.22"),
                  "textFormat":TextFormatLib.format_0x00FF00_16px_bold,
                  "runTime":2
               });
               this.getBossBot(int(param1.callbackParames[0]));
            }
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("activity.19"),
               "textFormat":TextFormatLib.format_0xFF0000_14px,
               "runTime":2
            });
            this.getBossBot(int(param1.callbackParames[0]));
         }
      }
      
      public function getBossBot(param1:int, param2:String = "activityPanel") : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_GETBOSSBOT,this.getBossBotResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GETBOSSBOT,new SocketCallback(NetConst.CS_GETBOSSBOT,[param1,param2]),param1);
      }
      
      private function getBossBotResult(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            throw new Error("get Boss Bot Result error !");
         }
         param1.data.bossId = param1.callbackParames[0];
         if(param1.callbackParames[1] == "activityLatest")
         {
            sendNotification(NoticeConst.SC_GET_BOSS_BOT,param1.data);
         }
         else
         {
            sendNotification(NoticeConst.SC_SETBOSSBOT,param1.data);
         }
      }
      
      public function getBattleFightBot(param1:String = "activityPanel", param2:Boolean = false) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GET_BATTLE_FIGHT_AUTOINFO,this.reGetBattleFightBot);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_BATTLE_FIGHT_AUTOINFO,new SocketCallback(NetConst.RE_GET_BATTLE_FIGHT_AUTOINFO,[param1,param2]));
      }
      
      private function reGetBattleFightBot(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            throw new Error("get Boss Bot Result error !");
         }
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GET_BATTLE_FIGHT_AUTOINFO,this.reGetBattleFightBot);
         var _loc2_:Boolean = Boolean((param1.callbackParames as Array)[1]);
         if(param1.callbackParames[0] == "activityLatest")
         {
            if(param1.data.isAuto == 1)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("activity.13"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            sendNotification(LatestActivityModule.ENTER_PIRATE_BATTLE);
         }
         else
         {
            sendNotification(NoticeConst.SC_TOGET_BATTLEFIGHT_INFO,{
               "curdata":param1.data,
               "boo":_loc2_
            });
         }
      }
      
      public function setBattleFight(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BATTLE_FIGHT_SETAUTO,this.reSetBattleFight);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BATTLE_FIGHT_SETAUTO,new SocketCallback(NetConst.RE_BATTLE_FIGHT_SETAUTO,[param1]),param1);
      }
      
      private function reSetBattleFight(param1:SocketDataEvent) : void
      {
         var _loc3_:String = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BATTLE_FIGHT_SETAUTO,this.reSetBattleFight);
         var _loc2_:int = int(param1.callbackParames[0]);
         if(param1.data)
         {
            _loc3_ = Globalization.getString("battleFight.2");
            if(_loc2_ == 0)
            {
               _loc3_ = Globalization.getString("battleFight.3");
            }
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc3_,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            sendNotification(NoticeConst.SC_SET_BATTLEFIGHT_AUTO,param1.data);
         }
         this.getBattleFightBot();
      }
      
      private function onIoError(param1:IOErrorEvent) : void
      {
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("activity.36"),
            "textFormat":TextFormatLib.format_0xFF0000_14px
         });
      }
      
      private function onTimeCheckedError(param1:Event) : void
      {
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("activity.36"),
            "textFormat":TextFormatLib.format_0xFF0000_14px
         });
      }
      
      private function onSecurityError(param1:SecurityErrorEvent) : void
      {
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("activity.36"),
            "textFormat":TextFormatLib.format_0xFF0000_14px
         });
      }
      
      public function enterHonourShop() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ENTER_HONOUR_SHOP,this.getHonourResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ENTER_HONOUR_SHOP,new SocketCallback(NetConst.RE_ENTER_HONOUR_SHOP));
      }
      
      private function getHonourResult(param1:SocketDataEvent) : void
      {
         var _loc3_:* = undefined;
         var _loc4_:Boolean = false;
         var _loc5_:Object = null;
         var _loc6_:Object = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ENTER_HONOUR_SHOP,this.getHonourResult);
         this._honourIntegral = int(param1.data.honourpoint);
         var _loc2_:Object = param1.data.exiteminfo;
         for(_loc3_ in _loc2_)
         {
            _loc4_ = false;
            for each(_loc5_ in this._exchangeItemArr)
            {
               if(_loc5_.exchangeId == _loc3_)
               {
                  _loc5_.exchangeTimes = _loc2_[_loc3_];
                  _loc4_ = true;
                  break;
               }
            }
            if(!_loc4_)
            {
               _loc6_ = {};
               _loc6_.exchangeId = _loc3_;
               _loc6_.exchangeTimes = _loc2_[_loc3_];
               this._exchangeItemArr.push(_loc6_);
            }
         }
         sendNotification(NoticeConst.SC_ENTER_HONOUR_SHOP);
      }
      
      public function exchangeHonourItem(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_HONOUR_SHOP_EXCHANGE,this.exchangeItemResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_HONOUR_SHOP_EXCHANGE,new SocketCallback(NetConst.RE_HONOUR_SHOP_EXCHANGE,[param1.exchangeId,param1.tempId,param1.itemPoint,param1.integral,param1.getNum]),param1.exchangeId,param1.exchangeNum);
      }
      
      private function exchangeItemResult(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Point = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:Point = null;
         var _loc8_:Object = null;
         var _loc9_:* = undefined;
         var _loc10_:IBasicInterface = null;
         var _loc11_:String = null;
         var _loc12_:uint = 0;
         var _loc13_:String = null;
         var _loc14_:Object = null;
         var _loc15_:Object = null;
         var _loc16_:game.items.framework.items.Item = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_HONOUR_SHOP_EXCHANGE,this.exchangeItemResult);
         if(param1.data.ret == "ok")
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = int(param1.callbackParames[1]);
            _loc4_ = param1.callbackParames[2];
            _loc5_ = int(param1.callbackParames[3]);
            _loc6_ = int(param1.callbackParames[4]);
            _loc7_ = BottomCapabilityMediator(facade.retrieveMediator(BottomCapabilityMediator.NAME)).getBagPoint();
            _loc8_ = param1.data.items;
            for(_loc9_ in _loc8_)
            {
               _loc16_ = ItemFactory.creatItem(_loc8_[_loc9_]);
               MainData.getInstance().bagData.setGridItem(_loc9_,_loc16_);
            }
            this._honourIntegral -= _loc5_;
            sendNotification(NoticeConst.ITEM_EFFECT_CHIP,{
               "itemInfo":[{
                  "tempId":_loc3_,
                  "point":_loc4_
               }],
               "bagPoint":_loc7_
            });
            _loc10_ = ItemManager.getInstance().getItemTemplate(_loc3_.toString());
            _loc11_ = _loc10_.name;
            _loc12_ = ItemQualityInfo.getQualityColor(_loc10_.quality);
            _loc13_ = MessageReceive.parseColor(_loc12_);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("activity.31"),_loc11_,_loc13_,_loc6_),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            for each(_loc15_ in this._exchangeItemArr)
            {
               if(_loc15_.exchangeId == _loc2_)
               {
                  _loc14_ = _loc15_;
                  break;
               }
            }
            if(_loc14_)
            {
               ++_loc14_.exchangeTimes;
            }
            else
            {
               _loc14_ = {};
               _loc14_.exchangeId = _loc2_;
               _loc14_.exchangeTimes = 1;
               this._exchangeItemArr.push(_loc14_);
            }
            sendNotification(NoticeConst.SC_HONOUR_SHOP_EXCHANGE,_loc2_);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("explore.39"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      public function checkCardLogin() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ACTIVITY_CARD_LOGIN,this.getCardCheckLoginBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ACTIVITY_CARD_LOGIN,new SocketCallback(NetConst.RE_ACTIVITY_CARD_LOGIN));
      }
      
      private function getCardCheckLoginBack(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ACTIVITY_CARD_LOGIN,this.getCardCheckLoginBack);
         var _loc2_:Object = param1.data;
         if(_loc2_.success)
         {
            this._cardHost = String(_loc2_.serverip);
            this._cardPort = int(_loc2_.serverport);
            this._cardToken = String(_loc2_.token);
            this._uid = int(_loc2_.uid);
            this._groupID = String(_loc2_.groupid);
            this._db = String(_loc2_.db);
            BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).close();
            BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).connect(this._cardHost,this._cardPort);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("card.70"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      private function cardSocketConnectedHandler(param1:Event) : void
      {
         var event:Event = param1;
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).useEncrypt = true;
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).onCloseCallback = function():void
         {
            trace("card socket colsed");
         };
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).regCallback(NetConst.RE_LOGIN_CARD_SERVER,this.cardLoginBack);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).sendMessage(NetConst.CS_LOGIN_CARD_SERVER,new SocketCallback(NetConst.RE_LOGIN_CARD_SERVER),this._uid,this._groupID,this._db,this._cardToken,MainData.getInstance().userData.uname);
      }
      
      private function cardLoginBack(param1:SocketDataEvent) : void
      {
         var _loc3_:Number = NaN;
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).removeCallback(NetConst.RE_LOGIN_CARD_SERVER,this.cardLoginBack);
         var _loc2_:Object = param1.data;
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).useEncrypt = false;
         if(_loc2_.success)
         {
            CardManager.getInstance().myself.bankGold = _loc2_.gold;
            CardManager.getInstance().myself.bankChip = _loc2_.island_val;
            CardManager.getInstance().frostGold = _loc2_.freeze_gold;
            CardManager.getInstance().frostChip = _loc2_.freeze_island_val;
            CardManager.getInstance().myself.uuid = _loc2_.uuid;
            CardManager.getInstance().played = int(_loc2_.count);
            _loc3_ = _loc2_.freeze_cd - TimeManager.getInstance().getTime() / 1000;
            CardManager.getInstance().frostTime = _loc3_;
            CardManager.getInstance().withdraw_island_val = int(_loc2_.withdraw_island_val);
            CardManager.getInstance().withdraw_gold = int(_loc2_.withdraw_gold);
            CardManager.getInstance().max_withdraw_island_val = int(_loc2_.max_withdraw_island_val);
            CardManager.getInstance().max_withdraw_gold = int(_loc2_.max_withdraw_gold);
            CardManager.getInstance().cangetreward = _loc2_.cangetreward == 1 ? true : false;
            Core.cardServer = _loc2_.pokerserverid;
            BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).sendMessage(NetConst.SC_CARD_AFTERLOGIN,new SocketCallback(NetConst.SC_CARD_AFTERLOGIN));
            BabelTimeSocket.getInstance().regCallback(NetConst.RE_ENTER_SHOP_EXCHANGE,this.getKongBellyResult);
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ENTER_SHOP_EXCHANGE,new SocketCallback(NetConst.RE_ENTER_SHOP_EXCHANGE,["cardshop"]),"cardshop");
            GameScene.enterScene(GameScene.CARD);
            AppFacade.instance.sendNotification(NoticeConst.ENTER_CARD_HORN);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("card.70"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      private function getKongBellyResult(param1:SocketDataEvent) : void
      {
         CardManager.getInstance().unbindChip = int(param1.data.unbindPoint);
      }
      
      public function saveBossLineUp(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BOSS_LINEUP,this.saveBossLineUpResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BOSS_LINEUP,new SocketCallback(NetConst.RE_BOSS_LINEUP),param1);
      }
      
      private function saveBossLineUpResult(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            throw new Error("set Boss LineUp Result error !");
         }
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("saveBossLineUp.1"),
            "textFormat":TextFormatLib.format_0x00FF00_16px_bold,
            "runTime":2
         });
         sendNotification(NoticeConst.SAVE_BOSS_LINEUP_SUC);
      }
      
      public function checkBoatChallengeLogin() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ACTIVITY_BOAT_LOGIN,this.getBoatCheckLoginBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ACTIVITY_BOAT_LOGIN,new SocketCallback(NetConst.RE_ACTIVITY_BOAT_LOGIN));
      }
      
      private function getBoatCheckLoginBack(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ACTIVITY_BOAT_LOGIN,this.getBoatCheckLoginBack);
         var _loc2_:Object = param1.data;
         if(_loc2_.success)
         {
            this._boatSocketData.host = String(_loc2_.serverip);
            this._boatSocketData.port = int(_loc2_.serverport);
            this._boatSocketData.token = String(_loc2_.token);
            this._boatSocketData.uid = int(_loc2_.uid);
            this._boatSocketData.groupId = String(_loc2_.groupid);
            this._boatSocketData.db = String(_loc2_.db);
            BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_BOAT_CHALLENGE).close();
            BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_BOAT_CHALLENGE).connect(this._boatSocketData.host,this._boatSocketData.port);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("card.70"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      private function boatSocketConnectedHandler(param1:Event) : void
      {
         var event:Event = param1;
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_BOAT_CHALLENGE).useEncrypt = true;
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_BOAT_CHALLENGE).onCloseCallback = function():void
         {
            trace("boat socket colsed");
         };
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_BOAT_CHALLENGE).regCallback(NetConst.RE_LOGIN_BOAT_SERVER,this.boatLoginBack);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_BOAT_CHALLENGE).sendMessage(NetConst.CS_LOGIN_BOAT_SERVER,new SocketCallback(NetConst.RE_LOGIN_BOAT_SERVER),this._boatSocketData.uid,this._boatSocketData.groupId,this._boatSocketData.db,this._boatSocketData.token);
      }
      
      private function boatLoginBack(param1:SocketDataEvent) : void
      {
         if(param1.data.success)
         {
            BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_BOAT_CHALLENGE).regCallback(NetConst.RE_AFTER_LOGIN_BOAT_SERVER,this._boatAfterLogin);
            BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_BOAT_CHALLENGE).sendMessage(NetConst.CS_AFTER_LOGIN_BOAT_SERVER,new SocketCallback(NetConst.RE_AFTER_LOGIN_BOAT_SERVER));
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("activity.36"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      private function _boatAfterLogin(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_BOAT_CHALLENGE).removeCallback(NetConst.RE_AFTER_LOGIN_BOAT_SERVER,this._boatEnter);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_BOAT_CHALLENGE).regCallback(NetConst.RE_WORLD_BOAT_ENTER,this._boatEnter);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_BOAT_CHALLENGE).sendMessage(NetConst.CS_WORLD_BOAT_ENTER,new SocketCallback(NetConst.RE_WORLD_BOAT_ENTER));
      }
      
      private function _boatEnter(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_BOAT_CHALLENGE).removeCallback(NetConst.RE_WORLD_BOAT_ENTER,this._boatEnter);
         if(param1.data.ret == "ok")
         {
            GameScene.enterScene(GameScene.CROSS_SERVER_SHIP_FIGHT_MODULE);
         }
         else if(param1.data.ret == "full")
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("crossservershipfightmodule.20"),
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
      
      public function get boatSocketData() : ActivitySocketData
      {
         return this._boatSocketData;
      }
      
      private function setGuildDefendTimeBack(param1:SocketDataEvent) : void
      {
         if(param1.data == "ok")
         {
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GUILD_GETGUILDANDMEMBERINFO,new SocketCallback(NetConst.RE_SET_GUILD_DEFEND_TIME));
         }
      }
      
      private function resetGuildData(param1:SocketDataEvent) : void
      {
         if(param1.error == "ok")
         {
            MainData.getInstance().guildData.updateData(param1.data);
            sendNotification(NoticeConst.SET_GUILD_DEFEND_TIME);
         }
      }
      
      private function guildDefendOverHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:ModuleParams = null;
         var _loc3_:Array = null;
         var _loc4_:Array = null;
         if(param1.error == "ok")
         {
            _loc2_ = new ModuleParams(ModuleName.GUILD_DEFEND_OVER_MODULE);
            _loc2_.isCenter = true;
            _loc2_.data = param1.data;
            sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
            if(GameScene.getCurrentScene() == GameScene.CLUB)
            {
               _loc4_ = [ModuleName.module_TopSpecialButtonModule,ModuleName.module_TaskTrack];
               ModuleUtil.openModules(_loc4_);
            }
            _loc3_ = [ModuleName.GUILD_DEFEND_CD_MODULE,ModuleName.GUILD_DEFEND_RANK_MODULE];
            ModuleUtil.closeModules(_loc3_);
            sendNotification(NoticeConst.SC_GUILD_DEFEND_END);
         }
      }
      
      public function checkPirateArenaLogin() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_CHECK_PIRATE_ARENA,new SocketCallback(NetConst.RE_CHECK_PIRATE_ARENA));
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_CHECK_PIRATE_ARENA,this.getPirateArenaInfoBack);
      }
      
      private function getPirateArenaInfoBack(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:Date = null;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:String = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_CHECK_PIRATE_ARENA,this.getPirateArenaInfoBack);
         if(param1.data.ret == "ok")
         {
            _loc2_ = param1.data;
            if(!this._pirateArenaSocketData)
            {
               this._pirateArenaSocketData = new ActivitySocketData();
            }
            this._pirateArenaSocketData.host = String(_loc2_.serverip);
            this._pirateArenaSocketData.port = int(_loc2_.serverport);
            this._pirateArenaSocketData.token = String(_loc2_.token);
            this._pirateArenaSocketData.uid = int(_loc2_.uid);
            this._pirateArenaSocketData.groupId = String(_loc2_.groupid);
            this._pirateArenaSocketData.db = String(_loc2_.db);
            BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_PIRATE_ARENA).close();
            BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_PIRATE_ARENA).connect(this._pirateArenaSocketData.host,this._pirateArenaSocketData.port);
         }
         else if(param1.data.ret == "full")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("activity.116"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
         else if(param1.data.ret == "cd")
         {
            _loc3_ = TimeManager.setTimezoneOffset(param1.data.data * 1000);
            _loc4_ = TimeManager.getInstance().getTime();
            _loc5_ = _loc3_.time - _loc4_;
            _loc6_ = CountTimer.formatTime(int(_loc5_ / 1000),CountTimer.showType_minutes_seconds);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("activity.117"),_loc6_),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
         else if(param1.data.ret == "findRoom")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("activity.141"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("activity.36"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      private function pirateArenaSocketConnectedHandler(param1:Event) : void
      {
         var event:Event = param1;
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_PIRATE_ARENA).useEncrypt = true;
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_PIRATE_ARENA).onCloseCallback = function():void
         {
            trace("pirateArena socket colsed");
         };
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_PIRATE_ARENA).regCallback(NetConst.RE_LOGIN_PIRATE_ARENA_SERVER,this.pirateArenaLoginBack);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_PIRATE_ARENA).sendMessage(NetConst.CS_LOGIN_PIRATE_ARENA_SERVER,new SocketCallback(NetConst.RE_LOGIN_PIRATE_ARENA_SERVER),this._pirateArenaSocketData.uid,this._pirateArenaSocketData.groupId,this._pirateArenaSocketData.db,this._pirateArenaSocketData.token);
      }
      
      private function pirateArenaLoginBack(param1:SocketDataEvent) : void
      {
         if(param1.data.success)
         {
            PirateArenaManager.instance.pirateArenaUid = param1.data.uuid;
            BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_PIRATE_ARENA).regCallback(NetConst.RE_AFTER_LOGIN_PIRATE_ARENA_SERVER,this.pirateArenaAfterLogin);
            BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_PIRATE_ARENA).sendMessage(NetConst.CS_AFTER_LOGIN_PIRATE_ARENA_SERVER,new SocketCallback(NetConst.RE_AFTER_LOGIN_PIRATE_ARENA_SERVER));
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("activity.36"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      private function pirateArenaAfterLogin(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_PIRATE_ARENA).removeCallback(NetConst.RE_AFTER_LOGIN_PIRATE_ARENA_SERVER,this.pirateArenaAfterLogin);
         sendNotification(NoticeConst.CHECK_ENTER_PIRATE_ARENA);
      }
      
      public function checkPeakKingFightLogin() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PEAKKING_CHECK_CHATLOGIN,this.getPeakKingFightCheckLoginBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PEAKKING_CHECK_CHATLOGIN,new SocketCallback(NetConst.RE_PEAKKING_CHECK_CHATLOGIN));
      }
      
      private function getPeakKingFightCheckLoginBack(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PEAKKING_CHECK_CHATLOGIN,this.getPeakKingFightCheckLoginBack);
         var _loc2_:Object = param1.data;
         if(_loc2_.success)
         {
            this._peakHost = String(_loc2_.serverip);
            this._peakPort = int(_loc2_.serverport);
            this._peakToken = String(_loc2_.token);
            this._peakuid = int(_loc2_.uuid);
            this._peakdb = String(_loc2_.db);
            BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_PEAK_KINGFIGHT).close();
            BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_PEAK_KINGFIGHT).connect(this._peakHost,this._peakPort);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("card.70"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      private function peakKingFightConnectedHandler(param1:Event) : void
      {
         var event:Event = param1;
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_PEAK_KINGFIGHT).useEncrypt = true;
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_PEAK_KINGFIGHT).onCloseCallback = function():void
         {
            trace("peakKing socket colsed");
         };
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_PEAK_KINGFIGHT).regCallback(NetConst.RE_LOGIN_PEAKKING_SERVER,this.peakKingLoginBack);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_PEAK_KINGFIGHT).sendMessage(NetConst.CS_LOGIN_PEAKKING_SERVER,new SocketCallback(NetConst.RE_LOGIN_PEAKKING_SERVER),this._peakuid,this._peakdb,this._peakToken);
      }
      
      private function peakKingLoginBack(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_PEAK_KINGFIGHT).removeCallback(NetConst.RE_LOGIN_PEAKKING_SERVER,this.peakKingLoginBack);
         var _loc2_:Object = param1.data;
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_PEAK_KINGFIGHT).useEncrypt = false;
         if(_loc2_.success)
         {
            BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_PEAK_KINGFIGHT).sendMessage(NetConst.CS_PEAKKING_SERVER_AFTERLOGIN,new SocketCallback(NetConst.CS_PEAKKING_SERVER_AFTERLOGIN));
            GameScene.enterScene(GameScene.KINGPEAKMAINSENCE);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("copy.26"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
   }
}

