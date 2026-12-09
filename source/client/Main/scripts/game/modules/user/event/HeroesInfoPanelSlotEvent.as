package game.modules.user.event
{
   import flash.events.Event;
   import game.items.framework.items.Item;
   
   public class HeroesInfoPanelSlotEvent extends Event
   {
      
      public static const NAME:String = "HeroesInfoPanelSlotEvent";
      
      private var _item:Item;
      
      private var _equipClass:uint;
      
      private var _hid:uint;
      
      public function HeroesInfoPanelSlotEvent()
      {
         super(NAME);
      }
      
      override public function clone() : Event
      {
         var _loc1_:HeroesInfoPanelSlotEvent = new HeroesInfoPanelSlotEvent();
         _loc1_.item = this.item;
         return _loc1_;
      }
      
      override public function toString() : String
      {
         return formatToString("HeroesInfoPanelSlotEvent","type","bubbles","cancelable","eventPhase");
      }
      
      public function get item() : Item
      {
         return this._item;
      }
      
      public function set item(param1:Item) : void
      {
         this._item = param1;
      }
      
      public function get equipClass() : uint
      {
         return this._equipClass;
      }
      
      public function set equipClass(param1:uint) : void
      {
         this._equipClass = param1;
      }
      
      public function get hid() : uint
      {
         return this._hid;
      }
      
      public function set hid(param1:uint) : void
      {
         this._hid = param1;
      }
   }
}

