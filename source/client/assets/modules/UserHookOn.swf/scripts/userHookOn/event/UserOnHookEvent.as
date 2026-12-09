package userHookOn.event
{
   import flash.events.Event;
   
   public class UserOnHookEvent extends Event
   {
      
      public static const SPEEDUP_HALF_HOUR:String = "speedupHalfHour";
      
      public static const SPEEDUP_FAST:String = "speedupFast";
      
      public static const UPGRADE_PRACTICE:String = "upgradePractice";
      
      public static const GET_EXPS:String = "getExps";
      
      public static const GET_EXPS_COMPLETE:String = "getExpsComplete";
      
      public function UserOnHookEvent(param1:String)
      {
         super(param1,false,false);
      }
      
      override public function clone() : Event
      {
         return new UserOnHookEvent(type);
      }
      
      override public function toString() : String
      {
         return formatToString("UserHookOnEvent");
      }
   }
}

