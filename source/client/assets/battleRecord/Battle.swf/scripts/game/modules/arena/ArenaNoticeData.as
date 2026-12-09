package game.modules.arena
{
   import game.data.MainData;
   import mmo.Config;
   import mmo.ui.control.PopUpCenter;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class ArenaNoticeData
   {
      
      private var _data:Object;
      
      private var _attackid:uint;
      
      private var _attackName:String;
      
      private var _defendid:uint;
      
      private var _defendName:String;
      
      private var _time:uint;
      
      private var _attackPostion:int;
      
      private var _defendPostion:int;
      
      private var _result:Boolean;
      
      private var _battleid:uint;
      
      private var _battleRecordURL:String;
      
      private const TAG_ATTACK_NAME:String = "attack_name";
      
      private const TAG_ATTACK_POSITION:String = "attack_position";
      
      private const TAG_ATTACK_REPLAY:String = "attack_replay";
      
      private const TAG_ATTACK_RES:String = "attack_res";
      
      private const TAG_ATTACK_TIME:String = "attack_time";
      
      private const TAG_ATTACK_UID:String = "attack_uid";
      
      private const TAG_DEFEND_NAME:String = "defend_name";
      
      private const TAG_DEFEND_POSITION:String = "defend_position";
      
      private const TAG_DEFEND_UID:String = "defend_uid";
      
      private const TAG_URL_BRID:String = "url_brid";
      
      public function ArenaNoticeData()
      {
         super();
      }
      
      public function praseData(param1:Object) : void
      {
         this._data = param1;
         this.prase();
      }
      
      private function prase() : void
      {
         if(this.data != null && this._data.hasOwnProperty(this.TAG_ATTACK_NAME) && this._data.hasOwnProperty(this.TAG_ATTACK_POSITION) && this._data.hasOwnProperty(this.TAG_ATTACK_REPLAY) && this._data.hasOwnProperty(this.TAG_ATTACK_RES) && this._data.hasOwnProperty(this.TAG_ATTACK_TIME) && this._data.hasOwnProperty(this.TAG_ATTACK_UID) && this._data.hasOwnProperty(this.TAG_DEFEND_NAME) && this._data.hasOwnProperty(this.TAG_DEFEND_POSITION) && this._data.hasOwnProperty(this.TAG_DEFEND_UID))
         {
            this._attackid = this.data[this.TAG_ATTACK_UID];
            this._attackName = this.data[this.TAG_ATTACK_NAME];
            this._attackPostion = this.data[this.TAG_ATTACK_POSITION];
            this._defendid = this.data[this.TAG_DEFEND_UID];
            this._defendName = this.data[this.TAG_DEFEND_NAME];
            this._defendPostion = this.data[this.TAG_DEFEND_POSITION];
            this._result = this.data[this.TAG_ATTACK_RES];
            this._time = this.data[this.TAG_ATTACK_TIME];
            this._battleid = this.data[this.TAG_ATTACK_REPLAY];
         }
         else
         {
            if(Math.random() * 10 > 5)
            {
               this._attackid = 123;
               this._attackName = "";
               this._defendid = MainData.getInstance().userData.uid;
               this._defendName = MainData.getInstance().userData.uname;
            }
            else
            {
               this._attackid = MainData.getInstance().userData.uid;
               this._attackName = MainData.getInstance().userData.uname;
               this._defendid = 123;
               this._defendName = "";
            }
            if(Math.random() * 10 > 5)
            {
               this._attackPostion = 1;
               this._defendPostion = 2;
            }
            else
            {
               this._attackPostion = 2;
               this._defendPostion = 1;
            }
            if(Math.random() * 10 > 5)
            {
               this._result = true;
            }
            else
            {
               this._result = false;
            }
            this._time = TimeManager.getInstance().getTime() / 1000 - Math.random() * 14 * 24 * 60 * 60;
            Config.clientDebug && PopUpCenter.alertWin("竞技场 战斗历史数据不对{" + this._data.toString() + "}::bug id : 2012-1-12 11:24:51");
         }
      }
      
      public function get data() : Object
      {
         return this._data;
      }
      
      public function get battleid() : uint
      {
         return this._battleid;
      }
      
      public function get result() : Boolean
      {
         return this._result;
      }
      
      public function get defendPostion() : int
      {
         return this._defendPostion;
      }
      
      public function get attackPostion() : int
      {
         return this._attackPostion;
      }
      
      public function get time() : uint
      {
         return this._time;
      }
      
      public function get defendName() : String
      {
         return this._defendName;
      }
      
      public function get defendid() : uint
      {
         return this._defendid;
      }
      
      public function get attackName() : String
      {
         return this._attackName;
      }
      
      public function get attackid() : uint
      {
         return this._attackid;
      }
      
      public function get timeString() : String
      {
         var _loc1_:Number = TimeManager.getInstance().getTime() / 1000;
         var _loc2_:int = _loc1_ - this.time;
         if(_loc2_ < 2 * 60 * 60)
         {
            return Globalization.getString("arena.1");
         }
         if(_loc2_ >= 2 * 60 * 60 && _loc2_ < 10 * 60 * 60)
         {
            return Globalization.getString("arena.2");
         }
         if(_loc2_ >= 10 * 60 * 60 && _loc2_ < 24 * 60 * 60)
         {
            return Globalization.getString("arena.3");
         }
         if(_loc2_ >= 24 * 60 * 60 && _loc2_ < 48 * 60 * 60)
         {
            return Globalization.getString("arena.4");
         }
         if(_loc2_ >= 48 * 60 * 60 && _loc2_ < 7 * 24 * 60 * 60)
         {
            return Globalization.getString("arena.5");
         }
         return Globalization.getString("arena.6");
      }
      
      public function get isAttacker() : Boolean
      {
         return this.attackid == MainData.getInstance().userData.uid;
      }
      
      public function get postionString() : String
      {
         var _loc1_:String = "";
         if(this.attackid == MainData.getInstance().userData.uid)
         {
            if(this.result && this.attackPostion < this.defendPostion)
            {
               _loc1_ = Globalization.getString("arena.7") + ":" + this.defendPostion;
            }
            else
            {
               _loc1_ = Globalization.getString("arena.8");
            }
         }
         else if(this.result && this.attackPostion < this.defendPostion)
         {
            _loc1_ = Globalization.getString("arena.9") + ":" + this.attackPostion;
         }
         else
         {
            _loc1_ = Globalization.getString("arena.8");
         }
         return _loc1_;
      }
   }
}

