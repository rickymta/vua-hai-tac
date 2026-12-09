package kingPeakRank.mvc.event
{
   import flash.events.Event;
   
   public class KingPeakRankEvent extends Event
   {
      
      public static const DAY_CONTRIBUTION_LIST_CHANGE_PAGE:String = "DAY_CONTRIBUTION_LIST_CHANGE_PAGE";
      
      private var _param:Object;
      
      public function KingPeakRankEvent(param1:String, param2:Object = null, param3:Boolean = false, param4:Boolean = false)
      {
         this._param = param2;
         super(param1,param3,param4);
      }
      
      public function get param() : Object
      {
         return this._param;
      }
      
      public function set param(param1:Object) : void
      {
         this._param = param1;
      }
   }
}

