package game.modules.activity.dataVo
{
   public class ActivitySocketData
   {
      
      private var _host:String;
      
      private var _port:int;
      
      private var _token:String;
      
      private var _uid:int;
      
      private var _groupId:String;
      
      private var _db:String;
      
      public function ActivitySocketData()
      {
         super();
      }
      
      public function get host() : String
      {
         return this._host;
      }
      
      public function set host(param1:String) : void
      {
         this._host = param1;
      }
      
      public function get port() : int
      {
         return this._port;
      }
      
      public function set port(param1:int) : void
      {
         this._port = param1;
      }
      
      public function get token() : String
      {
         return this._token;
      }
      
      public function set token(param1:String) : void
      {
         this._token = param1;
      }
      
      public function get uid() : int
      {
         return this._uid;
      }
      
      public function set uid(param1:int) : void
      {
         this._uid = param1;
      }
      
      public function get groupId() : String
      {
         return this._groupId;
      }
      
      public function set groupId(param1:String) : void
      {
         this._groupId = param1;
      }
      
      public function get db() : String
      {
         return this._db;
      }
      
      public function set db(param1:String) : void
      {
         this._db = param1;
      }
   }
}

