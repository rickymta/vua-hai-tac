package customEvent
{
   import controler.BattleConstNames;
   import flash.events.Event;
   
   public class BuffDebugEvent extends Event
   {
      
      private var _info:String;
      
      public function BuffDebugEvent()
      {
         super(BattleConstNames.EVENT_FOR_BUFF_DEBUG);
      }
      
      public function get info() : String
      {
         return this._info;
      }
      
      public function set info(param1:String) : void
      {
         this._info = param1;
      }
   }
}

