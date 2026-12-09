package kitchen.event
{
   import flash.events.Event;
   import flash.geom.Point;
   
   public class DishEvent extends Event
   {
      
      public static const COOK:String = "Cook";
      
      public static const NORMAL_COOK_DISH:String = "NormalCookDish";
      
      public static const GOLD_COOK_DISH:String = "GoldCookDish";
      
      public static const MORE_GOLD_COOK_DISH:String = "MoreGoldCookDish";
      
      public static const SELL_DISH:String = "SellDish";
      
      public static const CLEAR_COOL_TIME:String = "ClearCoolTime";
      
      public static const COOL_TIME_COMPLETE:String = "CoolTimeComplete";
      
      public static const PLAY_COMPLETE:String = "PlayComplete";
      
      private var _dishId:int = 0;
      
      private var _dishPoint:Point;
      
      public function DishEvent(param1:String, param2:int, param3:Point)
      {
         super(param1,false,false);
         this._dishId = param2;
         this._dishPoint = param3;
      }
      
      public function get dishId() : int
      {
         return this._dishId;
      }
      
      public function get dishPoint() : Point
      {
         return this._dishPoint;
      }
      
      override public function clone() : Event
      {
         return new DishEvent(type,this.dishId,this.dishPoint);
      }
      
      override public function toString() : String
      {
         return formatToString("DishEvent","dishId","dishPoint");
      }
   }
}

