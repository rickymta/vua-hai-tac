package WorldResBattleList.proxy
{
   public class WRBLGuildModel
   {
      
      private var _id:int = -1;
      
      private var _name:String = "";
      
      private var _emblem:int = -1;
      
      private var _level:int = -1;
      
      public var _isNPC:Boolean = false;
      
      public function WRBLGuildModel()
      {
         super();
      }
      
      public function get isNPC() : Boolean
      {
         return this._isNPC;
      }
      
      public function set isNPC(param1:Boolean) : void
      {
         this._isNPC = param1;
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
      
      public function get emblem() : int
      {
         return this._emblem;
      }
      
      public function set emblem(param1:int) : void
      {
         this._emblem = param1;
      }
      
      public function get level() : int
      {
         return this._level;
      }
      
      public function set level(param1:int) : void
      {
         this._level = param1;
      }
   }
}

