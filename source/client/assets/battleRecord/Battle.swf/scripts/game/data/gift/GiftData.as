package game.data.gift
{
   import flash.events.EventDispatcher;
   import util.time.TimeManager;
   
   public class GiftData extends EventDispatcher
   {
      
      public var id:int;
      
      public var step:int;
      
      public var begin_time:Number;
      
      public var start_time:Number;
      
      public var accumulate_time:Number;
      
      public function GiftData(param1:Object)
      {
         var _loc2_:* = undefined;
         super();
         for(_loc2_ in param1)
         {
            this[_loc2_] = param1[_loc2_];
         }
         this.begin_time = TimeManager.getInstance().getTime();
      }
   }
}

