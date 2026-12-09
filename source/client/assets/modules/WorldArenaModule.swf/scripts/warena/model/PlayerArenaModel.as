package warena.model
{
   import game.Environment;
   import game.clientTrace;
   import game.data.MainData;
   import game.data.battle.BattleModuleParams;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.xmlParsers.user.VIPData;
   import game.xmlParsers.user.VIPManager;
   import mmo.ui.control.PopUpCenter;
   import util.time.TimeManager;
   import warena.arenaConst.ArenaConst;
   import warena.model.history.PlayerArenaChallengeHistoryListModel;
   import warena.util.ObjectPropertyChecker;
   
   public class PlayerArenaModel
   {
      
      private var _uid:uint;
      
      private var _name:String;
      
      private var _level:uint;
      
      private var _popularity:uint;
      
      private var _beili:uint;
      
      private var _gold:uint;
      
      private var _imgFullURL:String;
      
      private var _currentPosition:uint;
      
      private var _maxPostion:uint;
      
      private var _currentWinTime:uint;
      
      private var _maxWinTime:uint;
      
      private var _playNum:int;
      
      private var _coolDownTime:Number;
      
      private var _lastCoolDownTime:Number;
      
      private var _nextRewardTimeLine:Number;
      
      private var _protypedata:Object;
      
      private var _memberList:PlayerChallengeListOfArena;
      
      private var _arenaHistory:PlayerArenaChallengeHistoryListModel;
      
      public var activeStartTime:Number;
      
      public var activeEndTime:Number;
      
      private var _activeRate:int = 1;
      
      private var _leftTime:uint;
      
      private var _canBugNum:int;
      
      private var _hasChallengeTime:uint;
      
      private var _reward_period:uint = 0;
      
      private const BASE_PLAY_TIME:uint = 20;
      
      private const TAG_ID:String = "uid";
      
      private const TAG_POSITION:String = "position";
      
      private const TAG_CHALLENGE_NUM:String = "challenge_num";
      
      private const TAG_LAST_CHALLENGE_TIME:String = "last_challenge_time";
      
      private const TAG_ADDED_CHALLENGE_NUM:String = "added_challenge_num";
      
      private const TAG_CUR_SUC:String = "cur_suc";
      
      private const TAG_HISTORY_MAX_SUC:String = "history_max_suc";
      
      private const TAG_HISTORY_MIN_POSITION:String = "history_min_position";
      
      private const TAG_HISTORY_UPGRADE_CONTINUE:String = "upgrade_continue";
      
      private const TAG_HISTORY_FIGHT_CDTIME:String = "fight_cdtime";
      
      private const TAG_CURRENT_OPPONENTS:String = "opponents";
      
      private const TAG_HISTORY_OPPONENTS:String = "arena_msg";
      
      private const TAG_REWARD_TIME:String = "reward_time";
      
      private const TAG_LAST_DAY:String = "last_day";
      
      private const TAG_ACTIVE_START_DAY:String = "activity_begin_time";
      
      private const TAG_ACTIVE_END_DAY:String = "activety_end_time";
      
      private const TAG_ACTIVE_RATE:String = "active_rate";
      
      private var mustProperties:Array = [this.TAG_ID,this.TAG_REWARD_TIME,this.TAG_POSITION,this.TAG_ADDED_CHALLENGE_NUM,this.TAG_HISTORY_MAX_SUC,this.TAG_HISTORY_MIN_POSITION,this.TAG_CUR_SUC,this.TAG_HISTORY_FIGHT_CDTIME,this.TAG_CURRENT_OPPONENTS];
      
      public function PlayerArenaModel()
      {
         super();
         this._memberList = new PlayerChallengeListOfArena();
      }
      
      public function refreshArenaDataFromServer(param1:Object) : void
      {
         var _loc2_:Array = null;
         var _loc3_:Boolean = Boolean(param1.arena_msg.attack_res);
         var _loc4_:int = int(param1.arena_msg.attack_position);
         var _loc5_:uint = uint(param1.arena_msg.defend_position);
         var _loc6_:* = param1.arena_msg.defend_uid == this._uid;
         if(_loc6_)
         {
            if(_loc3_)
            {
               if(_loc5_ < _loc4_)
               {
                  this._currentPosition = _loc4_;
               }
               if(this.currentWinTime > this.maxWinTime)
               {
                  this.maxWinTime = this.currentWinTime;
               }
               this.currentWinTime = 0;
               _loc2_ = param1.opponents as Array;
               if(Boolean(_loc2_) && _loc2_.length > 0)
               {
                  if(this._memberList == null)
                  {
                     this._memberList = new PlayerChallengeListOfArena();
                  }
                  this._memberList.protypedata = _loc2_;
               }
            }
            else
            {
               ++this.currentWinTime;
               if(this.currentWinTime > this.maxWinTime)
               {
                  this.maxWinTime = this.currentWinTime;
               }
            }
            this._arenaHistory.addHistory(param1.arena_msg);
            return;
         }
         throw new Error("::bug id : 2012-3-14 19:54:52");
      }
      
      public function refershPlayerList(param1:Array) : void
      {
         if(this._memberList == null)
         {
            this._memberList = new PlayerChallengeListOfArena();
         }
         this._memberList.protypedata = param1;
      }
      
      public function refreshBattleResult(param1:Object) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:uint = 0;
         var _loc4_:Item = null;
         var _loc5_:String = param1.atk.appraisal;
         _loc5_ = _loc5_.toUpperCase();
         var _loc6_:String = param1.atk.fightRet;
         var _loc7_:BattleModuleParams = new BattleModuleParams();
         _loc7_.battleString = _loc6_;
         if(MainData.getInstance().groupData.roleModle.level >= Environment.JUMP_BATTLE_ANIMATION_NEED_LEVEL)
         {
            _loc7_.isChallenged = true;
         }
         AppFacade.instance.sendNotification(NoticeConst.ENTER_BATTLE,_loc7_);
         if(_loc5_ != "F" && _loc5_ != "E")
         {
            _loc3_ = uint(param1.arena_msg.defend_position);
            if(this._currentPosition > _loc3_)
            {
               this._currentPosition = _loc3_;
            }
            this.currentWinTime += 1;
            if(this._currentPosition < this.maxPostion)
            {
               this.maxPostion = this._currentPosition;
            }
            if(this.currentWinTime > this.maxWinTime)
            {
               this.maxWinTime = this.currentWinTime;
            }
            if(this._memberList == null)
            {
               this._memberList = new PlayerChallengeListOfArena();
            }
            this._memberList.protypedata = param1[this.TAG_CURRENT_OPPONENTS];
         }
         else
         {
            this.currentWinTime = 0;
         }
         var _loc8_:Number = new Date().timezoneOffset;
         this.lastCoolDownTime = TimeManager.setTimezoneOffset(param1[this.TAG_HISTORY_FIGHT_CDTIME] * 1000).time;
         this.refreshCD();
         MainData.getInstance().userData.worldarena_cdtime = this.lastCoolDownTime / 1000;
         var _loc9_:int = int(param1["experience_num"]);
         if(_loc9_ > 0)
         {
            MainData.getInstance().userData.experience_num = _loc9_;
         }
         var _loc10_:int = int(param1["prestige_num"]);
         if(_loc10_ > 0)
         {
            MainData.getInstance().userData.prestige_num = _loc10_;
         }
         var _loc11_:Object = param1["grid"];
         for(_loc2_ in _loc11_)
         {
            _loc4_ = ItemFactory.creatItem(_loc11_[_loc2_]);
            MainData.getInstance().bagData.getBagByGridIndex(_loc2_).addGrid(_loc2_,_loc4_);
         }
         --this.playNum;
         if(this.playNum < 0)
         {
            this.playNum = 0;
         }
         if(MainData.getInstance().userData.can_worldarena_num != this.playNum)
         {
            MainData.getInstance().userData.can_worldarena_num = this.playNum;
            MainData.getInstance().exitTipsData.arenaCount = this.playNum;
         }
         this._arenaHistory.addHistory(param1.arena_msg);
      }
      
      private function prase() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:VIPData = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         if(this.protypedata != null)
         {
            _loc1_ = this.getCurrentTime();
            _loc2_ = new Date().timezoneOffset;
            this._uid = uint(this.protypedata[this.TAG_ID]);
            this._nextRewardTimeLine = TimeManager.setTimezoneOffset(this.protypedata[this.TAG_REWARD_TIME] * 1000).time;
            if(_loc1_ - 24 * 60 * 60 * 1000 - this._nextRewardTimeLine > 0)
            {
               throw new Error("竞技场领奖时间错误,领奖时间:" + this._nextRewardTimeLine);
            }
            this._reward_period = this.protypedata[this.TAG_LAST_DAY];
            this._currentPosition = this.protypedata[this.TAG_POSITION];
            this._leftTime = this.protypedata[this.TAG_ADDED_CHALLENGE_NUM];
            this._hasChallengeTime = this.protypedata[this.TAG_CHALLENGE_NUM];
            _loc3_ = VIPManager.instance.getVIPDataByVIP(MainData.getInstance().userData.vip);
            _loc4_ = int(_loc3_.getArenaPlayMaxNum());
            if(this.hasChallengeTime > this.BASE_PLAY_TIME)
            {
               _loc5_ = this._hasChallengeTime - this.BASE_PLAY_TIME;
            }
            else
            {
               _loc5_ = 0;
            }
            this._playNum = this.BASE_PLAY_TIME + _loc5_ + this._leftTime - this._hasChallengeTime;
            if(this._playNum < 0)
            {
               this._playNum = 0;
            }
            if(MainData.getInstance().userData.can_worldarena_num != this._playNum)
            {
               MainData.getInstance().userData.can_worldarena_num = this._playNum;
               MainData.getInstance().exitTipsData.arenaCount = this._playNum;
            }
            this._canBugNum = _loc4_ - _loc5_ - this._leftTime;
            if(this._canBugNum < 0)
            {
               this._canBugNum = 0;
            }
            this._maxWinTime = this.protypedata[this.TAG_HISTORY_MAX_SUC];
            this._maxPostion = this.protypedata[this.TAG_HISTORY_MIN_POSITION];
            this._currentWinTime = this.protypedata[this.TAG_CUR_SUC];
            this.lastCoolDownTime = TimeManager.setTimezoneOffset(this.protypedata[this.TAG_HISTORY_FIGHT_CDTIME] * 1000).time;
            this.refreshCD();
            if(this._memberList == null)
            {
               this._memberList = new PlayerChallengeListOfArena();
            }
            this._memberList.protypedata = this.protypedata[this.TAG_CURRENT_OPPONENTS];
         }
         if(this._arenaHistory == null)
         {
            this._arenaHistory = new PlayerArenaChallengeHistoryListModel();
         }
         if(this.protypedata.hasOwnProperty(this.TAG_HISTORY_OPPONENTS))
         {
            this._arenaHistory.data = this.protypedata[this.TAG_HISTORY_OPPONENTS] as Array;
         }
         if(this.protypedata.hasOwnProperty(this.TAG_ACTIVE_START_DAY))
         {
            this.activeStartTime = TimeManager.setTimezoneOffset(this.protypedata[this.TAG_ACTIVE_START_DAY] * 1000).time;
         }
         if(this.protypedata.hasOwnProperty(this.TAG_ACTIVE_END_DAY))
         {
            this.activeEndTime = TimeManager.setTimezoneOffset(this.protypedata[this.TAG_ACTIVE_END_DAY] * 1000).time;
         }
         if(this.protypedata.hasOwnProperty(this.TAG_ACTIVE_RATE))
         {
            this._activeRate = this.protypedata[this.TAG_ACTIVE_RATE];
            if(this._activeRate <= 0)
            {
               this._activeRate = 1;
            }
         }
         if(MainData.getInstance().userData.available)
         {
            this._name = MainData.getInstance().userData.uname;
            this._popularity = MainData.getInstance().userData.prestige_num;
            this._level = MainData.getInstance().groupData.roleModle.level;
            this._beili = MainData.getInstance().userData.belly_num;
            this._gold = MainData.getInstance().userData.gold_num;
         }
      }
      
      public function refreshCD() : void
      {
         var _loc1_:Number = this.getCurrentTime();
         if(_loc1_ - this.lastCoolDownTime >= 0)
         {
            this._coolDownTime = 0;
         }
         else
         {
            this._coolDownTime = (this.lastCoolDownTime - _loc1_) / 1000;
         }
      }
      
      private function checkAndRefreshRewardTime() : void
      {
         var _loc1_:Number = this.getCurrentTime();
         var _loc2_:Number = _loc1_ - this._nextRewardTimeLine - 1800 * 1000;
         if(_loc2_ >= 0)
         {
            this._nextRewardTimeLine = _loc1_ + this._reward_period * 24 * 60 * 60 * 1000 - _loc2_;
            AppFacade.instance.sendNotification(ArenaConst.ARENA_REFRESH_ARENA_UI);
         }
      }
      
      private function getCurrentTime() : Number
      {
         var _loc1_:Number = new Date().timezoneOffset;
         return Number(TimeManager.getInstance().getTime());
      }
      
      public function get protypedata() : Object
      {
         return this._protypedata;
      }
      
      public function set protypedata(param1:Object) : void
      {
         this._protypedata = param1;
         if(ObjectPropertyChecker.checkObjectProperties(this._protypedata,this.mustProperties))
         {
            this.prase();
         }
         else
         {
            PopUpCenter.alertWin("竞技场->后台数据错误->缺少属性" + ObjectPropertyChecker.getObjectNoneProperties(this._protypedata,this.mustProperties) + "::bug id : 2012-1-13 17:50:23");
         }
      }
      
      public function get uid() : uint
      {
         return this._uid;
      }
      
      public function get name() : String
      {
         return this._name;
      }
      
      public function get level() : uint
      {
         return this._level;
      }
      
      public function get popularity() : uint
      {
         return this._popularity;
      }
      
      public function get beili() : uint
      {
         return this._beili;
      }
      
      public function get gold() : uint
      {
         return this._gold;
      }
      
      public function get imgFullURL() : String
      {
         return this._imgFullURL;
      }
      
      public function get currentPosition() : uint
      {
         return this._currentPosition;
      }
      
      public function get maxPostion() : uint
      {
         return this._maxPostion;
      }
      
      public function get currentWinTime() : uint
      {
         return this._currentWinTime;
      }
      
      public function get maxWinTime() : uint
      {
         return this._maxWinTime;
      }
      
      public function get playNum() : int
      {
         return this._playNum;
      }
      
      public function get coolDownTime() : Number
      {
         return this._coolDownTime;
      }
      
      public function get lastCoolDownTime() : Number
      {
         return this._lastCoolDownTime;
      }
      
      public function get memberList() : PlayerChallengeListOfArena
      {
         return this._memberList;
      }
      
      public function get canBugNum() : uint
      {
         return this._canBugNum;
      }
      
      public function set gold(param1:uint) : void
      {
         this._gold = param1;
      }
      
      public function set beili(param1:uint) : void
      {
         this._beili = param1;
      }
      
      public function set currentPosition(param1:uint) : void
      {
         this._currentPosition = param1;
      }
      
      public function set maxPostion(param1:uint) : void
      {
         this._maxPostion = param1;
      }
      
      public function set currentWinTime(param1:uint) : void
      {
         this._currentWinTime = param1;
      }
      
      public function set maxWinTime(param1:uint) : void
      {
         this._maxWinTime = param1;
      }
      
      public function set playNum(param1:int) : void
      {
         this._playNum = param1;
      }
      
      public function set coolDownTime(param1:Number) : void
      {
         this._coolDownTime = param1;
      }
      
      public function get hasBuyTime() : uint
      {
         return this._leftTime;
      }
      
      public function set hasBuyTime(param1:uint) : void
      {
         this._leftTime = param1;
      }
      
      public function set canBugNum(param1:uint) : void
      {
         this._canBugNum = param1;
      }
      
      public function get hasChallengeTime() : uint
      {
         return this._hasChallengeTime;
      }
      
      public function set hasChallengeTime(param1:uint) : void
      {
         this._hasChallengeTime = param1;
      }
      
      public function get isBattleInCD() : Boolean
      {
         this.refreshCD();
         if(this._coolDownTime > 0)
         {
            return true;
         }
         return false;
      }
      
      public function set lastCoolDownTime(param1:Number) : void
      {
         this._lastCoolDownTime = param1;
      }
      
      public function get arenaHistory() : PlayerArenaChallengeHistoryListModel
      {
         return this._arenaHistory;
      }
      
      public function get isInReward() : Boolean
      {
         this.checkAndRefreshRewardTime();
         var _loc1_:Number = this.getCurrentTime();
         var _loc2_:Number = _loc1_ - this._nextRewardTimeLine;
         if(_loc2_ <= 30 * 60 * 1000 && _loc2_ > 0)
         {
            return true;
         }
         return false;
      }
      
      public function get rewarLeftTime() : Number
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         if(this.isInReward)
         {
            _loc1_ = this.getCurrentTime();
            return this._nextRewardTimeLine + 1800000 - _loc1_;
         }
         return 0;
      }
      
      public function get rewardTime() : int
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         if(!this.isInReward)
         {
            _loc1_ = this.getCurrentTime();
            return this._nextRewardTimeLine - _loc1_;
         }
         return 0;
      }
      
      public function get reward_period() : uint
      {
         return this._reward_period;
      }
      
      public function get nextRewardTimeLine() : Number
      {
         return this._nextRewardTimeLine;
      }
      
      public function get activeRate() : uint
      {
         this.checkAndRefreshRewardTime();
         var _loc1_:Date = new Date();
         _loc1_.setTime(this.activeStartTime);
         var _loc2_:Date = new Date();
         _loc2_.setTime(this.activeEndTime);
         clientTrace(_loc1_);
         clientTrace(_loc2_);
         if(this._nextRewardTimeLine > this.activeEndTime)
         {
            return 1;
         }
         if(this._nextRewardTimeLine < this.activeStartTime)
         {
            return 1;
         }
         return this._activeRate;
      }
   }
}

