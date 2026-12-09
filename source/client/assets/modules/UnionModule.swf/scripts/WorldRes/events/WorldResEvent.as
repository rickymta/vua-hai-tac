package WorldRes.events
{
   import flash.events.Event;
   
   public class WorldResEvent extends Event
   {
      
      public static const ATTACK:String = "attack";
      
      public static const OPEN_SIGNUP_WIN:String = "openSignupWin";
      
      private var _resId:int;
      
      private var _canAttackLevel:int;
      
      public function WorldResEvent(param1:String, param2:int = -1, param3:int = -1)
      {
         super(param1,false,false);
         this._resId = param2;
         this._canAttackLevel = param3;
      }
      
      public function get resId() : int
      {
         return this._resId;
      }
      
      public function get canAttackLevel() : int
      {
         return this._canAttackLevel;
      }
      
      override public function clone() : Event
      {
         return new WorldResEvent(type,this.resId,this.canAttackLevel);
      }
      
      override public function toString() : String
      {
         return formatToString("WorldResEvent","resId","canAttackLevel");
      }
   }
}

