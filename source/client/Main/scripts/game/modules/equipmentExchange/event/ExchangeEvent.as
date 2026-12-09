package game.modules.equipmentExchange.event
{
   import flash.events.Event;
   import flash.geom.Point;
   
   public class ExchangeEvent extends Event
   {
      
      public static const EQUIPMENT_EXCHANGE:String = "EquipmentExchange";
      
      private var _itemTemId:int;
      
      private var _itemPoint:Point;
      
      public function ExchangeEvent(param1:String, param2:int, param3:Point = null)
      {
         super(param1,false,false);
         this._itemTemId = param2;
         this._itemPoint = param3;
      }
      
      public function get itemTemId() : int
      {
         return this._itemTemId;
      }
      
      public function get itemPoint() : Point
      {
         return this._itemPoint;
      }
      
      override public function clone() : Event
      {
         return new ExchangeEvent(type,this.itemTemId,this.itemPoint);
      }
      
      override public function toString() : String
      {
         return formatToString("ExchangeEvent","itemTemId","itemPoint");
      }
   }
}

