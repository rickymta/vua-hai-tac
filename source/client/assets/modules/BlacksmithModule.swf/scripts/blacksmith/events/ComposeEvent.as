package blacksmith.events
{
   import flash.events.Event;
   
   public class ComposeEvent extends Event
   {
      
      public static const COMPOSE:String = "compose";
      
      private var _composeID:int;
      
      public function ComposeEvent(param1:String, param2:int)
      {
         this._composeID = param2;
         super(param1);
      }
      
      public function get composeID() : int
      {
         return this._composeID;
      }
      
      override public function clone() : Event
      {
         return new ComposeEvent(type,this._composeID);
      }
   }
}

