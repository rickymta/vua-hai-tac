package blacksmith.events
{
   import flash.events.Event;
   
   public class RefreshEvent extends Event
   {
      
      public static const FIX:String = "fix";
      
      public static const RANDOM:String = "random";
      
      public static const FIX_AFFIRM:String = "fixAffirm";
      
      public static const RANDOM_AFFIRM:String = "randomAffirm";
      
      private var _equipmentID:int;
      
      private var _useType:int;
      
      public function RefreshEvent(param1:String, param2:int, param3:int = 1)
      {
         this._useType = param3;
         this._equipmentID = param2;
         super(param1);
      }
      
      public function get useType() : int
      {
         return this._useType;
      }
      
      public function get equipmentID() : int
      {
         return this._equipmentID;
      }
      
      override public function clone() : Event
      {
         return new RefreshEvent(type,this.equipmentID,this.useType);
      }
      
      override public function toString() : String
      {
         return formatToString("RefreshEvent","equipmentID");
      }
   }
}

