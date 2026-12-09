package game.data.copy
{
   import flash.events.EventDispatcher;
   import flash.utils.Dictionary;
   import game.xmlParsers.copy.AbstractCopy;
   import game.xmlParsers.copy.CopyManager;
   
   public class AbstractCopyInfo extends EventDispatcher
   {
      
      public const MAX_APPRAISE:int = 1;
      
      public const MIN_APPRAISE:int = 9;
      
      protected var _defeatMap:Dictionary;
      
      protected var _appraisalMap:Dictionary;
      
      protected var _defeatArmyIDs:Array;
      
      private var _copy_id:int;
      
      private var _raid_times:int;
      
      protected var $bornArmies:Array;
      
      protected var _firstPass:Boolean;
      
      public function AbstractCopyInfo(param1:Object)
      {
         super(this);
         this._defeatMap = new Dictionary();
         this._appraisalMap = new Dictionary();
         this.setProperData(param1,true);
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
      
      public function get raidTimes() : int
      {
         return this._raid_times;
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
         var prize:Object = null;
         var protoData:Object = param1;
         var setBornArmy:Boolean = param2;
         this._copy_id = protoData.copyInfo.copy_id;
         this._raid_times = protoData.copyInfo.raid_times;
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
            this._appraisalMap[key] = protoData.copyInfo.va_copy_info.id_appraisal[key];
            setBornArmy && this.$bornArmies.splice(this.$bornArmies.indexOf(key),1);
         }
         prize = protoData.copyInfo.va_copy_info.prize_ids;
      }
      
      public function get copyID() : int
      {
         return this._copy_id;
      }
      
      public function get defeatArmyIDs() : Array
      {
         return this._defeatArmyIDs;
      }
      
      public function get progress() : Number
      {
         var _loc1_:Number = 0;
         var _loc2_:Array = this._defeatArmyIDs.slice();
         _loc2_ = _loc2_.filter(this.filterCorps);
         _loc1_ = int(_loc2_.length * 100 / this.copy.armies.length);
         if(_loc1_ > 100)
         {
            _loc1_ = 100;
         }
         return _loc1_;
      }
      
      private function filterCorps(param1:Number, param2:int, param3:Array) : Boolean
      {
         return param1 < 100001 || param1 > 200000;
      }
      
      public function get passed() : Boolean
      {
         return this.progress == 100;
      }
      
      public function getDefeatArmyTimes(param1:uint) : uint
      {
         if(!this.hasArmy(param1))
         {
            throw new Error("副本中没有这个部队:" + param1);
         }
         return this._defeatMap[param1];
      }
      
      public function hasArmy(param1:uint) : Boolean
      {
         return Boolean(this.copy.armies.indexOf(param1));
      }
      
      public function get copy() : AbstractCopy
      {
         return null;
      }
      
      public function getAppraisal(param1:uint) : int
      {
         if(!this.hasArmy(param1))
         {
            throw new Error("副本中没有这个部队:" + param1);
         }
         return this._appraisalMap[param1];
      }
   }
}

