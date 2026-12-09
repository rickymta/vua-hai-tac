package allBlue.dataManager
{
   import game.manager.XmlManager;
   
   public class AllBlueManager
   {
      
      private static var _instance:AllBlueManager;
      
      private var _xml:XMLList;
      
      public function AllBlueManager()
      {
         super();
         this._xml = XmlManager.allBlue.all_blue;
      }
      
      public static function get instance() : AllBlueManager
      {
         _instance = _instance || new AllBlueManager();
         return _instance;
      }
      
      public function getBellyNum() : int
      {
         return this._xml.@bellyNum;
      }
      
      public function getGoldNum() : int
      {
         return this._xml.@glodNum;
      }
      
      public function getBellySpend() : int
      {
         return this._xml.@bellySpend;
      }
      
      public function getGoldBaseGrade1() : int
      {
         return this._xml.@baseGoldGrade1;
      }
      
      public function getGoldGrowGrade1() : int
      {
         return this._xml.@growGoldGrade1;
      }
      
      public function getGoldBaseGrade2() : int
      {
         return this._xml.@baseGoldGrade2;
      }
      
      public function getGoldGrowGrade2() : int
      {
         return this._xml.@growGoldGrade2;
      }
      
      public function getMonsterId() : Array
      {
         return this._xml.@monsterNewId.split(",");
      }
      
      public function getMonsterSpeed() : Array
      {
         return this._xml.@fishSpeed.split(",");
      }
      
      public function getMonsterMaxNum() : int
      {
         return this._xml.@maxNum;
      }
      
      public function getMonsterLostTimes() : int
      {
         return this._xml.@lostTime;
      }
      
      public function getMarketGoldBase() : int
      {
         return this._xml.@marketBaseGold;
      }
      
      public function getMarketGoldGrow() : int
      {
         return this._xml.@marketGrowGold;
      }
      
      public function getDealNum() : int
      {
         return this._xml.@marketRechargeNum;
      }
      
      public function getBreedTimes() : int
      {
         return this._xml.@breedTimes;
      }
      
      public function getOpenOrderGold1() : int
      {
         return this._xml.@openOrderGold1;
      }
      
      public function getOpenOrderGold2() : int
      {
         return this._xml.@openOrderGold2;
      }
      
      public function getCatchBaseGold() : int
      {
         return this._xml.@catchBaseGold;
      }
      
      public function getCatchGrowGold() : int
      {
         return this._xml.@catchGrowGold;
      }
      
      public function getResetKrillGold() : int
      {
         return this._xml.@resetKrillGold;
      }
      
      public function getBaseKrillNum() : int
      {
         return this._xml.@baseKrillNum;
      }
      
      public function getWillTimesDay() : int
      {
         return this._xml.@willTimesDay;
      }
      
      public function getWillTimesOrder() : int
      {
         return this._xml.@willTimesOrder;
      }
      
      public function getWillReduceTime() : int
      {
         return this._xml.@willReduceTime;
      }
      
      public function getStealTimesOrder() : int
      {
         return this._xml.@stealTimesOrder;
      }
      
      public function getOpenProtectedGold() : int
      {
         return this._xml.@openProtectedGold;
      }
      
      public function getStealTimesDay() : int
      {
         return this._xml.@stealTimesDay;
      }
      
      public function getAppFishIds() : Array
      {
         return this._xml.@seaFishIds.split(",");
      }
      
      public function getWillBaseBelly() : int
      {
         return this._xml.@wishGetBelly;
      }
      
      public function getFishNumById(param1:int) : int
      {
         switch(param1)
         {
            case 200010:
               return 2;
            case 200008:
               return 3;
            case 200004:
               return 3;
            case 200005:
               return 3;
            case 200002:
               return 5;
            case 200006:
               return 3;
            case 200007:
               return 2;
            case 200009:
               return 3;
            case 200003:
               return 5;
            case 200001:
               return 5;
            default:
               return 0;
         }
      }
      
      public function getFishIconUrl(param1:int, param2:int) : String
      {
         var _loc4_:String = null;
         var _loc5_:Array = null;
         var _loc3_:Array = this._xml.@seaFishIds.split(",");
         for each(_loc4_ in _loc3_)
         {
            _loc5_ = _loc4_.split("|");
            if(_loc5_[0] == param1)
            {
               if(param2 == 1)
               {
                  return _loc5_[1];
               }
               if(param2 == 2)
               {
                  return _loc5_[2];
               }
               if(param2 == 3)
               {
                  return _loc5_[3];
               }
            }
         }
         return null;
      }
      
      public function getDoubleBreedCost() : int
      {
         return int(this._xml.@doubleBreed);
      }
      
      public function getDoubleOpenLv() : int
      {
         return int(this._xml.@doubleOpenLv);
      }
      
      public function getDonateLevelLimit() : String
      {
         var _loc1_:XML = XmlManager.getXml("allblue_levelup").children()[0];
         return _loc1_.@levelLimit;
      }
      
      public function getGoldWinner() : int
      {
         var _loc1_:XML = XmlManager.getXml("allblue_levelup").children()[0];
         return int(_loc1_.@torpedoGoldCost);
      }
      
      public function getDoanteByGold() : int
      {
         var _loc1_:XML = XmlManager.getXml("allblue_levelup").children()[0];
         return int(_loc1_.@goldContributeCost);
      }
      
      public function getUpgradeNeedPoint(param1:int) : int
      {
         var _loc4_:String = null;
         var _loc5_:Array = null;
         var _loc2_:XML = XmlManager.getXml("allblue_levelup").children()[0];
         var _loc3_:Array = String(_loc2_.@leveuplScore).split(",");
         for each(_loc4_ in _loc3_)
         {
            _loc5_ = _loc4_.split("|");
            if(int(_loc5_[0]) == param1 + 1)
            {
               return int(_loc5_[1]);
            }
         }
         return 0;
      }
      
      public function isMaxLevel(param1:int) : Boolean
      {
         var _loc2_:XML = XmlManager.getXml("allblue_levelup").children()[0];
         var _loc3_:Array = String(_loc2_.@leveuplScore).split(",");
         var _loc4_:int = int(_loc3_.length);
         var _loc5_:Array = String(_loc3_[_loc4_ - 1]).split("|");
         var _loc6_:int = int(_loc5_[0]);
         if(param1 < _loc6_)
         {
            return false;
         }
         return true;
      }
      
      public function getNormalCollectNumById(param1:int) : Array
      {
         var xml:XML = null;
         var step:int = param1;
         xml = XmlManager.getXml("allblue_collect").children().(@id == step)[0];
         if(!xml)
         {
            return null;
         }
         return String(xml.@normalCollectShow).split("|");
      }
      
      public function getLittleGoldCollectNumById(param1:int) : Array
      {
         var xml:XML = null;
         var step:int = param1;
         xml = XmlManager.getXml("allblue_collect").children().(@id == step)[0];
         if(!xml)
         {
            return null;
         }
         return String(xml.@goldCollectShow1).split("|");
      }
      
      public function getMoreGoldCollectNumById(param1:int) : Array
      {
         var xml:XML = null;
         var step:int = param1;
         xml = XmlManager.getXml("allblue_collect").children().(@id == step)[0];
         if(!xml)
         {
            return null;
         }
         return String(xml.@goldCollectShow2).split("|");
      }
      
      public function getDarkGoldNumById(param1:int, param2:int) : Array
      {
         var xml:XML = null;
         var arr:Array = null;
         var arr2:Array = null;
         var s:String = null;
         var level:int = param1;
         var type:int = param2;
         xml = XmlManager.getXml("allblue_collect").children().(@id == level)[0];
         if(!xml)
         {
            return null;
         }
         arr2 = [];
         switch(type)
         {
            case 1:
               if(xml.@darkNormalCollectShow == "")
               {
                  return null;
               }
               arr = String(xml.@darkNormalCollectShow).split(",");
               break;
            case 2:
               if(xml.@darkGoldCollectShow1 == "")
               {
                  return null;
               }
               arr = String(xml.@darkGoldCollectShow1).split(",");
               break;
            case 3:
               if(xml.@darkGoldCollectShow2 == "")
               {
                  return null;
               }
               arr = String(xml.@darkGoldCollectShow2).split(",");
         }
         if(arr)
         {
            for each(s in arr)
            {
               arr2.push(s.split("|"));
            }
         }
         return arr2;
      }
      
      public function getFishingGameNeedBelly(param1:int) : int
      {
         var _loc2_:XML = XmlManager.getXml("allblue_levelup").children()[0];
         var _loc3_:Array = String(_loc2_.@fishBelly).split("|");
         if(param1 == 1)
         {
            return int(_loc3_[0]);
         }
         return int(_loc3_[1]);
      }
      
      public function getFishingGamePoint() : Array
      {
         var _loc4_:String = null;
         var _loc1_:XML = XmlManager.getXml("allblue_levelup").children()[0];
         var _loc2_:Array = String(_loc1_.@fishScore).split(",");
         var _loc3_:Array = [];
         for each(_loc4_ in _loc2_)
         {
            _loc3_.push(int(_loc4_.split("|")[1]));
         }
         return _loc3_;
      }
      
      public function getFishingMultiple() : Number
      {
         var _loc1_:XML = XmlManager.getXml("allblue_levelup").children()[0];
         return Number(_loc1_.@winMultiple);
      }
   }
}

