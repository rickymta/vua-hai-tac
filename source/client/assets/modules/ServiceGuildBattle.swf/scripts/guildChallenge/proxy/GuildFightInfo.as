package guildChallenge.proxy
{
   import game.data.MainData;
   import game.data.user.UserData;
   import mmo.Config;
   
   public class GuildFightInfo
   {
      
      private var _data:Object;
      
      private var _serverID:int;
      
      public function GuildFightInfo(param1:Object)
      {
         super();
         this._data = param1;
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
      
      public function get guild_lv() : int
      {
         return this._data.guild_lv;
      }
      
      public function get current_emblem_id() : int
      {
         return this._data.current_emblem_id;
      }
      
      public function get order() : int
      {
         return this._data.index;
      }
      
      public function get server_id() : int
      {
         var _loc1_:int = 0;
         var _loc2_:UserData = null;
         if(!this._serverID)
         {
            this._serverID = this.parseServerID(this._data.guild_server_id);
            _loc1_ = int(Config.serverID.replace("game",""));
            _loc2_ = MainData.getInstance().userData;
            if(_loc1_ != this._serverID && this.guild_id == _loc2_.guild_id && this.guildName == _loc2_.guild_name)
            {
               if(_loc2_.all_servers.indexOf(this._serverID) != -1)
               {
                  this._serverID = _loc1_;
               }
            }
         }
         return this._serverID;
      }
      
      public function get guild_server_id() : int
      {
         return this.parseServerID(this._data.guild_server_id);
      }
      
      public function get serverName() : String
      {
         return this._data.guild_server_name;
      }
      
      public function get guild_id() : int
      {
         return this._data.guild_id;
      }
      
      public function get guildName() : String
      {
         return this._data.guild_name;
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
      
      public function clear() : void
      {
         this._data = null;
      }
   }
}

