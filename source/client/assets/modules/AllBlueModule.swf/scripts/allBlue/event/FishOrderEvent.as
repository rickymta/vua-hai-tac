package allBlue.event
{
   import flash.events.Event;
   
   public class FishOrderEvent extends Event
   {
      
      public static const BREED_FISH:String = "BreedFish";
      
      public static const PROTECTED_FISH:String = "ProtectedFish";
      
      public static const GET_FISH:String = "GetFish";
      
      public static const OPEN_ORDER:String = "OpenOrder";
      
      public static const ENTER_FRIEND_HOME:String = "EnterFriendHome";
      
      public static const ENTER_FRIEND_STEAL:String = "EnterFriendSteal";
      
      public static const ENTER_FRIEND_WILL:String = "EnterFriendWill";
      
      private var _orderId:int;
      
      private var _fishId:int;
      
      public function FishOrderEvent(param1:String, param2:int = 0, param3:int = 0)
      {
         super(param1,false,false);
         this._orderId = param2;
         this._fishId = param3;
      }
      
      public function get orderId() : int
      {
         return this._orderId;
      }
      
      public function get fishId() : int
      {
         return this._fishId;
      }
      
      override public function clone() : Event
      {
         return new FishOrderEvent(type,this.orderId,this.fishId);
      }
      
      override public function toString() : String
      {
         return formatToString("FishOrderEvent","orderId","fishId");
      }
   }
}

