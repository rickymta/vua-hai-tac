package game.modules.groupwar.waroperation.model.vo
{
   import flash.geom.Point;
   
   public class RoleVO
   {
      
      private var _id:int;
      
      private var _name:String;
      
      private var _tid:int;
      
      private var _type:int;
      
      private var _curHp:int;
      
      private var _maxHp:int;
      
      private var _transferId:int;
      
      private var _roadIds:Array;
      
      private var _roadX:Number;
      
      private var _stopX:Number;
      
      private var _winStreak:int;
      
      private var _vx:Number;
      
      private var _vy:Number;
      
      private var _realX:Number;
      
      private var _realY:Number;
      
      private var _stageStop:Point;
      
      private var _textureName:String;
      
      private var _roadID:int;
      
      private var _nameColor:Object;
      
      private var _isAttack:Boolean;
      
      public function RoleVO()
      {
         super();
      }
      
      public function get id() : int
      {
         return this._id;
      }
      
      public function set id(param1:int) : void
      {
         this._id = param1;
      }
      
      public function get name() : String
      {
         return this._name;
      }
      
      public function set name(param1:String) : void
      {
         this._name = param1;
      }
      
      public function get tid() : int
      {
         return this._tid;
      }
      
      public function set tid(param1:int) : void
      {
         this._tid = param1;
      }
      
      public function get type() : int
      {
         return this._type;
      }
      
      public function set type(param1:int) : void
      {
         this._type = param1;
      }
      
      public function get curHp() : int
      {
         return this._curHp;
      }
      
      public function set curHp(param1:int) : void
      {
         this._curHp = param1;
      }
      
      public function get maxHp() : int
      {
         return this._maxHp;
      }
      
      public function set maxHp(param1:int) : void
      {
         this._maxHp = param1;
      }
      
      public function get transferId() : int
      {
         return this._transferId;
      }
      
      public function set transferId(param1:int) : void
      {
         this._transferId = param1;
      }
      
      public function get roadIds() : Array
      {
         return this._roadIds;
      }
      
      public function set roadIds(param1:Array) : void
      {
         this._roadIds = param1;
      }
      
      public function get roadX() : Number
      {
         return this._roadX;
      }
      
      public function set roadX(param1:Number) : void
      {
         this._roadX = param1;
      }
      
      public function get stopX() : Number
      {
         return this._stopX;
      }
      
      public function set stopX(param1:Number) : void
      {
         this._stopX = param1;
      }
      
      public function get vx() : Number
      {
         return this._vx;
      }
      
      public function set vx(param1:Number) : void
      {
         this._vx = param1;
      }
      
      public function get vy() : Number
      {
         return this._vy;
      }
      
      public function set vy(param1:Number) : void
      {
         this._vy = param1;
      }
      
      public function get stageStop() : Point
      {
         return this._stageStop;
      }
      
      public function set stageStop(param1:Point) : void
      {
         this._stageStop = param1;
      }
      
      public function get textureName() : String
      {
         return this._textureName;
      }
      
      public function set textureName(param1:String) : void
      {
         this._textureName = param1;
      }
      
      public function get realX() : Number
      {
         return this._realX;
      }
      
      public function set realX(param1:Number) : void
      {
         this._realX = param1;
      }
      
      public function get realY() : Number
      {
         return this._realY;
      }
      
      public function set realY(param1:Number) : void
      {
         this._realY = param1;
      }
      
      public function get roadID() : int
      {
         return this._roadID;
      }
      
      public function set roadID(param1:int) : void
      {
         this._roadID = param1;
      }
      
      public function get winStreak() : Number
      {
         return this._winStreak;
      }
      
      public function set winStreak(param1:Number) : void
      {
         this._winStreak = param1;
      }
      
      public function get nameColor() : Object
      {
         return this._nameColor;
      }
      
      public function set nameColor(param1:Object) : void
      {
         this._nameColor = param1;
      }
      
      public function get isAttack() : Boolean
      {
         return this._isAttack;
      }
      
      public function set isAttack(param1:Boolean) : void
      {
         this._isAttack = param1;
      }
   }
}

