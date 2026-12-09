package gameData
{
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import game.data.MainData;
   import game.manager.XmlManager;
   import game.xmlParsers.user.VIPData;
   import game.xmlParsers.user.VIPManager;
   import gameData.TopList.TowerFightTopListData;
   import gameData.fight.TeamsXMLData;
   import gameData.requestStruck.RequestGetGift;
   import mmo.ui.control.slot.SlotTemplete;
   import util.CombineItemTool;
   import util.Globalization;
   
   public class TowerData extends EventDispatcher
   {
      
      public static const EVT_STONE_INFO_CHANGE:String = "stoneInfoChange";
      
      public var xml:TeamsXMLData;
      
      protected var _levelidList:Vector.<uint>;
      
      protected var _levelMap:Object;
      
      protected var _currentBigLevelid:uint;
      
      protected var _currentBigLevelData:BigLevelData;
      
      protected var _currentSmallLevelData:SmallLevelData;
      
      public var currentMaxDeepBigLevelData:BigLevelData;
      
      public var currentMaxDeepSmallLevelData:SmallLevelData;
      
      public var bigLevelList:Vector.<BigLevelData>;
      
      public var topData:TowerFightTopListData;
      
      public var npcMap:Object;
      
      public var challenge_time:uint;
      
      public var challenge_total_times:int;
      
      public var challenge_left_num:int;
      
      public var buy_challenge_times:int;
      
      public var left_buy_time:int;
      
      public var current_floor:uint;
      
      public var current_small_floor:uint;
      
      public var last_npc_refresh_time:uint;
      
      public var freeRewardNum:int;
      
      protected var _elementStone:uint;
      
      protected var _energyStone:uint;
      
      protected var _emoyinziStone:uint;
      
      private const TAG_CHALLENGE_TIME:String = "challenge_time";
      
      private const TAG_CHALLENGE_LEFT_NUM:String = "coins";
      
      private const TAG_BUY_CHALLENGE_TIMES:String = "buy_coin_times";
      
      private const TAG_CURRENT_FLOOR:String = "floor";
      
      private const TAG_LAST_NPC_REFRESH_TIME:String = "npc_time";
      
      private const TAG_FLOOR_INFO:String = "va_impel_info";
      
      private const TAG_FLOOR_ID:String = "floor_id";
      
      private const TAG_DEFEAT_ID_TIMES:String = "defeat_id_times";
      
      private const TAG_PROGRSS:String = "progress";
      
      private const TAG_NPC_INFO:String = "npc_info";
      
      public var buyNumCostInfo:CostData;
      
      public var refreshNPCGoldCost:uint;
      
      public var refreshNPCBellyCost:uint;
      
      private var _awardNumEachDay:uint = 0;
      
      private var _challengeNumEachData:uint = 0;
      
      private var _MaxBuyNumEachDay:uint = 0;
      
      private var _MaxValue:uint = 0;
      
      public var goldPrizeTime:int;
      
      public var reward_gold_energy_stone_pow:Number;
      
      public var reward_gold_element_stone_pow:Number;
      
      private const TAG_AWARDNUMEACHDAY:String = "awardNumEachDay";
      
      private const TAG_CHALLENGENUMEACHDAY:String = "challengeNumEachDay";
      
      private const TAG_BUYNUMBASECOST:String = "buyNumBaseCost";
      
      private const TAG_MAXBUYNUMEACHDAY:String = "MaxBuyNumEachDay";
      
      private const TAG_MAXVALUE:String = "MaxValue";
      
      private const TAG_REFRESHNPCCOST:String = "refreshNPCCost";
      
      private const TAG_BUYNUMEACHCOST:String = "buyNumEachCost";
      
      public var endBigLevelData:BigLevelData;
      
      public var startLevelData:BigLevelData;
      
      public var maxFreeRewardNum:uint;
      
      public var maxGoldRewardNum:uint;
      
      public function TowerData()
      {
         super();
      }
      
      public function get leftBuyBattleTimeNum() : int
      {
         var _loc1_:int = this.MaxBuyNumEachDay - this.buy_challenge_times;
         if(_loc1_ < 0)
         {
            _loc1_ = 0;
         }
         return _loc1_;
      }
      
      public function dispose() : void
      {
         var _loc1_:uint = 0;
         var _loc2_:int = 0;
         this.npcMap = null;
         this.topData = null;
         if(this.bigLevelList)
         {
            _loc1_ = this.bigLevelList.length;
            _loc2_ = 0;
            while(_loc2_ < _loc1_)
            {
               this.bigLevelList[_loc2_].dispose();
               _loc2_++;
            }
         }
         this.currentBigLevelData = null;
         this.currentMaxDeepBigLevelData = null;
         this.currentMaxDeepSmallLevelData = null;
         this._currentSmallLevelData = null;
         this._currentBigLevelData = null;
      }
      
      public function refreshElementStone(param1:uint) : void
      {
         this._elementStone = param1;
         this.elementStone = param1;
      }
      
      public function refreshEnergyStone(param1:uint) : void
      {
         this._energyStone = param1;
         this.energyStone = param1;
      }
      
      public function refreshEmoyinziStone(param1:uint) : void
      {
         this._emoyinziStone = param1;
         this.emoyinziStone = param1;
      }
      
      public function praseData(param1:Object) : void
      {
         this.iniTowerInfo(param1);
         var _loc2_:Object = param1[this.TAG_FLOOR_INFO];
         this.iniFloorInfo(_loc2_[this.TAG_PROGRSS]);
         this.iniNPC(_loc2_[this.TAG_NPC_INFO]);
      }
      
      public function getRewardCostGold() : uint
      {
         var _loc1_:RequestGetGift = this.rewardGetInfo();
         var _loc2_:uint = 0;
         if(this.freeRewardNum > 0)
         {
            return 0;
         }
         if(this.freeRewardNum <= 0 && this.goldPrizeTime > 0)
         {
            _loc2_ = Math.floor(_loc1_.energyStone * this.reward_gold_energy_stone_pow / 10000 + _loc1_.elementStone * this.reward_gold_element_stone_pow / 10000);
            if(_loc2_ < 0)
            {
               _loc2_ = 1;
            }
         }
         return _loc2_;
      }
      
      public function iniTowerInfo(param1:Object) : void
      {
         this.challenge_time = param1[this.TAG_CHALLENGE_TIME];
         this.challenge_left_num = param1[this.TAG_CHALLENGE_LEFT_NUM];
         this.buy_challenge_times = param1[this.TAG_BUY_CHALLENGE_TIMES];
         this.goldPrizeTime = param1.gold_prize_times;
         this.last_npc_refresh_time = param1[this.TAG_LAST_NPC_REFRESH_TIME];
         this.freeRewardNum = uint(param1.prize_times);
      }
      
      public function hadPassAnySmallLevel() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc4_:BigLevelData = null;
         var _loc5_:int = 0;
         var _loc2_:uint = this.bigLevelList.length;
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = this.bigLevelList[_loc3_];
            if(_loc4_.isPassed && !_loc4_.isHideLevelType)
            {
               return true;
            }
            _loc5_ = 0;
            while(_loc5_ < _loc4_.smallLevelModelList.length)
            {
               if(_loc4_.smallLevelModelList[_loc5_].isPassed)
               {
                  return true;
               }
               _loc5_++;
            }
            _loc3_++;
         }
         return false;
      }
      
      public function hadPassBigLevel() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc4_:BigLevelData = null;
         var _loc2_:uint = this.bigLevelList.length;
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = this.bigLevelList[_loc3_];
            if(_loc4_.isPassed)
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      public function rewardInfo() : RewardGetThingsInfo
      {
         var _loc10_:BigLevelData = null;
         var _loc11_:int = 0;
         var _loc12_:SmallLevelData = null;
         var _loc1_:RewardGetThingsInfo = new RewardGetThingsInfo();
         var _loc2_:uint = 0;
         var _loc3_:uint = 0;
         var _loc4_:uint = 0;
         var _loc5_:uint = 0;
         var _loc6_:uint = 0;
         var _loc7_:Vector.<SlotTemplete> = new Vector.<SlotTemplete>();
         var _loc8_:uint = this.bigLevelList.length;
         var _loc9_:int = 0;
         while(_loc9_ < _loc8_)
         {
            _loc10_ = this.bigLevelList[_loc9_];
            if(!_loc10_.isHideLevelType)
            {
               if(_loc10_.isPassed && _loc10_.levelIndex <= this.currentMaxDeepBigLevelData.levelIndex)
               {
                  _loc2_ += _loc10_.canGetBely;
                  _loc3_ += _loc10_.canGetExp;
                  _loc4_ += _loc10_.canGetEnergyStone;
                  _loc5_ += _loc10_.canGetElementStone;
                  _loc6_ += _loc10_.canGetDemonKernel;
                  if(Boolean(_loc10_.canGetItems) && _loc10_.canGetItems.length > 0)
                  {
                     _loc7_.concat(_loc10_.canGetItems);
                  }
               }
               else if(_loc10_.isOpen)
               {
                  _loc11_ = 0;
                  while(_loc11_ < _loc10_.smallLevelModelList.length)
                  {
                     _loc12_ = _loc10_.smallLevelModelList[_loc11_];
                     if(_loc12_.isPassed)
                     {
                        _loc2_ += _loc12_.canGetBelly;
                        _loc3_ += _loc12_.canGetExperience;
                        _loc4_ += _loc12_.rewardEnergyStone;
                        _loc5_ += _loc12_.rewardElementStone;
                        _loc6_ += _loc12_.rewardDemonKernel;
                        if(Boolean(_loc12_.mustGetItemsList) && _loc12_.mustGetItemsList.length > 0)
                        {
                           _loc7_.concat(_loc12_.mustGetItemsList);
                        }
                     }
                     _loc11_++;
                  }
               }
            }
            _loc9_++;
         }
         _loc1_.refreshExp(_loc3_);
         _loc1_.refreshBelly(_loc2_);
         _loc1_.refreshEnergyStone(_loc4_);
         _loc1_.refreshElementStone(_loc5_);
         _loc1_.refreshDemonKernel(_loc6_);
         _loc1_.refreshItems(CombineItemTool.combineSame(_loc7_));
         return _loc1_;
      }
      
      public function rewardGetInfo() : RequestGetGift
      {
         var _loc9_:BigLevelData = null;
         var _loc10_:int = 0;
         var _loc11_:SmallLevelData = null;
         var _loc1_:RequestGetGift = new RequestGetGift();
         var _loc2_:uint = 0;
         var _loc3_:uint = 0;
         var _loc4_:uint = 0;
         var _loc5_:uint = 0;
         var _loc6_:uint = 0;
         var _loc7_:uint = this.bigLevelList.length;
         var _loc8_:int = 0;
         while(_loc8_ < _loc7_)
         {
            _loc9_ = this.bigLevelList[_loc8_];
            if(!_loc9_.isHideLevelType)
            {
               if(_loc9_.isPassed && _loc9_.levelIndex <= this.currentMaxDeepBigLevelData.levelIndex)
               {
                  _loc2_ += _loc9_.canGetBely;
                  _loc3_ += _loc9_.canGetExp;
                  _loc4_ += _loc9_.canGetEnergyStone;
                  _loc5_ += _loc9_.canGetElementStone;
                  _loc6_ += _loc9_.canGetDemonKernel;
               }
               else if(_loc9_.isOpen)
               {
                  _loc10_ = 0;
                  while(_loc10_ < _loc9_.smallLevelModelList.length)
                  {
                     _loc11_ = _loc9_.smallLevelModelList[_loc10_];
                     if(_loc11_.isPassed)
                     {
                        _loc2_ += _loc11_.canGetBelly;
                        _loc3_ += _loc11_.canGetExperience;
                        _loc4_ += _loc11_.rewardEnergyStone;
                        _loc5_ += _loc11_.rewardElementStone;
                        _loc6_ += _loc11_.rewardDemonKernel;
                     }
                     _loc10_++;
                  }
               }
            }
            _loc8_++;
         }
         _loc1_.refreshExp(_loc3_);
         _loc1_.refreshBelly(_loc2_);
         _loc1_.refreshElementStone(_loc5_);
         _loc1_.refreshEnergyStone(_loc4_);
         _loc1_.refreshDemonKernel(_loc6_);
         return _loc1_;
      }
      
      public function canNotEnterTip(param1:uint) : String
      {
         var _loc4_:SmallLevelData = null;
         var _loc2_:BigLevelData = this.indexBigLevelData(param1);
         var _loc3_:BigLevelData = this.indexPreLevelBigLevel(_loc2_.levelIndex);
         if(_loc3_ != null)
         {
            _loc4_ = _loc3_.indexSmallLevelData(_loc2_.needDefeatArmyid);
            if(_loc4_ == null)
            {
               return Globalization.getString("towerfight.53");
            }
         }
         if(_loc2_)
         {
            if(MainData.getInstance().groupData.roleModle.level < _loc2_.needLevel)
            {
               return Globalization.getString("towerfight.54") + _loc2_.needLevel;
            }
            if(Boolean(_loc4_) && !_loc4_.isPassed)
            {
               return Globalization.getString("towerfight.55") + _loc4_.name;
            }
            return Globalization.getString("towerfight.53");
         }
         return Globalization.getString("towerfight.54") + param1;
      }
      
      public function canEnterBigLevel(param1:uint) : Boolean
      {
         var _loc4_:SmallLevelData = null;
         var _loc2_:BigLevelData = this.indexBigLevelData(param1);
         var _loc3_:BigLevelData = this.indexPreLevelBigLevel(_loc2_.levelIndex);
         if(_loc3_ != null)
         {
            _loc4_ = _loc3_.indexSmallLevelData(_loc2_.needDefeatArmyid);
            if(_loc4_ == null)
            {
               return true;
            }
         }
         if(_loc2_)
         {
            if(MainData.getInstance().groupData.roleModle.level < _loc2_.needLevel)
            {
               return false;
            }
            if(Boolean(_loc4_) && !_loc4_.isPassed)
            {
               return false;
            }
            return true;
         }
         return false;
      }
      
      public function iniNPC(param1:Object) : void
      {
         var _loc2_:String = null;
         var _loc3_:BigLevelData = null;
         var _loc4_:SmallLevelData = null;
         this.npcMap = param1;
         for(_loc2_ in param1)
         {
            _loc3_ = this.indexBigLevelData(this.indexSmallLevelParentid(uint(_loc2_)));
            MainData.getInstance().towerFight.addSmallLevelNPCData(param1[_loc2_],uint(_loc2_));
            if(_loc3_)
            {
               _loc4_ = _loc3_.indexSmallLevelData(uint(_loc2_));
               _loc4_.iniNPC(param1[_loc2_]);
               _loc4_.refreshNPCList();
            }
         }
      }
      
      private function setSmallLevelNPC(param1:uint, param2:Object) : void
      {
         this.npcMap[param1] = param2;
      }
      
      public function refreshFloorInfo(param1:Object) : Array
      {
         var _loc3_:BigLevelData = null;
         var _loc4_:String = null;
         var _loc5_:BigLevelData = null;
         var _loc6_:uint = 0;
         var _loc2_:Array = [];
         for(_loc4_ in param1)
         {
            _loc5_ = this.indexBigLevelData(uint(_loc4_));
            _loc6_ = uint(param1[_loc4_]);
            if(_loc5_.isHideLevelType)
            {
               if(!_loc5_.hideLevelIsOpen)
               {
                  _loc2_.push({
                     "id":_loc5_.id,
                     "name":_loc5_.name
                  });
               }
               _loc5_.hideLevelIsOpen = true;
            }
            if(_loc6_ == 0)
            {
               _loc5_.isPassed = true;
               _loc5_.setAllSmallLevelPass();
            }
         }
         return _loc2_;
      }
      
      private function iniFloorInfo(param1:Object) : void
      {
         var _loc2_:BigLevelData = null;
         var _loc3_:String = null;
         var _loc4_:String = null;
         var _loc5_:BigLevelData = null;
         var _loc6_:uint = 0;
         var _loc7_:SmallLevelData = null;
         var _loc8_:BigLevelData = null;
         for(_loc3_ in param1)
         {
            _loc5_ = this.indexBigLevelData(uint(_loc3_));
            _loc6_ = uint(param1[_loc3_]);
            if(_loc5_.isHideLevelType)
            {
               _loc5_.hideLevelIsOpen = true;
            }
            if(_loc2_ == null)
            {
               _loc2_ = _loc5_;
            }
            else if(_loc2_.levelIndex < _loc5_.levelIndex && !_loc2_.isHideLevelType)
            {
               _loc2_ = _loc5_;
            }
            if(_loc6_ == 0)
            {
               _loc5_.isPassed = true;
               _loc5_.smallLevelModelList;
               _loc5_.setAllSmallLevelPass();
            }
            else
            {
               _loc5_.isChallenging = true;
               _loc7_ = _loc5_.indexSmallLevelData(_loc6_);
               if(!_loc5_.isHideLevelType)
               {
                  this._currentBigLevelData = _loc5_;
                  this._currentSmallLevelData = _loc7_;
                  this.currentMaxDeepBigLevelData = this._currentBigLevelData;
                  this.currentMaxDeepSmallLevelData = this._currentSmallLevelData;
               }
               _loc5_.progressOfSmall = uint(_loc7_.id);
               _loc5_.setProgress(uint(_loc7_.id),false);
            }
         }
         if(this.currentMaxDeepBigLevelData == null)
         {
            _loc2_.smallLevelModelList;
            this.currentMaxDeepBigLevelData = _loc2_;
            this.currentMaxDeepSmallLevelData = _loc2_.endSmallLevelData;
            this._currentBigLevelData = this.currentMaxDeepBigLevelData;
            this._currentSmallLevelData = this.currentMaxDeepSmallLevelData;
         }
         if(!this.canEnterBigLevel(uint(this.currentMaxDeepBigLevelData.id)))
         {
            this.currentMaxDeepBigLevelData.isChallenging = false;
            this.currentMaxDeepBigLevelData = this.indexPreLevelBigLevel(this.currentMaxDeepBigLevelData.levelIndex);
            this.currentMaxDeepBigLevelData.isChallenging = true;
            this.currentMaxDeepSmallLevelData = this.currentMaxDeepBigLevelData.endSmallLevelData;
         }
         for(_loc4_ in param1)
         {
            _loc8_ = this.indexBigLevelData(uint(_loc4_));
            if(!_loc8_.isHideLevelType && _loc8_.levelIndex <= this.currentMaxDeepBigLevelData.levelIndex)
            {
               _loc8_.isOpen = true;
            }
         }
      }
      
      private function indexSmallLevelParentid(param1:uint) : uint
      {
         var small:XMLList = null;
         var id:uint = param1;
         small = XmlManager.prisonSmall.children().(@id == id);
         return small.@parentid;
      }
      
      public function setBigLevelPass(param1:uint, param2:Boolean = true) : void
      {
         var _loc4_:BigLevelData = null;
         var _loc8_:BigLevelData = null;
         var _loc3_:BigLevelData = this.indexBigLevelData(param1);
         if(_loc3_.isHideLevelType)
         {
            _loc4_ = _loc3_.parentBigLevel;
            _loc3_.parentBigLevel.isPassed = true;
            param2 && _loc3_.parentBigLevel.setAllSmallLevelPass();
         }
         else
         {
            _loc4_ = _loc3_;
         }
         var _loc5_:uint = uint(_loc4_.levelIndex);
         var _loc6_:uint = this.bigLevelList.length;
         var _loc7_:int = 0;
         while(_loc7_ < _loc6_)
         {
            _loc8_ = this.bigLevelList[_loc7_];
            if(_loc8_.hideLevelid <= 0)
            {
               if(!_loc8_.isHideLevelType && uint(_loc8_.levelIndex) < _loc5_)
               {
                  _loc8_.isPassed = true;
                  if(_loc8_.hideLevelid > 0)
                  {
                     _loc8_.hideLevel.isPassed = true;
                     param2 && _loc8_.hideLevel.setAllSmallLevelPass();
                  }
                  param2 && this.bigLevelList[_loc7_].setAllSmallLevelPass();
               }
            }
            _loc7_++;
         }
      }
      
      public function setSmallLevelProgressForBigLevel(param1:uint, param2:uint, param3:Boolean = true) : void
      {
         var _loc4_:BigLevelData = this.indexBigLevelData(param1);
         if(_loc4_)
         {
            _loc4_.setProgress(param2,param3);
         }
      }
      
      public function fakeCurrentData() : void
      {
         this._currentBigLevelid = uint(this.bigLevelList[2].id);
         this._currentSmallLevelData = this.bigLevelList[2].smallLevelModelList[2];
         this._currentBigLevelData = this.bigLevelList[2];
         this._currentBigLevelData.currentChallengeSmallLevelid = this.bigLevelList[2].smallLevelModelList[2].id;
         this._currentBigLevelData.isChallenging = true;
         this.setBigLevelPass(uint(this.bigLevelList[2].id),true);
         this.setSmallLevelProgressForBigLevel(this._currentBigLevelid,uint(this._currentBigLevelData.id),false);
      }
      
      public function ini() : void
      {
         var _loc6_:BigLevelData = null;
         var _loc7_:int = 0;
         var _loc1_:VIPData = VIPManager.instance.getVIPDataByVIP(MainData.getInstance().userData.vip);
         this.maxGoldRewardNum = _loc1_.vipPrisonGoldRewardNum;
         this.maxFreeRewardNum = _loc1_.vipPrisonFreeRewardNum;
         this.iniTowerFightPriceInfo();
         this.bigLevelList = new Vector.<BigLevelData>();
         var _loc2_:XML = XmlManager.prisonBig;
         var _loc3_:uint = uint(_loc2_.children().length());
         var _loc4_:Date = new Date();
         var _loc5_:Vector.<BigLevelData> = new Vector.<BigLevelData>();
         var _loc8_:int = int.MAX_VALUE;
         var _loc9_:int = 0;
         while(_loc9_ < _loc3_)
         {
            _loc6_ = new BigLevelData();
            _loc6_.iniBigLevelData(_loc2_.children()[_loc9_]);
            this.bigLevelList.push(_loc6_);
            if(_loc6_.hideLevelid > 0)
            {
               _loc5_.push(_loc6_);
            }
            if(_loc7_ < _loc6_.levelIndex && !_loc6_.isHideLevelType)
            {
               _loc7_ = int(_loc6_.levelIndex);
               this.endBigLevelData = _loc6_;
            }
            if(_loc8_ > _loc6_.levelIndex && !_loc6_.isHideLevelType)
            {
               _loc8_ = int(_loc6_.levelIndex);
               this.startLevelData = _loc6_;
            }
            _loc9_++;
         }
         var _loc10_:int = 0;
         while(_loc10_ < _loc5_.length)
         {
            _loc6_ = this.indexBigLevelData(_loc5_[_loc10_].hideLevelid);
            if(_loc6_)
            {
               _loc5_[_loc10_].hideLevel = _loc6_;
               _loc6_.parentBigLevel = _loc5_[_loc10_];
            }
            _loc10_++;
         }
      }
      
      public function iniTowerFightPriceInfo() : void
      {
         var _loc2_:String = null;
         var _loc3_:String = null;
         var _loc4_:Array = null;
         var _loc1_:XML = XmlManager.prison;
         if(!this.buyNumCostInfo)
         {
            this.buyNumCostInfo = new CostData();
            _loc2_ = _loc1_.children()["@" + this.TAG_BUYNUMBASECOST];
            _loc3_ = _loc1_.children()["@" + this.TAG_BUYNUMEACHCOST];
            this.buyNumCostInfo.prase(_loc2_,_loc3_);
            this._awardNumEachDay = _loc1_.children()["@" + this.TAG_AWARDNUMEACHDAY];
            this._challengeNumEachData = _loc1_.children()["@" + this.TAG_CHALLENGENUMEACHDAY];
            this._MaxBuyNumEachDay = _loc1_.children()["@" + this.TAG_MAXBUYNUMEACHDAY];
            this._MaxValue = _loc1_.children()["@" + this.TAG_MAXVALUE];
            this.reward_gold_energy_stone_pow = _loc1_.children()["@" + "goldAwardPowerStoneEachCost"];
            this.reward_gold_element_stone_pow = _loc1_.children()["@" + "goldAwardElementStoneEachCost"];
            _loc4_ = _loc1_.children()["@" + this.TAG_REFRESHNPCCOST].split("|");
            this.refreshNPCGoldCost = _loc4_[0];
            this.refreshNPCBellyCost = _loc4_[1];
            this.buyNumCostInfo.MaxValue = this._MaxValue;
         }
      }
      
      public function get currentBigLevelIndex() : uint
      {
         return this._currentBigLevelData.levelIndex;
      }
      
      public function get currentSmallLevelIndex() : String
      {
         return this._currentBigLevelData.currentChallengeSmallLevelid;
      }
      
      public function indexPreLevelBigLevel(param1:uint) : BigLevelData
      {
         var _loc2_:uint = this.bigLevelList.length;
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(!this.bigLevelList[_loc3_].isHideLevelType && param1 == uint(this.bigLevelList[_loc3_].levelIndex) + 1)
            {
               return this.bigLevelList[_loc3_];
            }
            _loc3_++;
         }
         return null;
      }
      
      public function indexNextLevelBigLevel(param1:uint) : BigLevelData
      {
         var _loc2_:uint = this.bigLevelList.length;
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(!this.bigLevelList[_loc3_].isHideLevelType && param1 == uint(this.bigLevelList[_loc3_].levelIndex) - 1)
            {
               return this.bigLevelList[_loc3_];
            }
            _loc3_++;
         }
         return null;
      }
      
      public function indexBigLevelData(param1:uint) : BigLevelData
      {
         var _loc2_:uint = this.bigLevelList.length;
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(param1 == uint(this.bigLevelList[_loc3_].id))
            {
               return this.bigLevelList[_loc3_];
            }
            _loc3_++;
         }
         return null;
      }
      
      public function get levelidList() : Vector.<uint>
      {
         return this._levelidList;
      }
      
      public function get currentSmallLevelData() : SmallLevelData
      {
         return this._currentSmallLevelData;
      }
      
      public function get currentBigLevelData() : BigLevelData
      {
         return this._currentBigLevelData;
      }
      
      public function set currentBigLevelData(param1:BigLevelData) : void
      {
         this._currentBigLevelData = param1;
      }
      
      public function set currentSmallLevelData(param1:SmallLevelData) : void
      {
         this._currentSmallLevelData = param1;
      }
      
      public function get challengeNumEachData() : uint
      {
         return this._challengeNumEachData;
      }
      
      public function get MaxBuyNumEachDay() : uint
      {
         return this._MaxBuyNumEachDay;
      }
      
      public function get MaxValue() : uint
      {
         return this._MaxValue;
      }
      
      public function get elementStone() : uint
      {
         return this._elementStone;
      }
      
      public function set elementStone(param1:uint) : void
      {
         this.dispatchEvent(new Event(EVT_STONE_INFO_CHANGE));
      }
      
      public function get energyStone() : uint
      {
         return this._energyStone;
      }
      
      public function set energyStone(param1:uint) : void
      {
         this.dispatchEvent(new Event(EVT_STONE_INFO_CHANGE));
      }
      
      public function get emoyinziStone() : uint
      {
         return this._emoyinziStone;
      }
      
      public function set emoyinziStone(param1:uint) : void
      {
         this.dispatchEvent(new Event(EVT_STONE_INFO_CHANGE));
      }
   }
}

