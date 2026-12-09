package team.proxy
{
   public class MemberModel
   {
      
      private var _uid:int;
      
      private var _uname:String;
      
      private var _level:int;
      
      private var _sex:uint;
      
      private var _fightforce:int;
      
      public function MemberModel(param1:int, param2:String, param3:int, param4:uint = 1, param5:int = 0)
      {
         super();
         this._uid = param1;
         this._uname = param2;
         this._level = param3;
         this._sex = param4;
         this._fightforce = param5;
      }
      
      public function get fightforce() : int
      {
         return this._fightforce;
      }
      
      public function set fightforce(param1:int) : void
      {
         this._fightforce = param1;
      }
      
      public function get uid() : int
      {
         return this._uid;
      }
      
      public function set uid(param1:int) : void
      {
         this._uid = param1;
      }
      
      public function get uname() : String
      {
         return this._uname;
      }
      
      public function set uname(param1:String) : void
      {
         this._uname = param1;
      }
      
      public function get level() : int
      {
         return this._level;
      }
      
      public function set level(param1:int) : void
      {
         this._level = param1;
      }
      
      public function get sex() : uint
      {
         return this._sex;
      }
      
      public function set sex(param1:uint) : void
      {
         this._sex = param1;
      }
   }
}

