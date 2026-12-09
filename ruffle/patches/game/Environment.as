package game
{
   public final class Environment
   {
      
      public static var reinforce_probability:int;
      
      public static var reinforce_direction:int;
      
      public static var loadingParams:Object = {};
      
      public static var openSeverTime:Number = 0;
      
      public static var offsetTime:Number = 0;
      
      public static const minStrengthenProbability:int = 85;
      
      public static const baseStrengthenCD:int = 60;
      
      public static const conquerNeedMovement:int = 1;
      
      public static const maxFatugie:int = 100;
      
      public static var max_reinforce_Lv:int = 180;
      
      public static const OPENGRID:int = 12;
      
      public static const DEPOTOPENGRID:int = 6;
      
      public static const CHANNEL_MAXMSGLEN:int = 20;
      
      public static const CHANNEL_INTEGRATE_MSGLEN:int = 20;
      
      public static const CHAT_SHOWITEM_SPACE:int = 30;
      
      // VHT: cống hiến Beri cho công hội mỗi ngày = cấp x 2500 (gốc 250); server: GuildLogic::getMaxBellyPerDay.
      public static const MEMBER_GUILD_DAY_DEVELOP_BASEVALUE:int = 2500;
      
      public static const GUILD_SCIENCE_BASEVALUE_PERLEV:int = 50000;
      
      public static const GUILD_BANQUET_BASEVALUE_PERLEV:int = 100;
      
      public static const GUILD_MAX_LEVEL:int = 130;
      
      public static const BLOOD_PER_BELLY:int = 10;
      
      public static const BLOOD_USER_MAXBLOODRATE:Number = 5000;
      
      // VHT: Lực hoạt động không giới hạn (gốc int 100000); server: UserConf::MAX_EXECUTION.
      public static const MAX_EXECUTION:Number = 9007199254740991;
      
      public static const MAN:int = 1;
      
      public static const FIGHTCD_PERGOLD:int = 60;
      
      public static const ROOMBUILDCD_PERGOLD:int = 600;
      
      public static const USER_MAX_LEVEL:int = 180;
      
      public static const USER_WORLD_CHAT_LEVEL:int = 15;
      
      public static const USER_PIRATE_CHAT_LEVEL:int = 15;
      
      public static const USER_REWARD_BASE:int = 10000;
      
      public static const GROUP_WEST:int = 1;
      
      public static const GROUP_SOUTH:int = 2;
      
      public static const GROUP_NORTH:int = 3;
      
      public static const RANDOM_FRESH_COSTGOLD:int = 10;
      
      public static const MAX_RECRUITHERO_NUM:int = 10;
      
      public static const PORT_RATE_MAX_DEFAULT:int = 10000;
      
      public static const MAX_HERO_TRAINSLOT:int = 10;
      
      public static const HERO_TRAIN_GAP:int = 60;
      
      public static const PET_TRAIN_GAP:int = 60;
      
      public static const MAX_TRANSFER_NUM:int = 7;
      
      public static const STORE_BUY_TIME:int = 86400;
      
      public static const NEVER_THINK_ABOUT_IT:int = 999;
      
      public static const DAILY_FRESHTIME:int = 4;
      
      public static const EQUIPMENT_NUM:int = 10;
      
      public static const PETSKILL_RATEBASE:int = 10000;
      
      public static const VIP_MAX:int = 12;
      
      public static const MAX_RECRUIT_HERO_NUM:int = 20;
      
      public static const OPEN_RECRUIT_HERO_PRICE:int = 50;
      
      public static const OPEN_NAVY_ASSAUTL_LEVEL:int = 1;
      
      public static const MAX_NAME_CHARACTER:int = 6;
      
      public static const REFRESH_ARENA_PLAYERLIST_PRICE:uint = 5;
      
      public static const JUMP_BATTLE_ANIMATION_NEED_LEVEL:uint = 80;
      
      public static const TREASURE_STRENGTH_NEED_LEVEL:uint = 50;
      
      public static const PRECIOUSE_MAX_LEVEL:uint = 80;
      
      public function Environment()
      {
         super();
      }
   }
}

