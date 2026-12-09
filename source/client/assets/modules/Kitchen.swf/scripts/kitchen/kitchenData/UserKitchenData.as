package kitchen.kitchenData
{
   import flash.utils.Dictionary;
   
   public class UserKitchenData
   {
      
      public var userCookLevel:int;
      
      public var surplusTimes:int;
      
      public var surGoldCookTimes:int;
      
      public var curSkilledValue:int;
      
      public var skilledTotal:int;
      
      public var coolTime:int;
      
      public var dishListData:Array;
      
      public var criticalNeedGold:int;
      
      public var onceMakeNeedGold:int;
      
      public var moreGoldTimes:int;
      
      public var moreMakeNeedGold:int;
      
      public var isCookAll:Boolean;
      
      public var isCrit:Boolean;
      
      private var _uid:int;
      
      private var _va_kitchen_info:Object;
      
      private var dishDic:Dictionary;
      
      public function UserKitchenData()
      {
         super();
      }
      
      public function parseData(param1:Object) : void
      {
         var _loc2_:* = undefined;
         for(_loc2_ in param1)
         {
            this["_" + _loc2_] = param1[_loc2_];
         }
         this.parseKitchenInfo(this._va_kitchen_info.stock);
      }
      
      private function parseKitchenInfo(param1:Object) : void
      {
         var _loc2_:* = undefined;
         for(_loc2_ in param1)
         {
            this.dishDic[_loc2_] = param1[_loc2_];
         }
      }
      
      public function getDishDataByID(param1:int) : void
      {
      }
   }
}

