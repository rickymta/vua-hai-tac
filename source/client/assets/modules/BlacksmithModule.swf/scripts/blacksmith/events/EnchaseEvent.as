package blacksmith.events
{
   import flash.events.Event;
   
   public class EnchaseEvent extends Event
   {
      
      public static const ENCHASE:String = "enchase";
      
      public static const SPLIT:String = "split";
      
      public var equipmentID:int;
      
      public var gemID:int;
      
      public var position:int;
      
      public function EnchaseEvent(param1:String)
      {
         super(param1);
      }
      
      override public function clone() : Event
      {
         var _loc1_:EnchaseEvent = new EnchaseEvent(type);
         _loc1_.equipmentID = this.equipmentID;
         _loc1_.gemID = this.gemID;
         _loc1_.position = this.position;
         return _loc1_;
      }
      
      override public function toString() : String
      {
         return formatToString("EnchaseEvent","equipmentID","gemID","position");
      }
   }
}

