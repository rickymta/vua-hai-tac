package interService.proxy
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
      }
      
      public function updateData(param1:Object) : void
      {
         this._data = param1;
         this.final_rank = param1.rank;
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
         return this._data.server_name ? this._data.server_name : "";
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

