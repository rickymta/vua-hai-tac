package kitchen.kitchenData
{
   public class DishData
   {
      
      public var dishId:int;
      
      public var level:int;
      
      public var dishImgUrl:String;
      
      public var dishDesc:String;
      
      public var dishName:String;
      
      public var dishCost:int;
      
      public var dishUnitPrice:int;
      
      public var dishStockNum:int;
      
      public var dishExpAdd:int;
      
      public var criticalNeedGold:int;
      
      public var forceMakeNeedGold:int;
      
      public var surplusTimes:int;
      
      public var coolTime:int;
      
      private var _id:int;
      
      private var _num:int;
      
      public function DishData()
      {
         super();
      }
      
      public function get id() : int
      {
         return this._id;
      }
      
      public function set id(param1:int) : void
      {
         this._id = param1;
      }
      
      public function get num() : int
      {
         return this._num;
      }
      
      public function set num(param1:int) : void
      {
         this._num = param1;
      }
   }
}

