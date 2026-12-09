package tavern.mvc.events
{
   import flash.events.Event;
   import game.data.group.HeroDetailData;
   
   public class SelectedHeroEvent extends Event
   {
      
      public static const SELECTED_HERO_CHANGE:String = "selectedHeroChange";
      
      private var _hero:HeroDetailData;
      
      public function SelectedHeroEvent(param1:String, param2:HeroDetailData, param3:Boolean = false, param4:Boolean = false)
      {
         super(param1,param3,param4);
         this._hero = param2;
      }
      
      public function get hero() : HeroDetailData
      {
         return this._hero;
      }
      
      override public function clone() : Event
      {
         return new SelectedHeroEvent(type,this._hero,bubbles,cancelable);
      }
   }
}

