package game.data.serviceChallenge
{
   import game.data.BindableData;
   import util.time.TimeManager;
   
   public class ServiceChallengeData extends BindableData
   {
      
      private var _id:int;
      
      public var cheer_uid:int;
      
      public var cheer_time:Number;
      
      private var _lose_times:int;
      
      private var _worship_times:int;
      
      private var _worship_time:Number;
      
      private var _sign_time:Number;
      
      private var _group_pirze_id:int;
      
      private var _is_get_group_prize:Boolean;
      
      private var _world_pirze_id:int;
      
      private var _is_get_world_prize:Boolean;
      
      public var update_fmt_time:Number;
      
      public function ServiceChallengeData()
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
         return "worldwar.getUserWorldWarInfo";
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         this._lose_times = param1.lose_times;
         this._worship_times = param1.worship_times;
         this._worship_time = TimeManager.setTimezoneOffset(param1.worship_time * 1000).time;
         this._id = param1.session;
         this._sign_time = TimeManager.setTimezoneOffset(param1.sign_time * 1000).time;
         this._group_pirze_id = param1.group_prize_id;
         this._is_get_group_prize = param1.group_prize_time == 0 ? false : true;
         this._world_pirze_id = param1.world_prize_id;
         this._is_get_world_prize = param1.world_prize_time == 0 ? false : true;
         this.update_fmt_time = TimeManager.setTimezoneOffset(param1.update_fmt_time * 1000).time;
         this.cheer_time = TimeManager.setTimezoneOffset(param1.cheer_time * 1000).time;
         this.cheer_uid = param1.cheer_uid;
      }
      
      public function get isSigned() : Boolean
      {
         var _loc1_:Date = ServiceChallengeState.getSignStartTime(this._id);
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
      
      public function get group_prize_id() : int
      {
         return this._group_pirze_id;
      }
      
      public function set is_get_group_prize(param1:Boolean) : void
      {
         this._is_get_group_prize = param1;
      }
      
      public function get is_get_group_prize() : Boolean
      {
         return this._is_get_group_prize;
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
      
      public function resetAvailable() : void
      {
         _available = false;
      }
   }
}

