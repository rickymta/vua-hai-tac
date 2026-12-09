package treasure.events
{
   import flash.events.Event;
   
   public class TreasureEvent extends Event
   {
      
      public static const WILD_REFRESH:String = "wildRefresh";
      
      public static const OCEAN_REFRESH:String = "oceanRefresh";
      
      public static const SEARCH:String = "search";
      
      public static const LEAVE:String = "leave";
      
      public static const OPEN_CHOOSE_TREASURE_MAP:String = "openChooseTreasureMap";
      
      public static const OPEN_TREASURE_SHIP:String = "opentreasureship";
      
      public static const SELECT_TREASURE_MAP:String = "selectTreasureMap";
      
      public static const OPEN_EXCHANGE_HAT_CLOAD:String = "openExchangeHatCload";
      
      public static const IMMEDIATELY_ARRIVED:String = "immediatelyArrived";
      
      public static const IMMEDIATELY_ROB:String = "immediatelyRob";
      
      private var _treasureId:int;
      
      public function TreasureEvent(param1:String, param2:int = -1)
      {
         super(param1,false,false);
         this._treasureId = param2;
      }
      
      public function get treasureId() : int
      {
         return this._treasureId;
      }
      
      override public function clone() : Event
      {
         return new TreasureEvent(type,this._treasureId);
      }
      
      override public function toString() : String
      {
         return formatToString("TreasureEvent","treasureId");
      }
   }
}

