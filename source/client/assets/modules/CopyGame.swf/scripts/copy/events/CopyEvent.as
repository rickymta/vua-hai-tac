package copy.events
{
   import flash.events.Event;
   
   public class CopyEvent extends Event
   {
      
      public static const ENTER_COPY:String = "enterCopy";
      
      public static const CHANGE_COPY:String = "changeCopy";
      
      private var _copyID:int;
      
      public function CopyEvent(param1:String, param2:int = 0)
      {
         super(param1);
         this._copyID = param2;
      }
      
      public function get copyID() : int
      {
         return this._copyID;
      }
      
      public function set copyID(param1:int) : void
      {
         this._copyID = param1;
      }
      
      override public function clone() : Event
      {
         return new CopyEvent(type,this.copyID);
      }
      
      override public function toString() : String
      {
         return formatToString("CopyEvent","copyID","copyID");
      }
   }
}

