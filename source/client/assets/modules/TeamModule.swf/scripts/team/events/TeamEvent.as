package team.events
{
   import flash.events.Event;
   
   public class TeamEvent extends Event
   {
      
      public static const JOIN:String = "join";
      
      public static const CREATE:String = "create";
      
      public static const DISMISS:String = "dismiss";
      
      public static const KICKOUT:String = "kickout";
      
      public static const QUIT:String = "quit";
      
      public static const LEAVE:String = "leave";
      
      public static const SETAUTOSTART:String = "setAutoStart";
      
      public static const START:String = "start";
      
      public static const MEMBER_ORDER_CHANGE:String = "memberOrderChange";
      
      public static const SHOUT:String = "shout";
      
      public static const BACK:String = "back";
      
      public static const NO_TIMES:String = "noTimes";
      
      public static const CREAT_ROBOT:String = "creatRobot";
      
      private var _teamId:int;
      
      private var _isAutoStart:Boolean;
      
      private var _uid:int;
      
      private var _originalIndex:uint;
      
      private var _targetIndex:uint;
      
      public function TeamEvent(param1:String, param2:int = -1, param3:Boolean = false, param4:int = -1, param5:uint = 0, param6:uint = 0)
      {
         super(param1,false,false);
         this._teamId = param2;
         this._isAutoStart = param3;
         this._uid = param4;
         this._originalIndex = param5;
         this._targetIndex = param6;
      }
      
      public function get teamId() : int
      {
         return this._teamId;
      }
      
      public function get isAutoStart() : Boolean
      {
         return this._isAutoStart;
      }
      
      public function get uid() : int
      {
         return this._uid;
      }
      
      public function get originalIndex() : int
      {
         return this._originalIndex;
      }
      
      public function get targetIndex() : int
      {
         return this._targetIndex;
      }
      
      override public function clone() : Event
      {
         return new TeamEvent(type,this.teamId,this.isAutoStart,this.uid,this.originalIndex,this.targetIndex);
      }
      
      override public function toString() : String
      {
         return formatToString("TeamEvent","teamId","isAutoStart","uid","originalIndex","targetIndex");
      }
   }
}

