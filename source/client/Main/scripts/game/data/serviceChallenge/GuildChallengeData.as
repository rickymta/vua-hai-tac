package game.data.serviceChallenge
{
   import game.data.BindableData;
   import mx.events.PropertyChangeEvent;
   import util.time.TimeManager;
   
   public class GuildChallengeData extends BindableData
   {
      
      private var _id:int = 1;
      
      public var cheer_uid:int;
      
      public var cheer_time:Number;
      
      public var cheer_guild:int;
      
      public var cheer_guild_server_id:int;
      
      private var _521713770is_player:int;
      
      public var max_win_times:Number;
      
      public var max_win_time:Number;
      
      private var _lose_times:int;
      
      private var _worship_times:int;
      
      private var _worship_time:Number;
      
      private var _sign_time:Number;
      
      private var _world_pirze_id:int;
      
      private var _is_get_world_prize:Boolean;
      
      public var update_fmt_time:Number;
      
      public var fight_force:Number;
      
      private var _is_cur_send_prize_time:Boolean;
      
      private var _challengeRemote:String;
      
      public function GuildChallengeData()
      {
         super();
      }
      
      public function set worship_time(param1:Number) : void
      {
         this._worship_time = param1;
      }
      
      public function get worship_time() : Number
      {
         return this._worship_time;
      }
      
      public function get worship_times() : int
      {
         return this._worship_times;
      }
      
      public function set worship_times(param1:int) : void
      {
         this._worship_times = param1;
      }
      
      override protected function getRemoteMethod() : String
      {
         return "guildwar.getUserGuildWarInfo";
      }
      
      override public function get bindalbeProperties() : Array
      {
         return super.bindalbeProperties.concat("is_player");
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         this._id = param1.session;
         this.cheer_time = TimeManager.setTimezoneOffset(param1.cheer_time * 1000).time;
         this._worship_times = param1.worship_times;
         this._worship_time = TimeManager.setTimezoneOffset(param1.worship_time * 1000).time;
         this._sign_time = TimeManager.setTimezoneOffset(param1.sign_time * 1000).time;
         this._world_pirze_id = param1.world_prize_id;
         this.update_fmt_time = TimeManager.setTimezoneOffset(param1.update_fmt_time * 1000).time;
         this._is_get_world_prize = param1.world_prize_time == 0 ? false : true;
         this.is_player = param1.is_player;
         this.cheer_guild = param1.cheer_guild_id;
         this.cheer_guild_server_id = param1.cheer_guild_server_id;
         this.fight_force = param1.fight_force;
         this.max_win_times = param1.max_win_times;
         this.max_win_time = TimeManager.setTimezoneOffset(param1.max_win_time * 1000).time;
         var _loc2_:Number = TimeManager.setTimezoneOffset(param1.send_prize_time * 1000).time;
         this._is_cur_send_prize_time = _loc2_ - GuildChallengeState.getSignStartTime(this._id).time > 0 ? true : false;
      }
      
      public function get isSigned() : Boolean
      {
         var _loc1_:Date = GuildChallengeState.getSignStartTime(this._id);
         return _loc1_.time <= this._sign_time;
      }
      
      public function get id() : int
      {
         return this._id;
      }
      
      public function set id(param1:int) : void
      {
         this._id = param1;
      }
      
      public function get showID() : int
      {
         return this._id - 1;
      }
      
      public function set sign_time(param1:Number) : void
      {
         this._sign_time = param1;
      }
      
      public function get sign_time() : Number
      {
         return this._sign_time;
      }
      
      public function get world_prize_id() : int
      {
         return this._world_pirze_id;
      }
      
      public function set is_get_world_prize(param1:Boolean) : void
      {
         this._is_get_world_prize = param1;
      }
      
      public function get is_get_world_prize() : Boolean
      {
         return this._is_get_world_prize;
      }
      
      public function get is_cur_send_prize_time() : Boolean
      {
         return this._is_cur_send_prize_time;
      }
      
      public function resetAvailable() : void
      {
         _available = false;
      }
      
      [Bindable(event="propertyChange")]
      public function get is_player() : int
      {
         return this._521713770is_player;
      }
      
      public function set is_player(param1:int) : void
      {
         var _loc2_:Object = this._521713770is_player;
         if(_loc2_ !== param1)
         {
            this._521713770is_player = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"is_player",_loc2_,param1));
            }
         }
      }
   }
}

