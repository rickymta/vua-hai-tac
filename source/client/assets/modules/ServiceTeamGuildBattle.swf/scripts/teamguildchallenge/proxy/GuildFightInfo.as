package teamguildchallenge.proxy
{
   public class GuildFightInfo
   {
      
      private var _data:Object;
      
      private var _serverID:int;
      
      public function GuildFightInfo(param1:Object)
      {
         super();
         this._data = param1;
      }
      
      public function get exist() : Boolean
      {
         return this._data.hasOwnProperty("team_name");
      }
      
      public function updateFinalRank(param1:int) : void
      {
         this._data.final_rank = param1;
      }
      
      public function get final_rank() : int
      {
         return this._data.final_rank;
      }
      
      public function get fight_force() : int
      {
         return this._data.fight_force;
      }
      
      public function get order() : int
      {
         return this._data.index;
      }
      
      public function get data() : Object
      {
         return this._data;
      }
      
      public function get server_id() : int
      {
         return int(this._data.server_id);
      }
      
      public function get serverName() : String
      {
         return this._data.server_name;
      }
      
      public function get teamName() : String
      {
         return this._data.team_name;
      }
      
      private function parseServerID(param1:String) : int
      {
         return this._data.server_id;
      }
      
      public function get leaderId() : int
      {
         return this._data.team_leader_id;
      }
      
      public function clear() : void
      {
         this._data = null;
      }
   }
}

