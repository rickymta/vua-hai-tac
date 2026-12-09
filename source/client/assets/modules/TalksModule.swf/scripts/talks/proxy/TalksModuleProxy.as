package talks.proxy
{
   import game.data.MainData;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.data.user.UserData;
   import game.items.framework.items.ItemFactory;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import game.xmlParsers.talksEvent.Award;
   import game.xmlParsers.talksEvent.TalkEvent;
   import game.xmlParsers.talksEvent.TalkEventManager;
   import game.xmlParsers.talksEvent.TalkLevelTimes;
   import game.xmlParsers.talksEvent.TalksDataManager;
   import game.xmlParsers.user.VIPManager;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class TalksModuleProxy extends Proxy
   {
      
      public static const NAME:String = "TalksModuleProxy";
      
      public const GOLD:uint = 10;
      
      private var _talksInfoM:TalksInfoModel = null;
      
      private var _count:uint = 0;
      
      private var _autoType:int;
      
      private var _heroIds:Array = [];
      
      public function TalksModuleProxy()
      {
         super(NAME);
         this._talksInfoM = new TalksInfoModel();
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TALKS_START,this.onTalkStartCallback);
      }
      
      public function get autoType() : int
      {
         return this._autoType;
      }
      
      public function set autoType(param1:int) : void
      {
         this._autoType = param1;
      }
      
      public function onTalkStartCallback(param1:SocketDataEvent) : void
      {
         var _loc2_:TalksModuleProxy = facade.retrieveProxy(TalksModuleProxy.NAME) as TalksModuleProxy;
         var _loc3_:Object = param1.data;
         var _loc4_:int = int(param1.callbackParames[0]);
         _loc2_.updateAward(_loc4_);
         var _loc5_:TalkEvent = _loc2_.getTalkEventById(int(_loc3_.id));
         var _loc6_:String = "talk trace ***** :" + int(_loc3_.id) + "|" + _loc4_ + "|" + _loc5_.awards[0].name + "|" + _loc5_.awards[0].value + "|";
         _loc2_.setTalkEventByWinId(_loc4_,int(_loc3_.id));
         _loc2_.updateBagInfo(Array(_loc3_.bagInfo));
         _loc2_.updateTalkTimes();
         facade.sendNotification(NoticeConst.SC_TALKS_START,_loc4_);
      }
      
      public function get talksInfoModel() : TalksInfoModel
      {
         return this._talksInfoM;
      }
      
      public function set heroIds(param1:Array) : void
      {
         this._heroIds = param1;
      }
      
      public function get heroIds() : Array
      {
         return this._heroIds;
      }
      
      public function set talksInfo(param1:Object) : void
      {
         var _loc5_:String = null;
         this._count = 0;
         this._talksInfoM.talkTimes = param1.talk_accumulate + this.talkTotalTimes - param1.talk_times;
         this._talksInfoM.refreshTimes = this.refreshTotalTimes - param1.refresh_times;
         this._talksInfoM.openFreeMode = param1.open_free_mode == 1;
         var _loc2_:TalkEvent = null;
         var _loc3_:TalkUIShowDataModel = null;
         var _loc4_:int = -1;
         for(_loc5_ in param1.va_talks_info.talk_win)
         {
            _loc4_ = int(param1.va_talks_info.talk_win[_loc5_]);
            _loc2_ = this.getTalkEventById(_loc4_);
            _loc3_ = new TalkUIShowDataModel();
            _loc3_.eventName = _loc2_.eventName;
            _loc3_.icoUrl = _loc2_.ico;
            _loc3_.awards = _loc2_.awards;
            _loc3_.talkEventId = _loc4_;
            this._talksInfoM.talkEventMap[_loc5_] = _loc3_;
            ++this._count;
         }
      }
      
      override public function onRemove() : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TALKS_REFRESH,this.handleTalksRefresh);
      }
      
      override public function onRegister() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TALKS_REFRESH,this.handleTalksRefresh);
      }
      
      public function refreshSingleTalk(param1:uint) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TALKS_REFRESH,new SocketCallback(NetConst.RE_TALKS_REFRESH,[param1]),param1);
      }
      
      protected function handleTalksRefresh(param1:SocketDataEvent) : void
      {
         var _loc2_:uint = uint(param1.callbackParames[0]);
         this.setTalkEventByWinId(_loc2_,int(param1.data));
         this.updateUserGold(1);
         sendNotification(NoticeConst.SC_TALKS_REFRESH,_loc2_);
      }
      
      public function getTalkEventIdByWinId(param1:int) : int
      {
         return TalkUIShowDataModel(this._talksInfoM.talkEventMap[param1]).talkEventId;
      }
      
      public function setTalkEventByWinId(param1:int, param2:int) : void
      {
         var _loc3_:TalkUIShowDataModel = TalkUIShowDataModel(this._talksInfoM.talkEventMap[param1]);
         var _loc4_:TalkEvent = this.getTalkEventById(param2);
         _loc3_.talkEventId = param2;
         _loc3_.awards = _loc4_.awards;
         _loc3_.eventName = _loc4_.eventName;
         _loc3_.icoUrl = _loc4_.ico;
      }
      
      public function updateAward(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc2_:TalkUIShowDataModel = TalkUIShowDataModel(this._talksInfoM.talkEventMap[param1]);
         var _loc3_:Object = _loc2_.awards[0];
         var _loc4_:UserData = MainData.getInstance().userData;
         if(_loc4_.available)
         {
            _loc5_ = int(_loc3_.value);
            switch(_loc3_.name)
            {
               case Award.BELLY:
                  _loc4_.belly_num += _loc5_ * MainData.getInstance().groupData.roleModle.level;
                  break;
               case Award.EXPERIENCE:
                  _loc4_.experience_num += _loc5_ * MainData.getInstance().groupData.roleModle.level;
                  break;
               case Award.FATIGUE:
                  if(MainData.getInstance().captainData.available)
                  {
                     MainData.getInstance().captainData.fatigue = MainData.getInstance().captainData.fatigue - _loc3_.value;
                  }
                  break;
               case Award.GOLD:
                  _loc4_.gold_num += _loc5_;
                  break;
               case Award.PRESTIGE:
                  _loc4_.prestige_num += _loc5_;
                  break;
               case Award.SUCCESS:
                  break;
               case Award.HEROID:
                  if(MainData.getInstance().tavernData.available)
                  {
                     MainData.getInstance().tavernData.addHeroID2RecruitList(_loc5_);
                  }
                  this._heroIds.splice(this._heroIds.indexOf(_loc5_),1);
                  sendNotification("delHero");
            }
         }
      }
      
      public function setAllTalkEventId(param1:Array) : void
      {
         var _loc3_:String = null;
         var _loc2_:String = "";
         for(_loc3_ in param1[0])
         {
            this.setTalkEventByWinId(int(_loc3_),param1[0][_loc3_]);
         }
      }
      
      public function getTalkEventById(param1:int) : TalkEvent
      {
         return TalkEventManager.getTalkEvent(param1);
      }
      
      public function get spendGoldRefresh() : int
      {
         return TalksDataManager.getSpendGold();
      }
      
      public function get talkTotalTimes() : uint
      {
         var _loc2_:TalkLevelTimes = null;
         var _loc1_:uint = 0;
         for each(_loc2_ in TalksDataManager.getLevelTimesArr())
         {
            if(MainData.getInstance().groupData.roleModle.level <= _loc2_.level)
            {
               return _loc2_.times;
            }
            _loc1_++;
         }
         return 0;
      }
      
      public function get refreshTotalTimes() : uint
      {
         return VIPManager.instance.getVIPDataByVIP(MainData.getInstance().userData.vip).getTalkRefreshTimes();
      }
      
      public function get count() : uint
      {
         return this._count;
      }
      
      public function updateBagInfo(param1:Array) : void
      {
         var _loc4_:Object = null;
         if(param1[0] is Array)
         {
            return;
         }
         var _loc2_:String = "";
         var _loc3_:Object = null;
         for each(_loc4_ in param1)
         {
            _loc2_ = this.getFirstKey(_loc4_);
            if(MainData.getInstance().bagData.available)
            {
               MainData.getInstance().bagData.setGridItem(int(_loc2_),ItemFactory.creatItem(_loc4_[_loc2_]));
            }
         }
      }
      
      public function updateUserGold(param1:uint) : void
      {
         if(!this.talksInfoModel.openFreeMode)
         {
            if(MainData.getInstance().userData.available)
            {
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - param1 * this.spendGoldRefresh;
            }
         }
      }
      
      public function updateTalkTimes() : void
      {
         --this._talksInfoM.talkTimes;
         if(this._talksInfoM.talkTimes <= 0)
         {
            this._talksInfoM.talkTimes = 0;
         }
      }
      
      private function getFirstKey(param1:Object) : String
      {
         var _loc2_:String = null;
         var _loc3_:int = 0;
         var _loc4_:* = param1;
         for(_loc2_ in _loc4_)
         {
            return _loc2_;
         }
         throw new Error("没有key!");
      }
      
      public function RegCbAndSendMsgGetHeroListCommand() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TALKS_GETHEROLIST,this.CallbackGetHeroListCommand);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TALKS_GETHEROLIST,new SocketCallback(NetConst.RE_TALKS_GETHEROLIST));
      }
      
      private function CallbackGetHeroListCommand(param1:SocketDataEvent) : void
      {
         this.heroIds = param1.data as Array;
         facade.sendNotification(NoticeConst.SC_TALKS_GETHEROLIST,this.heroIds);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TALKS_GETHEROLIST,this.CallbackGetHeroListCommand);
      }
      
      public function RegCbAndSendMsgGetUserTalksInfoCommand() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TALKS_GETUSERTALKSINFO,this.CallbackGetUserTalksInfoCommand);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TALKS_GETUSERTALKSINFO,new SocketCallback(NetConst.RE_TALKS_GETUSERTALKSINFO));
      }
      
      private function CallbackGetUserTalksInfoCommand(param1:SocketDataEvent) : void
      {
         this.talksInfo = param1.data;
         facade.sendNotification(NoticeConst.SC_TALKS_GETUSERTALKSINFO);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TALKS_GETUSERTALKSINFO,this.CallbackGetUserTalksInfoCommand);
      }
      
      public function RegCbAndSendMsgOpenFreeModeCommand() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TALKS_OPENFREEMODE,this.CallbackOpenFreeModeCommand);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TALKS_OPENFREEMODE,new SocketCallback(NetConst.RE_TALKS_OPENFREEMODE));
      }
      
      private function CallbackOpenFreeModeCommand(param1:SocketDataEvent) : void
      {
         this.talksInfoModel.openFreeMode = true;
         facade.sendNotification(NoticeConst.SC_TALKS_OPENFREEMODE);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TALKS_OPENFREEMODE,this.CallbackOpenFreeModeCommand);
      }
      
      public function canBotRefresh(param1:int = -1) : Boolean
      {
         var _loc2_:* = undefined;
         var _loc3_:* = 0;
         var _loc4_:* = undefined;
         if(param1 == -1)
         {
            _loc2_ = this._talksInfoM.talkEventMap;
            _loc3_ = 0;
            if(this.refreshTotalTimes != 0 && this._talksInfoM.refreshTimes < 3)
            {
               return true;
            }
            for each(_loc4_ in _loc2_)
            {
               if(this.winCanBotRefresh(_loc3_++ + 1))
               {
                  return true;
               }
            }
            return false;
         }
         return this.winCanBotRefresh(param1) || this.refreshTotalTimes != 0 && this._talksInfoM.refreshTimes < 1;
      }
      
      private function winCanBotRefresh(param1:int) : Boolean
      {
         return this.conditionHasHero(param1);
      }
      
      private function conditionHasHero(param1:int) : Boolean
      {
         return this.ifRereshGetSth(this._talksInfoM.talkEventMap[param1].awards[0].name);
      }
      
      public function ifRereshGetSth(param1:String) : Boolean
      {
         return this._autoType == 1 && param1 == "heroId" || this._autoType == 2 && param1 == "prestige" || this._autoType == 3 && param1 == "gold";
      }
      
      public function hasNewHero() : Boolean
      {
         var _loc2_:int = 0;
         var _loc3_:* = undefined;
         var _loc1_:* = this._talksInfoM.talkEventMap;
         for(_loc3_ in _loc1_)
         {
            if(_loc1_[_loc3_].awards[0].name == "heroId")
            {
               _loc2_++;
            }
         }
         return _loc2_ >= this.heroIds.length;
      }
      
      public function isFreshOneCloseGoldNotice() : Boolean
      {
         return MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.Node_Talk_FreshOne);
      }
      
      public function isFreshAllCloseGoldNotice() : Boolean
      {
         return MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.Node_Talk_FreshAll);
      }
   }
}

