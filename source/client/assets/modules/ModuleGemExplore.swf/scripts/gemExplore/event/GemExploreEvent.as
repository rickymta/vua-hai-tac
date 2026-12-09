package gemExplore.event
{
   import flash.events.Event;
   
   public class GemExploreEvent extends Event
   {
      
      public static const EXPLORE:String = "explore";
      
      public static const EXPLORE_ALL:String = "exploreAll";
      
      public static const GOLD_EXPLORE:String = "goldExplore";
      
      public static const SALE:String = "sale";
      
      public static const GET_ALL:String = "getAll";
      
      public static const GET_ONE:String = "getOne";
      
      public static const SALE_ALL:String = "saleAll";
      
      public static const CLOSE_EXPLORE:String = "closeExplore";
      
      public static const STOP_AUTO_EXPLORE:String = "stopAutoExplore";
      
      public static const GEM_EXCHANGE:String = "gemExchange";
      
      private var _itemId:Array;
      
      private var _pos:Array;
      
      public function GemExploreEvent(param1:String, param2:Array, param3:Array)
      {
         super(param1,false,false);
         this._itemId = param2;
         this._pos = param3;
      }
      
      public function get pos() : Array
      {
         return this._pos;
      }
      
      public function get itemId() : Array
      {
         return this._itemId;
      }
      
      override public function clone() : Event
      {
         return new GemExploreEvent(type,this.itemId,this.pos);
      }
      
      override public function toString() : String
      {
         return formatToString("GemExploreEvent","itemId","scenePos");
      }
   }
}

