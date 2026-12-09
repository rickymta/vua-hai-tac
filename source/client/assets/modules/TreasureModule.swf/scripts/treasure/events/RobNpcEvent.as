package treasure.events
{
   import flash.events.Event;
   import treasure.ui.Boat;
   
   public class RobNpcEvent extends Event
   {
      
      public static const ROBNPC:String = "robnpc";
      
      private var _boat:Boat;
      
      public function RobNpcEvent(param1:String, param2:Boat)
      {
         super(param1,false,false);
         this._boat = param2;
      }
      
      public function get boat() : Boat
      {
         return this._boat;
      }
      
      override public function clone() : Event
      {
         return new RobNpcEvent(type,this.boat);
      }
      
      override public function toString() : String
      {
         return formatToString("RobNpcEven","boat");
      }
   }
}

