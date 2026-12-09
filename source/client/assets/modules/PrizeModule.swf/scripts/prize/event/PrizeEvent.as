package prize.event
{
   import flash.events.Event;
   
   public class PrizeEvent extends Event
   {
      
      public static const SELECT_COPY:String = "SelectCopy";
      
      public static const SELECT_BOX:String = "SelectBox";
      
      public static const GET_PRIZE:String = "GetPrize";
      
      private var _selectId:int;
      
      public function PrizeEvent(param1:String, param2:int)
      {
         super(param1);
         this._selectId = param2;
      }
      
      public function get selectId() : int
      {
         return this._selectId;
      }
      
      override public function clone() : Event
      {
         return new PrizeEvent(type,this.selectId);
      }
      
      override public function toString() : String
      {
         return formatToString("PrizeEvent","selectId");
      }
   }
}

