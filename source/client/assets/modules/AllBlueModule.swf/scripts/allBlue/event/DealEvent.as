package allBlue.event
{
   import flash.events.Event;
   
   public class DealEvent extends Event
   {
      
      public static const DEAL_ITEM:String = "DealItem";
      
      public static const REFRESH_ITEM:String = "RefreshItem";
      
      private var _tempId:int;
      
      public function DealEvent(param1:String, param2:int = 0)
      {
         super(param1,false,false);
         this._tempId = param2;
      }
      
      public function get tempId() : int
      {
         return this._tempId;
      }
      
      override public function clone() : Event
      {
         return new DealEvent(type,this.tempId);
      }
      
      override public function toString() : String
      {
         return formatToString("DealEvent","tempId");
      }
   }
}

