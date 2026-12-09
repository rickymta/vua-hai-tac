package game.modules
{
   import flash.events.Event;
   import flash.utils.Dictionary;
   import game.data.MainData;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.utils.CountTimer;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   import util.StringToDate;
   import util.time.TimeManager;
   
   public class CommonProxy extends Proxy
   {
      
      public static const NAME:String = "game.modules.CommonProxy";
      
      private var _userConfigDic:Dictionary;
      
      private var _obtCountTimer:CountTimer;
      
      private var _blackShopTimer:CountTimer;
      
      public var guildWarData:Object;
      
      public function CommonProxy(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_USER_GETNEWTITLE,this.getTitleHandler);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_TEAM_CHALLENGE_EXIT,this.chExitHandler);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BLACK_MARKET_TRIGGER,this.showBlackShopHandler);
         this._userConfigDic = new Dictionary();
         this._obtCountTimer = new CountTimer();
         this._obtCountTimer.addEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.onCountComplete);
         this.checkLatelyObtActi();
         this._blackShopTimer = new CountTimer();
         this._blackShopTimer.addEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.onBlackShopComplete);
      }
      
      private function chExitHandler(param1:SocketDataEvent) : void
      {
         MainData.getInstance().teamChallengeData.isJoin = false;
      }
      
      private function onCountComplete(param1:Event) : void
      {
         sendNotification(NoticeConst.OBT_ACTIVITY_EFFECT);
         this.checkLatelyObtActi();
      }
      
      private function getTitleHandler(param1:SocketDataEvent) : void
      {
         MainData.getInstance().titeList.addNewTitle(param1.data.ret);
         sendNotification(NoticeConst.SC_TITLEINFO_FRESH);
      }
      
      private function showBlackShopHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:String = null;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:* = undefined;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         if(param1.error == "ok")
         {
            MainData.getInstance().userData.openBlackShopId = param1.data.BM_buy_type;
            MainData.getInstance().userData.isCloseBlackShopMC = param1.data.setting;
            _loc2_ = new Object();
            _loc2_.channel = 2;
            _loc2_.sender_uid = 0;
            _loc2_.sender_uname = "";
            _loc2_.sender_utid = 0;
            _loc2_.sender_utype = 0;
            _loc2_.showFace = 0;
            for(_loc3_ in param1.data)
            {
               if(_loc3_ == "1")
               {
                  _loc2_.sender_utype = TimeManager.getInstance().getTime();
                  _loc2_.message_text = Globalization.getString("blackShop.30");
                  sendNotification(NoticeConst.BLACK_SHOP_SHOW_MSG,_loc2_);
               }
               else if(_loc3_ == "2")
               {
                  _loc2_.sender_utype = TimeManager.getInstance().getTime();
                  _loc2_.message_text = Globalization.getString("blackShop.31");
                  sendNotification(NoticeConst.BLACK_SHOP_SHOW_MSG,_loc2_);
               }
            }
            if(MainData.getInstance().userData.openBlackShopId != 0)
            {
               sendNotification(NoticeConst.BLACKSHOP_SHOW_EFFECT,true);
            }
            else
            {
               _loc4_ = TimeManager.getInstance().getTime();
               _loc5_ = 2;
               for(_loc6_ in param1.data)
               {
                  if(param1.data[_loc6_].hasOwnProperty("disappear_time"))
                  {
                     _loc7_ = Number(param1.data[_loc6_].disappear_time * 1000);
                  }
               }
               if(_loc7_ - _loc4_ > _loc5_)
               {
                  _loc8_ = Math.ceil(_loc7_ - _loc4_) / 1000;
                  this._blackShopTimer.start(_loc8_);
                  sendNotification(NoticeConst.BLACKSHOP_SHOW_EFFECT,true);
               }
               else
               {
                  sendNotification(NoticeConst.BLACKSHOP_SHOW_EFFECT,false);
               }
            }
         }
      }
      
      private function onBlackShopComplete(param1:Event) : void
      {
         if(MainData.getInstance().userData.isCloseBlackShopMC == 0)
         {
            sendNotification(NoticeConst.BLACKSHOP_SHOW_EFFECT,false);
         }
         else if(MainData.getInstance().userData.openBlackShopId == 0)
         {
            sendNotification(NoticeConst.BLACKSHOP_SHOW_EFFECT,false);
         }
         else
         {
            sendNotification(NoticeConst.BLACKSHOP_SHOW_EFFECT,true);
         }
      }
      
      public function getUserConfig() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GET_USER_CONFIG_SAVEINFO,this.onGetSaveInfoHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_USER_CONFIG_SAVEINFO,new SocketCallback(NetConst.RE_GET_USER_CONFIG_SAVEINFO));
      }
      
      private function onGetSaveInfoHandler(param1:SocketDataEvent) : void
      {
         var _loc3_:* = undefined;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GET_USER_CONFIG_SAVEINFO,this.onGetSaveInfoHandler);
         var _loc2_:Object = param1.data;
         for(_loc3_ in _loc2_)
         {
            this._userConfigDic[_loc3_] = _loc2_[_loc3_];
         }
      }
      
      public function saveUserConfig(param1:*, param2:*, param3:*, param4:*) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SET_USER_CONFIG_SAVEINFO,this.onSaveInfoHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SET_USER_CONFIG_SAVEINFO,new SocketCallback(NetConst.RE_SET_USER_CONFIG_SAVEINFO,[param1,param2,param3,param4]),param1,param2);
      }
      
      private function onSaveInfoHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SET_USER_CONFIG_SAVEINFO,this.onSaveInfoHandler);
         if(param1.data != "ok")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("explore.69")});
            return;
         }
         var _loc2_:* = param1.callbackParames[0];
         var _loc3_:* = param1.callbackParames[1];
         var _loc4_:* = param1.callbackParames[2];
         var _loc5_:* = param1.callbackParames[3];
         this._userConfigDic[_loc2_] = _loc3_;
         sendNotification(NoticeConst.SC_SET_CONFIG_SAVEINFO,_loc2_);
         if(_loc2_ != "autoSplitItem")
         {
            if(_loc4_)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("explore.72")});
            }
            else if(!_loc5_)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("explore.72")});
            }
         }
      }
      
      public function get userConfigDic() : Dictionary
      {
         return this._userConfigDic;
      }
      
      public function getGuildFightResults(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_MYGUILDWAR_GETFIGHTRESULT,this.getFightResultHnadler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_MYGUILDWAR_GETFIGHTRESULT,new SocketCallback(NetConst.CS_MYGUILDWAR_GETFIGHTRESULT),param1);
      }
      
      private function getFightResultHnadler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_MYGUILDWAR_GETFIGHTRESULT,this.getFightResultHnadler);
         this.guildWarData = param1.data;
         this.guildWarData.order = this.guildWarData.index;
         sendNotification(NoticeConst.SC_GUILDSERVICEWAR_GETGUILDWARINFO,param1.data);
      }
      
      public function getTipsInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_EXIT_TIPS,this._reExitTipsInfo);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_EXIT_TIPS,new SocketCallback(NetConst.RE_EXIT_TIPS));
      }
      
      private function _reExitTipsInfo(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_REWARD_GET_HOLIDAYS_INFO,this._reExitTipsInfo);
         if(param1.error == "ok")
         {
            _loc2_ = param1.data;
            MainData.getInstance().exitTipsData.allBlueCount = _loc2_.allblue;
            MainData.getInstance().exitTipsData.arenaCount = _loc2_.arena;
            MainData.getInstance().exitTipsData.boatCount = _loc2_.boatCount;
            MainData.getInstance().exitTipsData.cookCount = _loc2_.cook;
            MainData.getInstance().exitTipsData.eliteCount = _loc2_.elite;
            MainData.getInstance().exitTipsData.gemmaxtixCount = _loc2_.gemmaxtix;
            MainData.getInstance().exitTipsData.impelCount = _loc2_.impel;
            MainData.getInstance().exitTipsData.orderCount = _loc2_.oder;
            MainData.getInstance().exitTipsData.smeltCount = _loc2_.smelt;
            MainData.getInstance().exitTipsData.soulCount = _loc2_.soul;
            MainData.getInstance().exitTipsData.talkCount = _loc2_.talk;
            MainData.getInstance().exitTipsData.treasureCount = _loc2_.treasure;
            MainData.getInstance().exitTipsData.vassalCount = _loc2_.vassal;
            MainData.getInstance().exitTipsData.addStr();
         }
         else
         {
            trace("ExitTips Data Error!");
         }
      }
      
      public function updataFashionRoom() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_FASHION_ROOM,this.dressRoomHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_FASHION_ROOM,new SocketCallback(NetConst.RE_FASHION_ROOM));
      }
      
      private function dressRoomHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:* = undefined;
         var _loc6_:Object = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_FASHION_ROOM,this.dressRoomHandler);
         if(param1.error == "ok")
         {
            _loc2_ = param1.data;
            _loc3_ = [];
            for(_loc5_ in _loc2_.info)
            {
               _loc6_ = new Object();
               _loc6_.id = _loc5_;
               _loc3_.push(_loc6_);
            }
            _loc4_ = int(_loc3_.length);
            if(_loc4_ > MainData.getInstance().fashionRoomData.fashionNum)
            {
               MainData.getInstance().fashionRoomData.fashionNum = _loc4_;
               MainData.getInstance().fashionRoomData.upDataValue(_loc4_);
               sendNotification(NoticeConst.UPDATA_FASHIONROOM_FORCE);
            }
         }
         else
         {
            trace("FashionRoomSocketBackError!");
         }
      }
      
      public function updataPetRoom() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GET_PETROOM_INFO,this.petRoomHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_PETROOM_INFO,new SocketCallback(NetConst.RE_GET_PETROOM_INFO));
      }
      
      private function petRoomHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GET_PETROOM_INFO,this.petRoomHandler);
         if(param1.error == "ok")
         {
            _loc2_ = param1.data;
            _loc3_ = [];
            _loc3_ = _loc2_.ids;
            _loc4_ = int(_loc3_.length);
            if(_loc4_ > MainData.getInstance().petRoomData.petNum)
            {
               MainData.getInstance().petRoomData.petNum = _loc4_;
               MainData.getInstance().petRoomData.upDataValue(_loc4_);
               sendNotification(NoticeConst.PET_ROOM_FORCE_UPDATA);
            }
         }
         else
         {
            trace("PetRoomSocketBackError!");
         }
      }
      
      private function checkLatelyObtActi() : void
      {
         var _loc6_:XML = null;
         var _loc7_:Array = null;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc1_:XML = XmlManager.getXml("obtActivity");
         var _loc2_:Number = TimeManager.getInstance().getTime();
         var _loc3_:Number = Number.MAX_VALUE;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = false;
         for each(_loc6_ in _loc1_.children())
         {
            _loc7_ = String(_loc6_.@starEnd).split(",");
            _loc8_ = StringToDate.parseTimeStrToDate(_loc7_[0]).time;
            _loc9_ = StringToDate.parseTimeStrToDate(_loc7_[1]).time;
            if(_loc8_ < _loc2_ && _loc2_ < _loc9_)
            {
               if(!_loc4_)
               {
                  _loc4_ = true;
                  sendNotification(NoticeConst.OBT_ACTIVITY_EFFECT);
               }
               if(_loc9_ - _loc2_ < _loc3_)
               {
                  _loc3_ = _loc9_ - _loc2_;
               }
            }
            else if(!_loc4_)
            {
               _loc10_ = StringToDate.parseTimeStrToDate(_loc6_.@showtime).time;
               if(_loc10_ < _loc2_ && _loc2_ < _loc8_)
               {
                  if(!_loc5_)
                  {
                     _loc5_ = true;
                  }
                  if(_loc8_ - _loc2_ < _loc3_)
                  {
                     _loc3_ = _loc8_ - _loc2_;
                  }
               }
               else if(!_loc5_)
               {
                  if(_loc2_ < _loc10_)
                  {
                     if(_loc10_ - _loc2_ < _loc3_)
                     {
                        _loc3_ = _loc10_ - _loc2_;
                     }
                  }
               }
            }
         }
         if(_loc3_ != Number.MAX_VALUE && _loc3_ >= 0)
         {
            this._obtCountTimer.start(Math.ceil(_loc3_ / 1000) + 2);
         }
         else
         {
            this._obtCountTimer.stop();
         }
      }
      
      public function isGetPay() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SECREWARD_ISPAY,this.isGetPayHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SECREWARD_ISPAY,new SocketCallback(NetConst.RE_SECREWARD_ISPAY));
      }
      
      private function isGetPayHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SECREWARD_ISPAY,this.isGetPayHandler);
         sendNotification(NoticeConst.SC_IS_SHOW_SECRECHARGE,int(param1.data.is_getreward) == 1);
      }
   }
}

