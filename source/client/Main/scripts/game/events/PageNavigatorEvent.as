package game.events
{
   import flash.events.Event;
   
   public class PageNavigatorEvent extends Event
   {
      
      public static const PAGE_CHANGE:String = "pageChange";
      
      private var _currentPage:uint;
      
      private var _name:String;
      
      public function PageNavigatorEvent(param1:String, param2:uint, param3:String = "", param4:Boolean = false, param5:Boolean = false)
      {
         super(param1,param4,param5);
         this._currentPage = param2;
         this._name = param3;
      }
      
      override public function clone() : Event
      {
         return new PageNavigatorEvent(type,this.currentPage,this.name,bubbles,cancelable);
      }
      
      override public function toString() : String
      {
         return formatToString("PageNavigatorEvent","type","bubbles","cancelable","eventPhase","currentPage","name");
      }
      
      public function get currentPage() : uint
      {
         return this._currentPage;
      }
      
      public function get name() : String
      {
         return this._name;
      }
   }
}

