package choiceness.mvc.proxy
{
   import flash.utils.Dictionary;
   
   public class UserFightInfo
   {
      
      public var final_rank:int;
      
      public var fightForce:Dictionary;
      
      private var _data:Object;
      
      public function UserFightInfo(param1:Object)
      {
         super();
         this._data = param1;
         this.final_rank = param1.rank;
         this.fightForce = new Dictionary();
         this.fightForce[this.final_rank] = param1.fight_force;
      }
      
      public function updateData(param1:Object) : void
      {
         this._data = param1;
         this.final_rank = param1.rank;
      }
      
      public function set replay(param1:Object) : void
      {
         this._data.replay = param1;
      }
      
      public function get replay() : Object
      {
         return this._data.replay;
      }
      
      public function get order() : int
      {
         return this._data.index;
      }
      
      public function get serverName() : String
      {
         return this._data.servername ? this._data.servername : "";
      }
      
      public function get totalPopular() : int
      {
         return this._data.hasOwnProperty("total_popular") ? int(this._data.total_popular) : -1;
      }
      
      public function setTotalPopular(param1:int) : void
      {
         if(this._data.hasOwnProperty("total_popular"))
         {
            this._data.total_popular += param1;
         }
      }
      
      public function get dressid() : String
      {
         return this._data.hasOwnProperty("dress_id") ? this._data.dress_id : "";
      }
      
      public function get divisionId() : int
      {
         return this._data.hasOwnProperty("division_id") ? int(this._data.division_id) : 0;
      }
      
      public function get todayPopular() : int
      {
         return this._data.hasOwnProperty("today_popular") ? int(this._data.today_popular) : -1;
      }
      
      public function get uid() : int
      {
         return this._data.uid;
      }
      
      public function get uname() : String
      {
         return this._data.uname ? this._data.uname : "";
      }
      
      public function get htid() : int
      {
         return this._data.htid;
      }
      
      public function get level() : int
      {
         return this._data.level;
      }
      
      public function get pid() : int
      {
         return this._data.pid ? int(this._data.pid) : -1;
      }
      
      public function get server_id() : int
      {
         return this.parseServerID(this._data.server_id);
      }
      
      public function clear() : void
      {
         var _loc1_:String = null;
         for(_loc1_ in this.fightForce)
         {
            delete this.fightForce[_loc1_];
         }
      }
      
      private function parseServerID(param1:String) : int
      {
         if(!param1)
         {
            return 0;
         }
         if(param1.indexOf("_") != -1)
         {
            return int(param1.split("_")[1]);
         }
         return int(param1);
      }
   }
}

