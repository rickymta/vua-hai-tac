package WorldResBattleList.events
{
   import flash.events.Event;
   
   public class BattleFieldEvent extends Event
   {
      
      public static const ENTER:String = "enter";
      
      public static const LEAVE:String = "leave";
      
      public static const JOIN_CHALLENGE:String = "joinChallenge";
      
      public static const VOTE_ATTACK:String = "voteAttack";
      
      public static const VOTE_DEFEND:String = "voteDefend";
      
      public static const INSPIRE_GOLD:String = "inspireGold";
      
      public static const INSPIRE_EXPERIENCE:String = "inspireExperience";
      
      public static const GOLDOPENFLAG:String = "btnGoldOpenFlag";
      
      private var _resourceId:int;
      
      private var _isFlower:Boolean;
      
      public function BattleFieldEvent(param1:String, param2:int = -1, param3:Boolean = false)
      {
         super(param1,false,false);
         this._resourceId = param2;
         this._isFlower = param3;
      }
      
      public function get resourceId() : int
      {
         return this._resourceId;
      }
      
      public function get isFlower() : Boolean
      {
         return this._isFlower;
      }
      
      override public function clone() : Event
      {
         return new BattleFieldEvent(type,this.resourceId,this.isFlower);
      }
      
      override public function toString() : String
      {
         return formatToString("BattleFieldEvent","resourceId","isFlower");
      }
   }
}

