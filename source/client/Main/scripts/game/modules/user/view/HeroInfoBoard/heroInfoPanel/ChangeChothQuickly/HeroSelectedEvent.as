package game.modules.user.view.HeroInfoBoard.heroInfoPanel.ChangeChothQuickly
{
   import flash.events.Event;
   
   public class HeroSelectedEvent extends Event
   {
      
      public static const HERO_SELECTED_EVENT:String = "HeroSelectedEvent";
      
      private var _uid:uint;
      
      private var _selected:Boolean;
      
      public function HeroSelectedEvent(param1:uint, param2:Boolean)
      {
         super(HERO_SELECTED_EVENT);
         this._uid = param1;
         this._selected = param2;
      }
      
      override public function clone() : Event
      {
         return new HeroSelectedEvent(this.uid,this.selected);
      }
      
      public function get uid() : uint
      {
         return this._uid;
      }
      
      public function get selected() : Boolean
      {
         return this._selected;
      }
   }
}

