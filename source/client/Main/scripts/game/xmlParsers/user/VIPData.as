package game.xmlParsers.user
{
   import game.data.MainData;
   
   public class VIPData
   {
      
      private var _data:XMLList;
      
      public function VIPData(param1:XMLList)
      {
         super();
         this._data = param1;
      }
      
      public function getTalkRefreshTimes() : int
      {
         return this._data.@talkRefreshTimes;
      }
      
      public function getTreasureRefreshTimes() : int
      {
         return this._data.@treasureRefreshTimesAndGold.split("|")[0];
      }
      
      public function getTreasureRefreshGold() : int
      {
         return this._data.@treasureRefreshTimesAndGold.split("|")[1];
      }
      
      public function canAllFreshTalks() : Boolean
      {
         return this._data.@canFreshTalks.toString() == "1";
      }
      
      public function getFreeFreshGold() : int
      {
         return this._data.@TALKS_FREE_MODE;
      }
      
      public function getArchitectureListOpenNeedGoldBySlot(param1:int) : int
      {
         var _loc2_:Array = String(this._data.@openBuilding_gold).split(",");
         return String(_loc2_[param1 - 1]).split("|")[1];
      }
      
      public function getBuyExecutionNeedGold(param1:int) : int
      {
         var _loc2_:int = int(String(this._data.@buyExecution_goldNum).split("|")[1]);
         return _loc2_ * param1;
      }
      
      public function getTodayMaxBuyExecutionNum() : int
      {
         return int(String(this._data.@buyExecution_goldNum).split("|")[0]);
      }
      
      public function get rechargeValue() : int
      {
         return int(this._data.@rechargeValue);
      }
      
      public function isShowQuestionPrize() : Boolean
      {
         return Boolean(this._data.@isShowQuestionPrize == 1);
      }
      
      public function get openSlotneed() : Array
      {
         return String(this._data.@openSlotneed).split(",");
      }
      
      public function petCanGoldRapid() : Boolean
      {
         return Boolean(this._data.@petCanGoldrapid == 1);
      }
      
      public function getPetOpenSlotNeedGold(param1:int) : int
      {
         var _loc3_:String = null;
         var _loc2_:Array = String(this._data.@openSlotneed).split(",");
         for each(_loc3_ in _loc2_)
         {
            if(_loc3_.split("|")[0] == param1)
            {
               return _loc3_.split("|")[1];
            }
         }
         return -1;
      }
      
      public function getTransferVIP() : int
      {
         return int(this._data.@isOpenTransfer);
      }
      
      public function heroCanGoldRapid() : Boolean
      {
         return Boolean(this._data.@heroCanGoldrapid == 1);
      }
      
      public function getHeroOpenTrainSlotNeedGold(param1:int) : int
      {
         var _loc3_:String = null;
         var _loc2_:Array = String(this._data.@hero_openTrainSlot).split(",");
         for each(_loc3_ in _loc2_)
         {
            if(_loc3_.split("|")[0] == param1)
            {
               return _loc3_.split("|")[1];
            }
         }
         return -1;
      }
      
      public function getLockNum() : int
      {
         return String(this._data.@petLockSkill_num).split(",").length;
      }
      
      public function getLockNeedGoldByLockNum(param1:int) : int
      {
         var _loc3_:String = null;
         var _loc2_:Array = String(this._data.@petLockSkill_num).split(",");
         for each(_loc3_ in _loc2_)
         {
            if(_loc3_.split("|")[0] == param1)
            {
               return _loc3_.split("|")[1];
            }
         }
         return -1;
      }
      
      public function get hero_trainTime() : Array
      {
         return String(this._data.@hero_trainTime).split(",");
      }
      
      public function get hero_trainLv() : Array
      {
         return String(this._data.@hero_trainLv).split(",");
      }
      
      public function getHeroMaxTrainSlot() : int
      {
         return String(this._data.@hero_openTrainSlot).split(",").length;
      }
      
      public function getOpenBuilding_gold(param1:int) : int
      {
         return String(this._data.@openBuilding_gold).split(",")[param1 - 1].split("|")[1];
      }
      
      public function getBuildingNum() : int
      {
         return String(this._data.@openBuilding_gold).split(",").length;
      }
      
      public function getOpenMaxStrengthenRateNeedGold() : int
      {
         return int(this._data.@strengthenGold);
      }
      
      public function getSmeltGlodType() : Array
      {
         var _loc5_:Object = null;
         var _loc1_:Array = [];
         var _loc2_:Array = String(this._data.@smeltGoldType).split(",");
         var _loc3_:int = int(_loc2_.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = new Object();
            _loc5_.highProductType = _loc2_[_loc4_].split("|")[0];
            _loc5_.needGold = _loc2_[_loc4_].split("|")[1];
            _loc5_.addQuality = _loc2_[_loc4_].split("|")[2];
            _loc1_.push(_loc5_);
            _loc4_++;
         }
         return _loc1_;
      }
      
      public function openArtisonInfo() : Array
      {
         var _loc1_:Array = [];
         var _loc2_:Array = String(this._data.@openArtisonNum).split(",");
         var _loc3_:int = int(_loc2_.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc1_ = _loc2_[_loc4_].split("|");
            _loc4_++;
         }
         return _loc1_;
      }
      
      public function goldExploreInfo() : Array
      {
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc1_:Array = [];
         if(String(this._data.@openExploreScene) != "")
         {
            _loc2_ = String(this._data.@openExploreScene).split(",");
            _loc3_ = int(_loc2_.length);
            _loc4_ = 0;
            while(_loc4_ < _loc3_)
            {
               _loc1_.push(_loc2_[_loc4_].split(","));
               _loc4_++;
            }
         }
         return _loc1_;
      }
      
      public function getIsOpenAutoExplore() : Boolean
      {
         return int(this._data.@autoExplore) > 0 || MainData.getInstance().groupData.roleModle.level >= 80;
      }
      
      public function getGoldSailMaxNum() : int
      {
         return int(this._data.@max_goldSail_num);
      }
      
      public function getEquipFresh_CostByType(param1:int) : int
      {
         var _loc3_:String = null;
         var _loc2_:Array = String(this._data.@fresh_costgold).split(",");
         for each(_loc3_ in _loc2_)
         {
            if(_loc3_.split("|")[0] == param1)
            {
               return _loc3_.split("|")[1];
            }
         }
         return 0;
      }
      
      public function getGoldCookNum() : int
      {
         return int(this._data.@goldCookNum);
      }
      
      public function getArenaPlayMaxNum() : int
      {
         var _loc2_:Array = null;
         var _loc1_:String = this._data.@area_gold_num;
         if(Boolean(_loc1_) && _loc1_.indexOf("|") >= 0)
         {
            _loc2_ = _loc1_.split("|");
            return int(_loc2_[0]);
         }
         throw new Error("vip.xml 中area_gold_num 数据错误! 未包含 \'|\' 符号,找策划....");
      }
      
      public function getArenaBuyPlayTimeCost() : int
      {
         var _loc2_:Array = null;
         var _loc1_:String = this._data.@area_gold_num;
         if(Boolean(_loc1_) && _loc1_.indexOf("|") >= 0)
         {
            _loc2_ = _loc1_.split("|");
            return int(_loc2_[1]);
         }
         throw new Error("vip.xml 中area_gold_num 数据错误! 未包含 \'|\' 符号,找策划....");
      }
      
      public function getFreeSendGiftTime() : int
      {
         return int(this._data.@freeSendGiftTime);
      }
      
      public function getOpenMapNeedGold() : int
      {
         return int(this._data.@goldOpen);
      }
      
      public function getPotentialyTransferInfo() : Array
      {
         return String(this._data.@potentily_freeFreshNum).split("|");
      }
      
      public function getEliteCopyPassGold() : int
      {
         if(this._data.@eliteCopyPassGold.length() == 0)
         {
            throw new Error("vip表未配置精英本通关金币花费");
         }
         return int(this._data.@eliteCopyPassGold);
      }
      
      public function getCopyCanSkipMovie() : Boolean
      {
         return Boolean(int(this._data.@skipCopyBattle));
      }
      
      public function getStrongSkipMovie() : Boolean
      {
         return Boolean(int(this._data.@strongskip));
      }
      
      public function get depotSlotOpenNum() : int
      {
         return int(this._data.@depotSlotOpenNum);
      }
      
      public function get catchFishFreeTimes() : int
      {
         return int(this._data.@catchFreeTimes);
      }
      
      public function get addBreedTimes() : int
      {
         return int(this._data.@addBreedTimes);
      }
      
      public function get openSecondOrderFirstTime() : int
      {
         return int(this._data.@openSecondOrderFirstTime);
      }
      
      public function get vipPrisonGoldRewardNum() : int
      {
         return int(this._data.@vipPrisonGoldRewardNum);
      }
      
      public function get vipPrisonFreeRewardNum() : int
      {
         return int(this._data.@vipPrisonFreeRewardNum);
      }
      
      public function getTreasureSealTransferCost() : Array
      {
         return String(this._data.@Seal_freeFreshNum).split("|");
      }
      
      public function getChipNum() : int
      {
         return int(this._data.@chipNum);
      }
      
      public function getBindingChipNum() : int
      {
         return int(this._data.@bindingchipNum);
      }
      
      public function getRapidWayVip() : int
      {
         return int(this._data.@openRapidWayLevel);
      }
      
      public function getCardLuckyTimes() : Array
      {
         return String(this._data.@cardguessTimes).split("|");
      }
      
      public function getCruiseTimes() : int
      {
         return int(this._data.@cruiseNum);
      }
   }
}

