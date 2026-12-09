package townManager
{
   public class GuildDefendData
   {
      
      private var _modelId:int;
      
      private var _name:String;
      
      private var _info:String;
      
      private var _tx:int;
      
      private var _ty:int;
      
      public function GuildDefendData()
      {
         super();
      }
      
      public function get modelId() : int
      {
         return this._modelId;
      }
      
      public function set modelId(param1:int) : void
      {
         this._modelId = param1;
      }
      
      public function get name() : String
      {
         return this._name;
      }
      
      public function set name(param1:String) : void
      {
         this._name = param1;
      }
      
      public function get info() : String
      {
         return this._info;
      }
      
      public function set info(param1:String) : void
      {
         this._info = param1;
      }
      
      public function get tx() : int
      {
         return this._tx;
      }
      
      public function set tx(param1:int) : void
      {
         this._tx = param1;
      }
      
      public function get ty() : int
      {
         return this._ty;
      }
      
      public function set ty(param1:int) : void
      {
         this._ty = param1;
      }
   }
}

