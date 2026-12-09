package treasure.events
{
   import flash.events.Event;
   
   public class RobEvent extends Event
   {
      
      public static const ROB:String = "rob";
      
      private var _uid:int;
      
      public function RobEvent(param1:String, param2:int)
      {
         super(param1,false,false);
         this._uid = param2;
      }
      
      public function get uid() : int
      {
         return this._uid;
      }
      
      override public function clone() : Event
      {
         return new RobEvent(type,this.uid);
      }
      
      override public function toString() : String
      {
         return formatToString("RobEvent","uid");
      }
   }
}

