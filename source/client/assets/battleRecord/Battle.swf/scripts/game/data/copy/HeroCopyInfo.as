package game.data.copy
{
   import flash.events.EventDispatcher;
   import flash.utils.Dictionary;
   import game.xmlParsers.copy.AbstractCopy;
   import game.xmlParsers.copy.Army;
   import game.xmlParsers.copy.CopyManager;
   
   public class HeroCopyInfo extends EventDispatcher
   {
      
      private var _requiredHeroID:int;
      
      public var _firstPass:Boolean;
      
      public var isPassed:Boolean;
      
      public var _coins:int;
      
      private var _buyCoinTimes:int;
      
      public const MAX_APPRAISE:int = 1;
      
      public const MIN_APPRAISE:int = 9;
      
      protected var _defeatArmyIDs:Array;
      
      protected var _defeatMap:Dictionary;
      
      protected var _appraisalMap:Dictionary;
      
      protected var $bornArmies:Array;
      
      private var _copyId:int;
      
      public function HeroCopyInfo(param1:Object)
      {
         super(this);
         this._defeatMap = new Dictionary();
         this._appraisalMap = new Dictionary();
         this.setProperData(param1,true);
      }
      
      public function get requiredHeroID() : int
      {
         return this._requiredHeroID;
      }
      
      public function set requiredHeroID(param1:int) : void
      {
         this._requiredHeroID = param1;
      }
      
      public function getIsFirstPass() : Boolean
      {
         if(this._firstPass)
         {
            this._firstPass = false;
            return true;
         }
         return false;
      }
      
      public function get progressComplete() : Boolean
      {
         return this.progress == 100;
      }
      
      public function get copyID() : int
      {
         return this._copyId;
      }
      
      public function get defeatArmyIDs() : Array
      {
         return this._defeatArmyIDs;
      }
      
      public function hasArmy(param1:uint) : Boolean
      {
         return Boolean(this.copy.armies.indexOf(param1));
      }
      
      public function get copy() : AbstractCopy
      {
         return CopyManager.getHeroCopy(this.copyID);
      }
      
      public function get progress() : Number
      {
         var _loc1_:Array = this._defeatArmyIDs.slice();
         _loc1_ = _loc1_.filter(this.filterCorps);
         return int(_loc1_.length * 100 / this.copy.armies.length);
      }
      
      private function filterCorps(param1:Number, param2:int, param3:Array) : Boolean
      {
         return param1 > 300000;
      }
      
      protected function getCopyBornArmies() : Array
      {
         return [];
      }
      
      public function getBornList() : Array
      {
         var _loc3_:int = 0;
         var _loc1_:Array = [];
         var _loc2_:Array = this.copy.armies;
         for each(_loc3_ in _loc2_)
         {
            if(!CopyManager.getArmy(_loc3_).borned)
            {
               _loc1_.push(_loc3_);
            }
         }
         return _loc1_;
      }
      
      public function setProperData(param1:Object, param2:Boolean = false) : void
      {
         var defeat_id_times:Object;
         var key:String = null;
         var protoData:Object = param1;
         var setBornArmy:Boolean = param2;
         this._buyCoinTimes = protoData.copyInfo.buy_coin_times;
         this._coins = protoData.copyInfo.coins;
         this._copyId = protoData.copyInfo.copy_id;
         this.isPassed = protoData.copyInfo.is_over;
         defeat_id_times = protoData.copyInfo.va_copy_info.defeat_id_times;
         this._defeatArmyIDs = [];
         setBornArmy && (this.$bornArmies = this.getCopyBornArmies());
         for(key in defeat_id_times)
         {
            this._defeatArmyIDs.push(key);
            try
            {
               CopyManager.getArmy(int(key)).borned = true;
               CopyManager.getArmy(int(key)).defeated = true;
            }
            catch(err:Error)
            {
               CopyManager.getCopyTeam(int(key)).borned = true;
            }
            this._defeatMap[key] = defeat_id_times[key];
            setBornArmy && this.$bornArmies.splice(this.$bornArmies.indexOf(key),1);
         }
      }
      
      public function getDefeatArmyTimes(param1:uint) : uint
      {
         if(!this.hasArmy(param1))
         {
            throw new Error("副本中没有这个部队:" + param1);
         }
         return this._defeatMap[param1];
      }
      
      public function getAppraisal(param1:uint) : int
      {
         if(!this.hasArmy(param1))
         {
            throw new Error("副本中没有这个部队:" + param1);
         }
         return this._appraisalMap[param1];
      }
      
      public function defeatArmy(param1:uint, param2:int) : void
      {
         var _loc3_:int = 0;
         var _loc4_:String = param1.toString();
         if(isNaN(this._defeatMap[param1]))
         {
            this._defeatMap[param1] = 1;
         }
         else
         {
            ++this._defeatMap[param1];
         }
         if(isNaN(this._appraisalMap[param1]))
         {
            this._appraisalMap[param1] = this.MIN_APPRAISE;
         }
         this._appraisalMap[param1] = Math.min(this._appraisalMap[param1],param2);
         var _loc5_:Army = CopyManager.getArmy(param1);
         if(this._defeatArmyIDs.indexOf(_loc4_) == -1)
         {
            this._defeatArmyIDs.push(_loc4_);
            this.$bornArmies.concat(_loc5_.nextViewArmies);
            this.$bornArmies.concat(_loc5_.nextViewCorps);
            if(this.progressComplete)
            {
               this._firstPass = true;
            }
            this.isPassed = true;
         }
      }
   }
}

