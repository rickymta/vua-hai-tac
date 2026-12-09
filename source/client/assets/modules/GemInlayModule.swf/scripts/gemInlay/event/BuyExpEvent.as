package gemInlay.event
{
   import flash.events.Event;
   
   public class BuyExpEvent extends Event
   {
      
      public static const BUY_GEM_EXP:String = "BUY_GEM_EXP";
      
      private var _gradeId:int;
      
      public function BuyExpEvent(param1:String, param2:int)
      {
         super(param1,false,false);
         this._gradeId = param2;
      }
      
      public function get gradeId() : int
      {
         return this._gradeId;
      }
      
      override public function clone() : Event
      {
         return new BuyExpEvent(type,this.gradeId);
      }
      
      override public function toString() : String
      {
         return formatToString("BuyExpEvent","gradeId");
      }
   }
}

