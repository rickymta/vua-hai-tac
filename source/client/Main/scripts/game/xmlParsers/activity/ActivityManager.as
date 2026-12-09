package game.xmlParsers.activity
{
   import game.data.serviceChallenge.ServiceChallengeState;
   import game.manager.XmlManager;
   import game.xmlParsers.activity.categoryActivity.BoatChallengeActi;
   import game.xmlParsers.activity.categoryActivity.GuildChallengeActi;
   import game.xmlParsers.activity.categoryActivity.GuildDefendActi;
   import game.xmlParsers.activity.categoryActivity.PeakFightActi;
   import game.xmlParsers.activity.categoryActivity.PirateArenaActi;
   import game.xmlParsers.activity.categoryActivity.RandomBossActi;
   import game.xmlParsers.activity.categoryActivity.ServerChallengeActi;
   import game.xmlParsers.activity.categoryActivity.StrongWorldFightActi;
   import game.xmlParsers.activity.categoryActivity.TeamChallengeActi;
   import game.xmlParsers.activity.categoryActivity.WorldTreeActi;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.StringToDate;
   import util.time.TimeManager;
   
   public class ActivityManager
   {
      
      private static var _xml:XML;
      
      private static var _activityMap:Vector.<Activity>;
      
      public static const NEED_EFFECT_ACTI:Array = [ActivityType.BATTLE_GROUND,ActivityType.LEITAI,ActivityType.STRIDE_BATTLE,ActivityType.STRIDE_GUILD_BATTLE,ActivityType.ROB_MONSTER,ActivityType.STRIDE_TEAM_BATTLE,ActivityType.STRIDE_BOAT_BATTLE,ActivityType.PIRATE_ARENA_BATTLE,ActivityType.GUILD_DEFEND,ActivityType.PEAK_FIGHT];
      
      public function ActivityManager()
      {
         super();
      }
      
      public static function initData(param1:XML) : void
      {
         var _loc2_:XML = null;
         _xml = param1;
         _activityMap = Vector.<Activity>([]);
         for each(_loc2_ in _xml.children())
         {
            if(int(_loc2_.config.@type) == ActivityType.STRIDE_BATTLE)
            {
               _activityMap.push(new ServerChallengeActi(_loc2_));
            }
            else if(int(_loc2_.config.@type) == ActivityType.WORLD_TREE)
            {
               _activityMap.push(new WorldTreeActi(_loc2_));
            }
            else if(int(_loc2_.config.@type) == ActivityType.STRIDE_GUILD_BATTLE)
            {
               _activityMap.push(new GuildChallengeActi(_loc2_));
            }
            else if(int(_loc2_.config.@type) == ActivityType.ROB_MONSTER)
            {
               _activityMap.push(new RandomBossActi(_loc2_));
            }
            else if(int(_loc2_.config.@type) == ActivityType.STRIDE_TEAM_BATTLE)
            {
               _activityMap.push(new TeamChallengeActi(_loc2_));
            }
            else if(int(_loc2_.config.@type) == ActivityType.STRIDE_BOAT_BATTLE)
            {
               _activityMap.push(new BoatChallengeActi(_loc2_));
            }
            else if(int(_loc2_.config.@type) == ActivityType.PIRATE_ARENA_BATTLE)
            {
               _activityMap.push(new PirateArenaActi(_loc2_));
            }
            else if(int(_loc2_.config.@type) == ActivityType.GUILD_DEFEND)
            {
               _activityMap.push(new GuildDefendActi(_loc2_));
            }
            else if(int(_loc2_.config.@type) == ActivityType.STRONG_WORLD_FIGHT)
            {
               _activityMap.push(new StrongWorldFightActi(_loc2_));
            }
            else if(int(_loc2_.config.@type) == ActivityType.PEAK_FIGHT)
            {
               _activityMap.push(new PeakFightActi(_loc2_));
            }
            else
            {
               _activityMap.push(new Activity(_loc2_));
            }
         }
      }
      
      public static function getActivityByID(param1:int) : Activity
      {
         var _loc2_:Activity = null;
         for each(_loc2_ in _activityMap)
         {
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public static function getAllActivities() : Vector.<Activity>
      {
         return _activityMap;
      }
      
      public static function getDayStr(param1:int) : String
      {
         switch(param1)
         {
            case 0:
               return Globalization.getString("activity.24");
            case 1:
               return Globalization.getString("activity.25");
            case 2:
               return Globalization.getString("activity.26");
            case 3:
               return Globalization.getString("activity.27");
            case 4:
               return Globalization.getString("activity.28");
            case 5:
               return Globalization.getString("activity.29");
            case 6:
               return Globalization.getString("activity.30");
            default:
               return "";
         }
      }
      
      public static function parseDateToTimeDesc(param1:String) : String
      {
         var _loc2_:Number = TimeManager.getInstance().getTime();
         var _loc3_:Date = ServiceChallengeState.parseStringToTime(param1);
         var _loc4_:Date = new Date(_loc3_.fullYear,_loc3_.month,_loc3_.date,0,0,0);
         var _loc5_:Date = new Date(_loc3_.fullYear,_loc3_.month,_loc3_.date,23,59,59);
         var _loc6_:String = "";
         if(_loc4_.time < _loc2_ && _loc2_ <= _loc5_.time)
         {
            if(_loc3_.minutes == 0)
            {
               _loc6_ = StringUtil.substitute(Globalization.getString("ServiceChallenge.60"),_loc3_.hours);
            }
            else
            {
               _loc6_ = StringUtil.substitute(Globalization.getString("ServiceChallenge.61"),_loc3_.hours,_loc3_.minutes);
            }
            return _loc6_;
         }
         _loc2_ += 24 * 3600000;
         if(_loc4_.time < _loc2_ && _loc2_ <= _loc5_.time)
         {
            if(_loc3_.minutes == 0)
            {
               _loc6_ = StringUtil.substitute(Globalization.getString("ServiceChallenge.58"),_loc3_.hours);
            }
            else
            {
               _loc6_ = StringUtil.substitute(Globalization.getString("ServiceChallenge.59"),_loc3_.hours,_loc3_.minutes);
            }
            return _loc6_;
         }
         if(_loc3_.minutes == 0)
         {
            _loc6_ = StringUtil.substitute(Globalization.getString("ServiceChallenge.56"),_loc3_.fullYear,_loc3_.month + 1,_loc3_.date,_loc3_.hours);
         }
         else
         {
            _loc6_ = StringUtil.substitute(Globalization.getString("ServiceChallenge.57"),_loc3_.fullYear,_loc3_.month + 1,_loc3_.date,_loc3_.hours,_loc3_.minutes);
         }
         return _loc6_;
      }
      
      public static function parseTimeStrToDesc(param1:String) : String
      {
         var _loc2_:String = "";
         var _loc3_:Date = ServiceChallengeState.parseStringToTime(param1);
         if(_loc3_.minutes == 0)
         {
            _loc2_ = StringUtil.substitute(Globalization.getString("ServiceChallenge.56"),_loc3_.fullYear,_loc3_.month + 1,_loc3_.date,_loc3_.hours);
         }
         else
         {
            _loc2_ = StringUtil.substitute(Globalization.getString("ServiceChallenge.57"),_loc3_.fullYear,_loc3_.month + 1,_loc3_.date,_loc3_.hours,_loc3_.minutes);
         }
         return _loc2_;
      }
      
      public static function getCurWorldTreeXML() : XML
      {
         var _loc5_:XML = null;
         var _loc6_:Date = null;
         var _loc7_:XML = null;
         var _loc1_:XML = XmlManager.getXml("daimonapple");
         var _loc2_:Number = TimeManager.getInstance().getTime();
         var _loc3_:int = _loc1_.children().length();
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = _loc1_.children()[_loc4_];
            _loc6_ = ServiceChallengeState.parseStringToTime(_loc5_.@enterEndTime);
            if(_loc2_ < _loc6_.time)
            {
               return _loc5_;
            }
            _loc7_ = _loc1_.children()[_loc4_ + 1];
            if(!_loc7_)
            {
               return null;
            }
            _loc4_++;
         }
         return null;
      }
      
      public static function getCurCardLuckyXML() : XML
      {
         var _loc4_:XML = null;
         var _loc6_:Date = null;
         var _loc7_:Date = null;
         var _loc1_:XML = XmlManager.getXml("cardguess_activity");
         var _loc2_:Number = TimeManager.getInstance().getTime();
         var _loc3_:int = _loc1_.children().length();
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_)
         {
            _loc4_ = _loc1_.children()[_loc5_];
            _loc6_ = StringToDate.parseTimeStrToDate(_loc4_.@startTime);
            _loc7_ = StringToDate.parseTimeStrToDate(_loc4_.@endTime);
            if(_loc6_.time < _loc2_ && _loc7_.time > _loc2_)
            {
               return _loc4_;
            }
            _loc5_++;
         }
         return null;
      }
      
      public static function getPirateArenaTips(param1:int, param2:Boolean = false) : XML
      {
         var _loc6_:XML = null;
         var _loc7_:int = 0;
         var _loc8_:XML = null;
         var _loc3_:XML = XmlManager.getXml("win_streak_arena");
         var _loc4_:int = _loc3_.children().length();
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            _loc6_ = _loc3_.children()[_loc5_];
            _loc7_ = int(_loc6_.@killNum);
            if(param2)
            {
               if(param1 < _loc7_)
               {
                  return null;
               }
               if(param1 == _loc7_)
               {
                  return _loc6_;
               }
               _loc8_ = _loc3_.children()[_loc5_ + 1];
               if(!_loc8_)
               {
                  return _loc6_;
               }
               if(param1 < int(_loc8_.@killNum))
               {
                  return _loc6_;
               }
            }
            else if(_loc7_ == param1)
            {
               return _loc6_;
            }
            _loc5_++;
         }
         return null;
      }
   }
}

