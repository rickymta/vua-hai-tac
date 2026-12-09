package game.modules.user.event
{
   import flash.events.Event;
   
   public class HeroEquipDropEvent extends Event
   {
      
      public static const HERO_EQUIP_DROP_EVENT:String = "HeroEquipDropEvent";
      
      private var _data:Object;
      
      public function HeroEquipDropEvent()
      {
         super(HERO_EQUIP_DROP_EVENT);
      }
      
      override public function clone() : Event
      {
         var _loc1_:HeroEquipDropEvent = new HeroEquipDropEvent();
         _loc1_.data = this.data;
         return _loc1_;
      }
      
      override public function toString() : String
      {
         return formatToString("HeroEquipDropEvent","type","bubbles","cancelable","eventPhase");
      }
      
      public function get data() : Object
      {
         return this._data;
      }
      
      public function set data(param1:Object) : void
      {
         this._data = param1;
      }
   }
}

