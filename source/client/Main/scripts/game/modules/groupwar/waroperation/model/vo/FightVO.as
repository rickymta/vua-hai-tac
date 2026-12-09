package game.modules.groupwar.waroperation.model.vo
{
   import flash.utils.Dictionary;
   
   public class FightVO
   {
      
      private var _paths:Dictionary = new Dictionary();
      
      private var _roadsNum:int;
      
      private var _roadLength:Number;
      
      private var _roleAll:Dictionary = new Dictionary();
      
      private var _nowPortalsState:String;
      
      private var _oldPortalsState:String;
      
      private var _auto:Boolean;
      
      private var _battleID:int;
      
      private var _hits:Dictionary = new Dictionary();
      
      private var _roadState:int;
      
      private var _isAttack:Boolean;
      
      private var _transfer:Array;
      
      private var _winStreakNameColorTransform:Vector.<int>;
      
      private var _speed:Number;
      
      private var _stageSpeed:Number;
      
      private var _refreshMs:Number;
      
      private var _refreshDis:Number;
      
      private var _refreshStageFrames:int;
      
      private var _isAttackOffsetX:Number;
      
      private var _isAttackOffsetY:Number;
      
      private var _correct:Boolean;
      
      private var _isAttackVX:Number;
      
      private var _isAttackVY:Number;
      
      private var _outCD:Vector.<Number>;
      
      private var _outState:Boolean;
      
      private var _transferWalk:Vector.<Boolean>;
      
      private var _startCD:Vector.<Number>;
      
      public var serverRespondTime:Number = 0;
      
      public function FightVO()
      {
         super();
      }
      
      public function get paths() : Dictionary
      {
         return this._paths;
      }
      
      public function set paths(param1:Dictionary) : void
      {
         this._paths = param1;
      }
      
      public function get roadLength() : Number
      {
         return this._roadLength;
      }
      
      public function set roadLength(param1:Number) : void
      {
         this._roadLength = param1;
      }
      
      public function get roleAll() : Dictionary
      {
         return this._roleAll;
      }
      
      public function set roleAll(param1:Dictionary) : void
      {
         this._roleAll = param1;
      }
      
      public function get roadsNum() : int
      {
         return this._roadsNum;
      }
      
      public function set roadsNum(param1:int) : void
      {
         this._roadsNum = param1;
      }
      
      public function get battleID() : int
      {
         return this._battleID;
      }
      
      public function set battleID(param1:int) : void
      {
         this._battleID = param1;
      }
      
      public function get hits() : Dictionary
      {
         return this._hits;
      }
      
      public function set hits(param1:Dictionary) : void
      {
         this._hits = param1;
      }
      
      public function get roadState() : int
      {
         return this._roadState;
      }
      
      public function set roadState(param1:int) : void
      {
         this._roadState = param1;
      }
      
      public function get isAttack() : Boolean
      {
         return this._isAttack;
      }
      
      public function set isAttack(param1:Boolean) : void
      {
         this._isAttack = param1;
      }
      
      public function get transfer() : Array
      {
         return this._transfer;
      }
      
      public function set transfer(param1:Array) : void
      {
         this._transfer = param1;
      }
      
      public function get winStreakNameColorTransform() : Vector.<int>
      {
         return this._winStreakNameColorTransform;
      }
      
      public function set winStreakNameColorTransform(param1:Vector.<int>) : void
      {
         this._winStreakNameColorTransform = param1;
      }
      
      public function get correct() : Boolean
      {
         return this._correct;
      }
      
      public function set correct(param1:Boolean) : void
      {
         this._correct = param1;
      }
      
      public function get outCD() : Vector.<Number>
      {
         return this._outCD;
      }
      
      public function set outCD(param1:Vector.<Number>) : void
      {
         this._outCD = param1;
      }
      
      public function get outState() : Boolean
      {
         return this._outState;
      }
      
      public function set outState(param1:Boolean) : void
      {
         this._outState = param1;
      }
      
      public function get refreshMs() : Number
      {
         return this._refreshMs;
      }
      
      public function set refreshMs(param1:Number) : void
      {
         this._refreshMs = param1;
      }
      
      public function get refreshStageFrames() : int
      {
         return this._refreshStageFrames;
      }
      
      public function set refreshStageFrames(param1:int) : void
      {
         this._refreshStageFrames = param1;
      }
      
      public function get transferWalk() : Vector.<Boolean>
      {
         return this._transferWalk;
      }
      
      public function set transferWalk(param1:Vector.<Boolean>) : void
      {
         this._transferWalk = param1;
      }
      
      public function get startCD() : Vector.<Number>
      {
         return this._startCD;
      }
      
      public function set startCD(param1:Vector.<Number>) : void
      {
         this._startCD = param1;
      }
      
      public function get refreshDis() : Number
      {
         return this._refreshDis;
      }
      
      public function set refreshDis(param1:Number) : void
      {
         this._refreshDis = param1;
      }
      
      public function get isAttackOffsetX() : Number
      {
         return this._isAttackOffsetX;
      }
      
      public function set isAttackOffsetX(param1:Number) : void
      {
         this._isAttackOffsetX = param1;
      }
      
      public function get isAttackOffsetY() : Number
      {
         return this._isAttackOffsetY;
      }
      
      public function set isAttackOffsetY(param1:Number) : void
      {
         this._isAttackOffsetY = param1;
      }
      
      public function get isAttackVX() : Number
      {
         return this._isAttackVX;
      }
      
      public function set isAttackVX(param1:Number) : void
      {
         this._isAttackVX = param1;
      }
      
      public function get isAttackVY() : Number
      {
         return this._isAttackVY;
      }
      
      public function set isAttackVY(param1:Number) : void
      {
         this._isAttackVY = param1;
      }
      
      public function get speed() : Number
      {
         return this._speed;
      }
      
      public function set speed(param1:Number) : void
      {
         this._speed = param1;
      }
      
      public function get stageSpeed() : Number
      {
         return this._stageSpeed;
      }
      
      public function set stageSpeed(param1:Number) : void
      {
         this._stageSpeed = param1;
      }
      
      public function get oldPortalsState() : String
      {
         return this._oldPortalsState;
      }
      
      public function set oldPortalsState(param1:String) : void
      {
         this._oldPortalsState = param1;
      }
      
      public function get auto() : Boolean
      {
         return this._auto;
      }
      
      public function set auto(param1:Boolean) : void
      {
         this._auto = param1;
      }
      
      public function get nowPortalsState() : String
      {
         return this._nowPortalsState;
      }
      
      public function set nowPortalsState(param1:String) : void
      {
         this._nowPortalsState = param1;
      }
   }
}

