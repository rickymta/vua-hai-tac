package WorldResBattleList.proxy
{
   public class BFMemberModel
   {
      
      private var _uid:int;
      
      private var _uname:String;
      
      private var _flags:Array;
      
      private var _attackLevel:uint;
      
      private var _defendLevel:uint;
      
      private var _boatType:int;
      
      public function BFMemberModel()
      {
         super();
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
      
      public function get flags() : Array
      {
         return this._flags;
      }
      
      public function set flags(param1:Array) : void
      {
         this._flags = param1;
      }
      
      public function get attackLevel() : uint
      {
         return this._attackLevel;
      }
      
      public function set attackLevel(param1:uint) : void
      {
         this._attackLevel = param1;
      }
      
      public function get defendLevel() : uint
      {
         return this._defendLevel;
      }
      
      public function set defendLevel(param1:uint) : void
      {
         this._defendLevel = param1;
      }
      
      public function get boatType() : int
      {
         return this._boatType;
      }
      
      public function set boatType(param1:int) : void
      {
         this._boatType = param1;
      }
   }
}

