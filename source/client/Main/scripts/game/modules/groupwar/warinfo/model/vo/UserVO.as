package game.modules.groupwar.warinfo.model.vo
{
   public class UserVO
   {
      
      private var _attackLevel:int;
      
      private var _defendLevel:int;
      
      private var _groupId:int;
      
      private var _canJoinTime:Number;
      
      private var _readyTime:Number;
      
      private var _canInspreTime:Number;
      
      private var _extra:Object;
      
      private var _topN:Array;
      
      private var _honour:int;
      
      private var _score:int;
      
      private var _resource:int;
      
      private var _isAttack:Boolean;
      
      private var _isFirst:int;
      
      private var _winStreak:int;
      
      private var _isGroupA:Boolean;
      
      public function UserVO()
      {
         super();
      }
      
      public function get attackLevel() : int
      {
         return this._attackLevel;
      }
      
      public function set attackLevel(param1:int) : void
      {
         this._attackLevel = param1;
      }
      
      public function get defendLevel() : int
      {
         return this._defendLevel;
      }
      
      public function set defendLevel(param1:int) : void
      {
         this._defendLevel = param1;
      }
      
      public function get groupId() : int
      {
         return this._groupId;
      }
      
      public function set groupId(param1:int) : void
      {
         this._groupId = param1;
      }
      
      public function get canJoinTime() : Number
      {
         return this._canJoinTime;
      }
      
      public function set canJoinTime(param1:Number) : void
      {
         this._canJoinTime = param1;
      }
      
      public function get isAttack() : Boolean
      {
         return this._isAttack;
      }
      
      public function set isAttack(param1:Boolean) : void
      {
         this._isAttack = param1;
      }
      
      public function get extra() : Object
      {
         return this._extra;
      }
      
      public function set extra(param1:Object) : void
      {
         this._extra = param1;
      }
      
      public function get honour() : int
      {
         return this._honour;
      }
      
      public function set honour(param1:int) : void
      {
         this._honour = param1;
      }
      
      public function get score() : int
      {
         return this._score;
      }
      
      public function set score(param1:int) : void
      {
         this._score = param1;
      }
      
      public function get topN() : Array
      {
         return this._topN;
      }
      
      public function set topN(param1:Array) : void
      {
         this._topN = param1;
      }
      
      public function get isFirst() : int
      {
         return this._isFirst;
      }
      
      public function set isFirst(param1:int) : void
      {
         this._isFirst = param1;
      }
      
      public function get readyTime() : Number
      {
         return this._readyTime;
      }
      
      public function set readyTime(param1:Number) : void
      {
         this._readyTime = param1;
      }
      
      public function get resource() : int
      {
         return this._resource;
      }
      
      public function set resource(param1:int) : void
      {
         this._resource = param1;
      }
      
      public function get isGroupA() : Boolean
      {
         return this._isGroupA;
      }
      
      public function set isGroupA(param1:Boolean) : void
      {
         this._isGroupA = param1;
      }
      
      public function get canInspreTime() : Number
      {
         return this._canInspreTime;
      }
      
      public function set canInspreTime(param1:Number) : void
      {
         this._canInspreTime = param1;
      }
      
      public function get winStreak() : int
      {
         return this._winStreak;
      }
      
      public function set winStreak(param1:int) : void
      {
         this._winStreak = param1;
      }
   }
}

