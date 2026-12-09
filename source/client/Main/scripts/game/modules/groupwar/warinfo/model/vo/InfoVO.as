package game.modules.groupwar.warinfo.model.vo
{
   public class InfoVO
   {
      
      private var _gameSceneID:int;
      
      private var _confirmNode:int;
      
      private var _reportMax:int;
      
      private var _maxResource:int;
      
      private var _attackerGroupID:int;
      
      private var _attackerResource:int;
      
      private var _defenderGroupID:int;
      
      private var _defenderResource:int;
      
      private var _restTime:Number;
      
      private var _duration:Number;
      
      private var _readyTime:Number;
      
      private var _startTime:Number;
      
      private var _endTime:Number;
      
      private var _battleID:int;
      
      private var _roundEnd:Boolean;
      
      private var _levelLimit:int;
      
      private var _encourageCDTime:Number;
      
      private var _encourageCD:Vector.<Number>;
      
      private var _joinCD:Vector.<Number>;
      
      private var _readyJoinCD:Vector.<Number>;
      
      private var _startCD:Vector.<Number>;
      
      private var _endCD:Vector.<Number>;
      
      private var _autoCD:int;
      
      private var _autoNeedVip:int;
      
      private var _autoType:int;
      
      private var _aotuCDTime:int;
      
      private var _joinCDTime:int;
      
      private var _joinCDGold:int;
      
      private var _joinCDGoldIncrease:int;
      
      private var _removeJoinCd:int;
      
      private var _encourageNeedEexperience:int;
      
      private var _encourageNeedGold:int;
      
      private var _myState:int;
      
      private var _winStreak:Vector.<Vector.<String>>;
      
      private var _winBelly:int;
      
      private var _winHonor:int;
      
      private var _resourceRewardMax:int;
      
      private var _resourceRewardMin:int;
      
      private var _rankRewardConfig:Vector.<Vector.<String>>;
      
      public function InfoVO()
      {
         super();
      }
      
      public function get attackerGroupID() : int
      {
         return this._attackerGroupID;
      }
      
      public function set attackerGroupID(param1:int) : void
      {
         this._attackerGroupID = param1;
      }
      
      public function get attackerResource() : int
      {
         return this._attackerResource;
      }
      
      public function set attackerResource(param1:int) : void
      {
         this._attackerResource = param1;
      }
      
      public function get defenderGroupID() : int
      {
         return this._defenderGroupID;
      }
      
      public function set defenderGroupID(param1:int) : void
      {
         this._defenderGroupID = param1;
      }
      
      public function get defenderResource() : int
      {
         return this._defenderResource;
      }
      
      public function set defenderResource(param1:int) : void
      {
         this._defenderResource = param1;
      }
      
      public function get endTime() : Number
      {
         return this._endTime;
      }
      
      public function set endTime(param1:Number) : void
      {
         this._endTime = param1;
      }
      
      public function get gameSceneID() : int
      {
         return this._gameSceneID;
      }
      
      public function set gameSceneID(param1:int) : void
      {
         this._gameSceneID = param1;
      }
      
      public function get battleID() : int
      {
         return this._battleID;
      }
      
      public function set battleID(param1:int) : void
      {
         this._battleID = param1;
      }
      
      public function get joinCD() : Vector.<Number>
      {
         return this._joinCD;
      }
      
      public function set joinCD(param1:Vector.<Number>) : void
      {
         this._joinCD = param1;
      }
      
      public function get endCD() : Vector.<Number>
      {
         return this._endCD;
      }
      
      public function set endCD(param1:Vector.<Number>) : void
      {
         this._endCD = param1;
      }
      
      public function get joinCDTime() : int
      {
         return this._joinCDTime;
      }
      
      public function set joinCDTime(param1:int) : void
      {
         this._joinCDTime = param1;
      }
      
      public function get joinCDGold() : int
      {
         return this._joinCDGold;
      }
      
      public function set joinCDGold(param1:int) : void
      {
         this._joinCDGold = param1;
      }
      
      public function get encourageNeedEexperience() : int
      {
         return this._encourageNeedEexperience;
      }
      
      public function set encourageNeedEexperience(param1:int) : void
      {
         this._encourageNeedEexperience = param1;
      }
      
      public function get encourageNeedGold() : int
      {
         return this._encourageNeedGold;
      }
      
      public function set encourageNeedGold(param1:int) : void
      {
         this._encourageNeedGold = param1;
      }
      
      public function get myState() : int
      {
         return this._myState;
      }
      
      public function set myState(param1:int) : void
      {
         this._myState = param1;
      }
      
      public function get duration() : Number
      {
         return this._duration;
      }
      
      public function set duration(param1:Number) : void
      {
         this._duration = param1;
      }
      
      public function get readyTime() : Number
      {
         return this._readyTime;
      }
      
      public function set readyTime(param1:Number) : void
      {
         this._readyTime = param1;
      }
      
      public function get startTime() : Number
      {
         return this._startTime;
      }
      
      public function set startTime(param1:Number) : void
      {
         this._startTime = param1;
      }
      
      public function get startCD() : Vector.<Number>
      {
         return this._startCD;
      }
      
      public function set startCD(param1:Vector.<Number>) : void
      {
         this._startCD = param1;
      }
      
      public function get winStreak() : Vector.<Vector.<String>>
      {
         return this._winStreak;
      }
      
      public function set winStreak(param1:Vector.<Vector.<String>>) : void
      {
         this._winStreak = param1;
      }
      
      public function get readyJoinCD() : Vector.<Number>
      {
         return this._readyJoinCD;
      }
      
      public function set readyJoinCD(param1:Vector.<Number>) : void
      {
         this._readyJoinCD = param1;
      }
      
      public function get joinCDGoldIncrease() : int
      {
         return this._joinCDGoldIncrease;
      }
      
      public function set joinCDGoldIncrease(param1:int) : void
      {
         this._joinCDGoldIncrease = param1;
      }
      
      public function get removeJoinCd() : int
      {
         return this._removeJoinCd;
      }
      
      public function set removeJoinCd(param1:int) : void
      {
         this._removeJoinCd = param1;
      }
      
      public function get maxResource() : int
      {
         return this._maxResource;
      }
      
      public function set maxResource(param1:int) : void
      {
         this._maxResource = param1;
      }
      
      public function get reportMax() : int
      {
         return this._reportMax;
      }
      
      public function set reportMax(param1:int) : void
      {
         this._reportMax = param1;
      }
      
      public function get confirmNode() : int
      {
         return this._confirmNode;
      }
      
      public function set confirmNode(param1:int) : void
      {
         this._confirmNode = param1;
      }
      
      public function get encourageCDTime() : Number
      {
         return this._encourageCDTime;
      }
      
      public function set encourageCDTime(param1:Number) : void
      {
         this._encourageCDTime = param1;
      }
      
      public function get encourageCD() : Vector.<Number>
      {
         return this._encourageCD;
      }
      
      public function set encourageCD(param1:Vector.<Number>) : void
      {
         this._encourageCD = param1;
      }
      
      public function get levelLimit() : int
      {
         return this._levelLimit;
      }
      
      public function set levelLimit(param1:int) : void
      {
         this._levelLimit = param1;
      }
      
      public function get restTime() : Number
      {
         return this._restTime;
      }
      
      public function set restTime(param1:Number) : void
      {
         this._restTime = param1;
      }
      
      public function get winBelly() : int
      {
         return this._winBelly;
      }
      
      public function set winBelly(param1:int) : void
      {
         this._winBelly = param1;
      }
      
      public function get winHonor() : int
      {
         return this._winHonor;
      }
      
      public function set winHonor(param1:int) : void
      {
         this._winHonor = param1;
      }
      
      public function get resourceRewardMax() : int
      {
         return this._resourceRewardMax;
      }
      
      public function set resourceRewardMax(param1:int) : void
      {
         this._resourceRewardMax = param1;
      }
      
      public function get resourceRewardMin() : int
      {
         return this._resourceRewardMin;
      }
      
      public function set resourceRewardMin(param1:int) : void
      {
         this._resourceRewardMin = param1;
      }
      
      public function get rankRewardConfig() : Vector.<Vector.<String>>
      {
         return this._rankRewardConfig;
      }
      
      public function set rankRewardConfig(param1:Vector.<Vector.<String>>) : void
      {
         this._rankRewardConfig = param1;
      }
      
      public function get autoType() : int
      {
         return this._autoType;
      }
      
      public function set autoType(param1:int) : void
      {
         this._autoType = param1;
      }
      
      public function get aotuCDTime() : int
      {
         return this._aotuCDTime;
      }
      
      public function set aotuCDTime(param1:int) : void
      {
         this._aotuCDTime = param1;
      }
      
      public function get autoCD() : int
      {
         return this._autoCD;
      }
      
      public function set autoCD(param1:int) : void
      {
         this._autoCD = param1;
      }
      
      public function get autoNeedVip() : int
      {
         return this._autoNeedVip;
      }
      
      public function set autoNeedVip(param1:int) : void
      {
         this._autoNeedVip = param1;
      }
      
      public function get roundEnd() : Boolean
      {
         return this._roundEnd;
      }
      
      public function set roundEnd(param1:Boolean) : void
      {
         this._roundEnd = param1;
      }
   }
}

