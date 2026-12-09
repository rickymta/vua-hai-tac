package game.data.guild
{
   import game.data.BindableData;
   import game.data.MainData;
   import game.net.NetConst;
   import util.time.TimeManager;
   
   public dynamic class GuildData extends BindableData
   {
      
      public var name:String;
      
      public var official:int;
      
      public var role_type:int;
      
      public var guild_level:int;
      
      public var banquet_level:int;
      
      public var last_banquet_time:Number;
      
      public var guildboss_isset:Boolean = true;
      
      public var guildboss_count:int = 2;
      
      public var guildboss_starttime:Number;
      
      public var guildboss_level:int;
      
      public var guildboss_lvup_needcount:int;
      
      public var join_guild_time:Number;
      
      public var guildboss_selfrank:int;
      
      public var guildboss_jointimes:int;
      
      public var guildboss_lastattack:Number;
      
      public var fight_cd_time:Number;
      
      public var clearcd_count:int;
      
      public var attack_round:int = 1;
      
      public function GuildData()
      {
         super();
      }
      
      public function set guild_id(param1:int) : void
      {
         MainData.getInstance().userData.guild_id = param1;
      }
      
      public function get guild_id() : int
      {
         return MainData.getInstance().userData.guild_id;
      }
      
      override public function get available() : Boolean
      {
         return false;
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_GUILD_GETGUILDANDMEMBERINFO;
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         var _loc2_:String = null;
         var _loc3_:Date = null;
         for(_loc2_ in param1)
         {
            if(_loc2_ == "guildboss_starttime" || _loc2_ == "join_guild_time" || _loc2_ == "fight_cd_time" || _loc2_ == "guildboss_lastattack")
            {
               _loc3_ = TimeManager.setTimezoneOffset(param1[_loc2_] * 1000);
               this[_loc2_] = _loc3_.time;
            }
            else
            {
               this[_loc2_] = param1[_loc2_];
            }
         }
      }
      
      public function updateData(param1:Object) : void
      {
         var _loc2_:String = null;
         var _loc3_:Date = null;
         for(_loc2_ in param1)
         {
            if(_loc2_ == "guildboss_starttime" || _loc2_ == "join_guild_time" || _loc2_ == "fight_cd_time" || _loc2_ == "guildboss_lastattack")
            {
               _loc3_ = TimeManager.setTimezoneOffset(param1[_loc2_] * 1000);
               this[_loc2_] = _loc3_.time;
            }
            else
            {
               this[_loc2_] = param1[_loc2_];
            }
         }
      }
      
      override public function getOpenSwitchEnums() : Array
      {
         return [22];
      }
   }
}

