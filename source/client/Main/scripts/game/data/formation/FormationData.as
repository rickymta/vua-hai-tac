package game.data.formation
{
   import flash.utils.Dictionary;
   
   public class FormationData
   {
      
      private var _info:XML;
      
      private var _openSort:Array;
      
      private var _openPositionLv:Array;
      
      private var _level:int;
      
      private var _heroList:Array;
      
      private var _step:int;
      
      private var _viewProperties:Array;
      
      private var _stepInfo:Dictionary;
      
      public function FormationData(param1:XML)
      {
         super();
         this._info = param1;
         this._openSort = String(param1.@openSort).split(",");
         this._openPositionLv = String(param1.@openPositionLv).split(",");
         this._viewProperties = String(param1.@viewProperties).split(",");
         this._stepInfo = new Dictionary();
      }
      
      public function setData(param1:Object) : void
      {
         this._heroList = [param1.hid1,param1.hid2,param1.hid3,param1.hid4,param1.hid5,param1.hid6,param1.hid7,param1.hid8,param1.hid9];
         this.level = param1.level;
         this.step = param1.layer;
      }
      
      public function get propertyTotalIncreaseValue() : int
      {
         return this.propertyBaseValue + this.level * this.propertyIncreaseValue;
      }
      
      public function get propertyIncreaseValue() : int
      {
         return this._info.@propertyIncreaseValue;
      }
      
      public function get propertyBaseValue() : int
      {
         return this._info.@propertyBaseValue;
      }
      
      public function get propertyID() : int
      {
         return this._info.@propertyID;
      }
      
      public function get level() : int
      {
         return this._level;
      }
      
      public function set level(param1:int) : void
      {
         this._level = param1;
      }
      
      public function get upGradeTableID() : int
      {
         return this._info.@upLvID;
      }
      
      public function get openSort() : Array
      {
         return this._openSort;
      }
      
      public function getSortsbyCurrentLv() : Array
      {
         var _loc1_:Array = [];
         var _loc2_:int = 0;
         while(_loc2_ < this.openPositionLv.length)
         {
            if(this.level < this.openPositionLv[_loc2_])
            {
               break;
            }
            _loc1_.push(this.openSort[_loc2_]);
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function hasHero() : Boolean
      {
         var filterFun:Function = null;
         filterFun = function(param1:*, param2:int, param3:Array):Boolean
         {
            return param1 != "0";
         };
         var heros:Array = this.heroList.filter(filterFun);
         return Boolean(heros) && Boolean(heros.length);
      }
      
      public function get openPositionLv() : Array
      {
         return this._openPositionLv;
      }
      
      public function get viewProperties() : Array
      {
         return this._viewProperties;
      }
      
      public function get heroList() : Array
      {
         return this._heroList;
      }
      
      public function clearHero(param1:int) : void
      {
         var _loc2_:int = 0;
         while(_loc2_ < this._heroList.length)
         {
            if(this._heroList[_loc2_] == param1)
            {
               this._heroList[_loc2_] = 0;
               return;
            }
            _loc2_++;
         }
      }
      
      public function hasHeroByID(param1:int) : Boolean
      {
         var _loc2_:Vector.<int> = Vector.<int>(this.heroList);
         return _loc2_.indexOf(param1) != -1 && param1 != 0;
      }
      
      public function set heroList(param1:Array) : void
      {
         this._heroList = param1;
      }
      
      public function get formationID() : int
      {
         return int(this._info.@id) || 0;
      }
      
      public function get name() : String
      {
         return this._info.@name;
      }
      
      public function get desc() : String
      {
         return this._info.@description;
      }
      
      public function get icon() : String
      {
         return this._info.@icon || "0";
      }
      
      public function get icon1() : String
      {
         return this._info.@icon1;
      }
      
      public function get icon2() : String
      {
         return this._info.@icon2;
      }
      
      public function get icon3() : String
      {
         return this._info.@icon3;
      }
      
      public function get icon4() : String
      {
         return this._info.@icon4;
      }
      
      public function get icon5() : String
      {
         return this._info.@icon5;
      }
      
      public function get openStep() : Array
      {
         return String(this._info.@openStep).split("|");
      }
      
      public function get maxStep() : int
      {
         return this._info.@maxStep;
      }
      
      public function getOpenSealNum(param1:int) : int
      {
         var _loc2_:int = param1;
         var _loc3_:int = int(this.openStep.length);
         while(_loc2_ < _loc3_)
         {
            if(this._step < this.openStep[_loc2_])
            {
               break;
            }
            _loc2_++;
         }
         return _loc2_;
      }
      
      public function getWakeOpenNum() : int
      {
         var _loc1_:int = int(this.wakeStep.length);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            if(this._step < this.wakeStep[_loc2_])
            {
               break;
            }
            _loc2_++;
         }
         return _loc2_;
      }
      
      public function get step() : int
      {
         return this._step;
      }
      
      public function set step(param1:int) : void
      {
         if(this._step == param1)
         {
            return;
         }
         this._step = param1;
         this.parseAffixInfo(this.getStepInfoByStep(this._step));
      }
      
      private function parseAffixInfo(param1:Array) : void
      {
         var _loc4_:Array = null;
         var _loc2_:int = int(param1.length);
         var _loc3_:String = "";
         this._stepInfo = new Dictionary();
         var _loc5_:int = 0;
         while(_loc5_ < _loc2_)
         {
            _loc4_ = param1[_loc5_].split("|");
            if(!this._stepInfo[int(_loc4_[0])])
            {
               this._stepInfo[int(_loc4_[0])] = 0;
            }
            this._stepInfo[int(_loc4_[0])] = this._stepInfo[int(_loc4_[0])] + Number(_loc4_[1]);
            _loc5_++;
         }
      }
      
      public function getStepInfoByStep(param1:int) : Array
      {
         return String(this._info.attribute("step" + param1)).split(",");
      }
      
      public function getStepProperties() : Dictionary
      {
         return this._stepInfo;
      }
      
      public function getStepPropertyByID(param1:int) : Number
      {
         return this._stepInfo[param1] ? Number(this._stepInfo[param1]) : 0;
      }
      
      public function get stepCostItem() : Array
      {
         return String(this._info.@stepCostItem).split("|");
      }
      
      public function get stepCostItemNum() : Array
      {
         return String(this._info.@stepCostItemsNum).split("|");
      }
      
      public function get stepCostExperience() : Array
      {
         return String(this._info.@costExperience).split("|");
      }
      
      public function get costItem() : int
      {
         return int(this._info.@costItem);
      }
      
      public function get costItemsNum() : Array
      {
         return String(this._info.@costItemsNum).split("|");
      }
      
      public function get costBelly() : Array
      {
         return String(this._info.@costBelly).split("|");
      }
      
      public function get costGold() : Array
      {
         return String(this._info.@costGold).split("|");
      }
      
      public function get maxStars() : Array
      {
         return String(this._info.@maxStars).split("|");
      }
      
      public function get wakeStep() : Array
      {
         return String(this._info.@wakeStep).split("|");
      }
      
      public function get wakeId() : Array
      {
         return String(this._info.@wakeId).split(",");
      }
   }
}

