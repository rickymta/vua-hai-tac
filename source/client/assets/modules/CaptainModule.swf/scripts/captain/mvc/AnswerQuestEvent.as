package captain.mvc
{
   import flash.events.Event;
   
   public class AnswerQuestEvent extends Event
   {
      
      public static const ANSWER:String = "answer";
      
      private var _questID:int;
      
      private var _answer:int;
      
      private var _index:int;
      
      public function AnswerQuestEvent(param1:int, param2:int, param3:int, param4:String, param5:Boolean = false, param6:Boolean = false)
      {
         this._questID = param1;
         this._answer = param2;
         this._index = param3;
         super(param4,param5,param6);
      }
      
      override public function clone() : Event
      {
         return new AnswerQuestEvent(this._questID,this._answer,this._index,type,bubbles,cancelable);
      }
      
      override public function toString() : String
      {
         return formatToString("AnswerQuestEvent","type","bubbles","cancelable","eventPhase");
      }
      
      public function get questID() : int
      {
         return this._questID;
      }
      
      public function get answer() : int
      {
         return this._answer;
      }
      
      public function get index() : int
      {
         return this._index;
      }
   }
}

