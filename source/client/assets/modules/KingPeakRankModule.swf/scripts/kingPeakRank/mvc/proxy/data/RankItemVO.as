package kingPeakRank.mvc.proxy.data
{
   public class RankItemVO
   {
      
      private var _pid:uint;
      
      private var _send_popular_num:uint;
      
      private var _send_time:Number;
      
      private var _popular_all:uint;
      
      private var _popular_today:uint;
      
      private var _receive_time:Number;
      
      private var _server_id:uint;
      
      private var _server_name:String;
      
      private var _uname:String;
      
      public function RankItemVO(param1:Object = null)
      {
         super();
         param1 && this.updateData(param1);
      }
      
      public function updateData(param1:Object) : void
      {
         var key:String = null;
         var data:Object = param1;
         for(key in data)
         {
            try
            {
               this[key] = data[key];
            }
            catch(e:Error)
            {
            }
         }
      }
      
      public function get pid() : uint
      {
         return this._pid;
      }
      
      public function set pid(param1:uint) : void
      {
         this._pid = param1;
      }
      
      public function get send_popular_num() : uint
      {
         return this._send_popular_num;
      }
      
      public function set send_popular_num(param1:uint) : void
      {
         this._send_popular_num = param1;
      }
      
      public function get send_time() : Number
      {
         return this._send_time;
      }
      
      public function set send_time(param1:Number) : void
      {
         this._send_time = param1;
      }
      
      public function get popular_all() : uint
      {
         return this._popular_all;
      }
      
      public function set popular_all(param1:uint) : void
      {
         this._popular_all = param1;
      }
      
      public function get popular_today() : uint
      {
         return this._popular_today;
      }
      
      public function set popular_today(param1:uint) : void
      {
         this._popular_today = param1;
      }
      
      public function get receive_time() : Number
      {
         return this._receive_time;
      }
      
      public function set receive_time(param1:Number) : void
      {
         this._receive_time = param1;
      }
      
      public function get server_id() : uint
      {
         return this._server_id;
      }
      
      public function set server_id(param1:uint) : void
      {
         this._server_id = param1;
      }
      
      public function get server_name() : String
      {
         return this._server_name;
      }
      
      public function set server_name(param1:String) : void
      {
         this._server_name = param1;
      }
      
      public function get uname() : String
      {
         return this._uname;
      }
      
      public function set uname(param1:String) : void
      {
         this._uname = param1;
      }
   }
}

