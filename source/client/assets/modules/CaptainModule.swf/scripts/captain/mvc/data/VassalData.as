package captain.mvc.data
{
   public class VassalData
   {
      
      private var _uid:int;
      
      private var _uname:String;
      
      private var _vip:int;
      
      private var _guild_id:int;
      
      private var _port_id:int;
      
      private var _offer_reward:int;
      
      private var _offer_reward_level:int;
      
      private var _train_date:int;
      
      private var _train_num:int;
      
      private var _utid:int;
      
      private var _guild_name:String;
      
      private var _arena_position:int;
      
      private var _master_htid:int;
      
      public function VassalData(param1:Object)
      {
         var _loc2_:* = undefined;
         super();
         for(_loc2_ in param1)
         {
            this["_" + _loc2_] = param1[_loc2_];
         }
      }
      
      public function get arena_position() : int
      {
         return this._arena_position;
      }
      
      public function get uid() : int
      {
         return this._uid;
      }
      
      public function get uname() : String
      {
         return this._uname;
      }
      
      public function get vip() : int
      {
         return this._vip;
      }
      
      public function get guild_id() : int
      {
         return this._guild_id;
      }
      
      public function get offer_reward() : int
      {
         return this._offer_reward;
      }
      
      public function get offer_reward_level() : int
      {
         return this._offer_reward_level;
      }
      
      public function get train_date() : int
      {
         return this._train_date;
      }
      
      public function set train_date(param1:int) : void
      {
         this._train_date = param1;
      }
      
      public function get train_num() : int
      {
         return this._train_num;
      }
      
      public function set train_num(param1:int) : void
      {
         this._train_num = param1;
      }
      
      public function get port_id() : int
      {
         return this._port_id;
      }
      
      public function get utid() : int
      {
         return this._utid;
      }
      
      public function get guild_name() : String
      {
         return this._guild_name;
      }
      
      public function get htid() : int
      {
         return this._master_htid;
      }
   }
}

