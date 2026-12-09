package game.modules.newworldmine.mvc.model.vo
{
   public class ReportVO
   {
      
      private var _pirate_id:int;
      
      private var _type:int;
      
      private var _result:Boolean;
      
      private var _brid:int;
      
      private var _time:Number;
      
      private var _attacker:Object;
      
      private var _attackerID:int;
      
      private var _attackerName:String;
      
      private var _defender:Object;
      
      private var _defenderID:int;
      
      private var _defenderName:String;
      
      private var _npc_count:String;
      
      private var _belly:Number;
      
      private var _content:String;
      
      public function ReportVO()
      {
         super();
      }
      
      public function get pirate_id() : int
      {
         return this._pirate_id;
      }
      
      public function set pirate_id(param1:int) : void
      {
         this._pirate_id = param1;
      }
      
      public function get type() : int
      {
         return this._type;
      }
      
      public function set type(param1:int) : void
      {
         this._type = param1;
      }
      
      public function get result() : Boolean
      {
         return this._result;
      }
      
      public function set result(param1:Boolean) : void
      {
         this._result = param1;
      }
      
      public function get brid() : int
      {
         return this._brid;
      }
      
      public function set brid(param1:int) : void
      {
         this._brid = param1;
      }
      
      public function get time() : Number
      {
         return this._time;
      }
      
      public function set time(param1:Number) : void
      {
         this._time = param1;
      }
      
      public function get attacker() : Object
      {
         return this._attacker;
      }
      
      public function set attacker(param1:Object) : void
      {
         this._attacker = param1;
      }
      
      public function get attackerID() : int
      {
         return this._attackerID;
      }
      
      public function set attackerID(param1:int) : void
      {
         this._attackerID = param1;
      }
      
      public function get attackerName() : String
      {
         return this._attackerName;
      }
      
      public function set attackerName(param1:String) : void
      {
         this._attackerName = param1;
      }
      
      public function get defender() : Object
      {
         return this._defender;
      }
      
      public function set defender(param1:Object) : void
      {
         this._defender = param1;
      }
      
      public function get defenderID() : int
      {
         return this._defenderID;
      }
      
      public function set defenderID(param1:int) : void
      {
         this._defenderID = param1;
      }
      
      public function get defenderName() : String
      {
         return this._defenderName;
      }
      
      public function set defenderName(param1:String) : void
      {
         this._defenderName = param1;
      }
      
      public function get npc_count() : String
      {
         return this._npc_count;
      }
      
      public function set npc_count(param1:String) : void
      {
         this._npc_count = param1;
      }
      
      public function get belly() : Number
      {
         return this._belly;
      }
      
      public function set belly(param1:Number) : void
      {
         this._belly = param1;
      }
      
      public function get content() : String
      {
         return this._content;
      }
      
      public function set content(param1:String) : void
      {
         this._content = param1;
      }
   }
}

