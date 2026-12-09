package game.xmlParsers.worldRes
{
   public class WorldRes
   {
      
      private var _id:int;
      
      private var _iconId:String;
      
      private var _level:uint;
      
      private var _income:uint;
      
      private var _forceIds:Array;
      
      private var _needLevel:uint;
      
      private var _canAttackGuildLevel:uint;
      
      private var _campName:String;
      
      private var _description:String;
      
      private var _name:String;
      
      public function WorldRes(param1:int, param2:String, param3:uint, param4:uint, param5:String, param6:uint, param7:uint, param8:String, param9:String, param10:String)
      {
         super();
         this._id = param1;
         this._iconId = param2;
         this._level = param3;
         this._income = param4;
         this._forceIds = param5.split(",");
         this._needLevel = param6;
         this._canAttackGuildLevel = param7;
         this._campName = param8;
         this._description = param9;
         this._name = param10;
      }
      
      public function get id() : int
      {
         return this._id;
      }
      
      public function get iconId() : String
      {
         return this._iconId;
      }
      
      public function get level() : uint
      {
         return this._level;
      }
      
      public function get income() : uint
      {
         return this._income;
      }
      
      public function get forceIds() : Array
      {
         return this._forceIds;
      }
      
      public function get needLevel() : uint
      {
         return this._needLevel;
      }
      
      public function get canAttackGuildLevel() : uint
      {
         return this._canAttackGuildLevel;
      }
      
      public function get campName() : String
      {
         return this._campName;
      }
      
      public function get description() : String
      {
         return this._description;
      }
      
      public function set description(param1:String) : void
      {
         this._description = param1;
      }
      
      public function get name() : String
      {
         return this._name;
      }
      
      public function set name(param1:String) : void
      {
         this._name = param1;
      }
   }
}

