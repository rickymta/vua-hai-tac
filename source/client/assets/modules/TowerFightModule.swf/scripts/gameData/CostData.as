package gameData
{
   public class CostData
   {
      
      public var goldBaseCost:uint;
      
      public var goldEachCost:uint;
      
      public var bellyEachCost:uint;
      
      public var bellyBaseCost:uint;
      
      public var MaxValue:uint;
      
      public function CostData()
      {
         super();
      }
      
      public function prase(param1:String, param2:String) : void
      {
         var _loc3_:Array = null;
         var _loc4_:Array = null;
         if(Boolean(param1) && Boolean(param2))
         {
            _loc3_ = param1.split("|");
            if(Boolean(_loc3_) && _loc3_.length == 2)
            {
               this.goldBaseCost = _loc3_[0];
               this.bellyBaseCost = _loc3_[1];
            }
            _loc4_ = param2.split("|");
            if((Boolean(_loc4_)) && _loc4_.length == 2)
            {
               this.goldEachCost = _loc4_[0];
               this.bellyEachCost = _loc4_[1];
            }
         }
      }
      
      public function getBellyCostWithNum(param1:uint) : uint
      {
         return this.bellyBaseCost + (param1 - 1) * this.bellyEachCost;
      }
      
      public function getGoldCostWithNum(param1:uint) : uint
      {
         var _loc2_:uint = this.goldBaseCost + (param1 - 1) * this.goldEachCost;
         if(_loc2_ > this.MaxValue)
         {
            _loc2_ = this.MaxValue;
         }
         return _loc2_;
      }
      
      public function get onlyCostGold() : Boolean
      {
         if(this.bellyBaseCost == 0 && this.bellyEachCost == 0 && (this.goldBaseCost > 0 || this.goldEachCost > 0))
         {
            return true;
         }
         return true;
      }
   }
}

