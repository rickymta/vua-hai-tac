package treasure.proxy
{
   public class TreasureReturnModel
   {
      
      private var _name:String;
      
      private var _level:int;
      
      private var _guildName:String;
      
      private var _treasureId:int;
      
      private var _robbedTimes:int;
      
      private var _returnBeginTime:Number;
      
      private var _robbedIncome:Number;
      
      private var _uid:int;
      
      private var _returnEndTime:Number;
      
      private var _robIncome:Number;
      
      private var _guildId:int;
      
      public function TreasureReturnModel(param1:int, param2:String, param3:int, param4:String, param5:int, param6:int, param7:Number, param8:Number, param9:Number, param10:Number, param11:int)
      {
         super();
         this._name = param2;
         this._level = param3;
         this._guildName = param4;
         this._treasureId = param5;
         this._robbedTimes = param6;
         this._returnBeginTime = param7;
         this._uid = param1;
         this._returnEndTime = param8;
         this._robbedIncome = param9;
         this._robIncome = param10;
         this._guildId = param11;
      }
      
      public function get name() : String
      {
         return this._name;
      }
      
      public function set name(param1:String) : void
      {
         this._name = param1;
      }
      
      public function get level() : int
      {
         return this._level;
      }
      
      public function set level(param1:int) : void
      {
         this._level = param1;
      }
      
      public function get guildName() : String
      {
         return this._guildName;
      }
      
      public function set guildName(param1:String) : void
      {
         this._guildName = param1;
      }
      
      public function get guildId() : int
      {
         return this._guildId;
      }
      
      public function set guildId(param1:int) : void
      {
         this._guildId = param1;
      }
      
      public function get treasureId() : int
      {
         return this._treasureId;
      }
      
      public function set treasureId(param1:int) : void
      {
         this._treasureId = param1;
      }
      
      public function get robbedTimes() : int
      {
         return this._robbedTimes;
      }
      
      public function set robbedTimes(param1:int) : void
      {
         this._robbedTimes = param1;
      }
      
      public function get returnBeginTime() : Number
      {
         return this._returnBeginTime;
      }
      
      public function set returnBeginTime(param1:Number) : void
      {
         this._returnBeginTime = param1;
      }
      
      public function get robbedIncome() : Number
      {
         return this._robbedIncome;
      }
      
      public function set robbedIncome(param1:Number) : void
      {
         this._robbedIncome = param1;
      }
      
      public function get uid() : int
      {
         return this._uid;
      }
      
      public function set uid(param1:int) : void
      {
         this._uid = param1;
      }
      
      public function get returnEndTime() : Number
      {
         return this._returnEndTime;
      }
      
      public function set returnEndTime(param1:Number) : void
      {
         this._returnEndTime = param1;
      }
      
      public function get robIncome() : Number
      {
         return this._robIncome;
      }
      
      public function set robIncome(param1:Number) : void
      {
         this._robIncome = param1;
      }
   }
}

