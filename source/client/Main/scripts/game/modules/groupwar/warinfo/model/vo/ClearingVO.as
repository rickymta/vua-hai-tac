package game.modules.groupwar.warinfo.model.vo
{
   public class ClearingVO
   {
      
      private var _roundEnd:int;
      
      private var _winGroup:int;
      
      private var _resource1:int;
      
      private var _resource2:int;
      
      private var _rank:int;
      
      private var _score:int;
      
      private var _killNum:int;
      
      private var _honour:int;
      
      private var _belly:Number = 0;
      
      private var _prestige:int;
      
      private var _items:Array;
      
      private var _gold:Number = 0;
      
      private var _experience:int;
      
      private var _execution:int;
      
      private var _isAttack:Boolean;
      
      private var _state:int;
      
      private var _isGroupA:Boolean;
      
      public function ClearingVO()
      {
         super();
      }
      
      public function get rank() : int
      {
         return this._rank;
      }
      
      public function set rank(param1:int) : void
      {
         this._rank = param1;
      }
      
      public function get score() : int
      {
         return this._score;
      }
      
      public function set score(param1:int) : void
      {
         this._score = param1;
      }
      
      public function get killNum() : int
      {
         return this._killNum;
      }
      
      public function set killNum(param1:int) : void
      {
         this._killNum = param1;
      }
      
      public function get honour() : int
      {
         return this._honour;
      }
      
      public function set honour(param1:int) : void
      {
         this._honour = param1;
      }
      
      public function get belly() : Number
      {
         return this._belly;
      }
      
      public function set belly(param1:Number) : void
      {
         this._belly = param1;
      }
      
      public function get prestige() : int
      {
         return this._prestige;
      }
      
      public function set prestige(param1:int) : void
      {
         this._prestige = param1;
      }
      
      public function get items() : Array
      {
         return this._items;
      }
      
      public function set items(param1:Array) : void
      {
         this._items = param1;
      }
      
      public function get gold() : Number
      {
         return this._gold;
      }
      
      public function set gold(param1:Number) : void
      {
         this._gold = param1;
      }
      
      public function get experience() : int
      {
         return this._experience;
      }
      
      public function set experience(param1:int) : void
      {
         this._experience = param1;
      }
      
      public function get execution() : int
      {
         return this._execution;
      }
      
      public function set execution(param1:int) : void
      {
         this._execution = param1;
      }
      
      public function get roundEnd() : int
      {
         return this._roundEnd;
      }
      
      public function set roundEnd(param1:int) : void
      {
         this._roundEnd = param1;
      }
      
      public function get winGroup() : int
      {
         return this._winGroup;
      }
      
      public function set winGroup(param1:int) : void
      {
         this._winGroup = param1;
      }
      
      public function get isAttack() : Boolean
      {
         return this._isAttack;
      }
      
      public function set isAttack(param1:Boolean) : void
      {
         this._isAttack = param1;
      }
      
      public function get state() : int
      {
         return this._state;
      }
      
      public function set state(param1:int) : void
      {
         this._state = param1;
      }
      
      public function get isGroupA() : Boolean
      {
         return this._isGroupA;
      }
      
      public function set isGroupA(param1:Boolean) : void
      {
         this._isGroupA = param1;
      }
      
      public function get resource1() : int
      {
         return this._resource1;
      }
      
      public function set resource1(param1:int) : void
      {
         this._resource1 = param1;
      }
      
      public function get resource2() : int
      {
         return this._resource2;
      }
      
      public function set resource2(param1:int) : void
      {
         this._resource2 = param1;
      }
   }
}

