package game.xmlParsers.activity.categoryActivity
{
   import game.data.MainData;
   import game.manager.XmlManager;
   import game.xmlParsers.activity.Activity;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class GuildDefendActi extends Activity
   {
      
      public static var activityTime:Number;
      
      public static var permitTime:Number;
      
      public static var setTimes:int;
      
      public function GuildDefendActi(param1:XML)
      {
         super(param1);
         var _loc2_:XML = XmlManager.getXml("guildboss").children()[0];
         activityTime = int(_loc2_.@lastTime) * 60 * 1000;
         permitTime = int(_loc2_.@permitTime) * 60 * 1000;
         setTimes = int(_loc2_.@activityNum);
      }
      
      override public function isShow() : Boolean
      {
         if(MainData.getInstance().userData.guild_id == 0)
         {
            return false;
         }
         var _loc1_:XML = XmlManager.getXml("guildboss").children()[0];
         var _loc2_:int = int(_loc1_.@needLevel);
         if(MainData.getInstance().guildData.guild_level < _loc2_)
         {
            return false;
         }
         return true;
      }
      
      override public function isActive() : Boolean
      {
         if(!this.isShow())
         {
            return false;
         }
         if(!MainData.getInstance().guildData.guildboss_isset)
         {
            return false;
         }
         var _loc1_:Number = TimeManager.getInstance().getTime();
         var _loc2_:Number = MainData.getInstance().guildData.guildboss_starttime;
         _loc2_ += offSet;
         var _loc3_:Number = _loc2_ + activityTime;
         _loc3_ += offSet;
         if(_loc2_ < _loc1_ && _loc1_ < _loc3_)
         {
            return true;
         }
         return false;
      }
      
      override public function get timeInfo() : String
      {
         var _loc4_:Date = null;
         var _loc5_:String = null;
         var _loc6_:String = null;
         if(MainData.getInstance().guildData.guildboss_count <= 0)
         {
            return Globalization.getString("activity.126");
         }
         if(!MainData.getInstance().guildData.guildboss_isset)
         {
            return Globalization.getString("activity.125");
         }
         var _loc1_:Number = TimeManager.getInstance().getTime();
         var _loc2_:Number = MainData.getInstance().guildData.guildboss_starttime;
         var _loc3_:Number = _loc2_ + activityTime;
         _loc3_ += offSet;
         if(_loc1_ < _loc3_)
         {
            _loc4_ = new Date(_loc2_);
            _loc5_ = _loc4_.hours + "";
            _loc6_ = _loc4_.minutes + "";
            if(_loc5_.length < 2)
            {
               _loc5_ = "0" + _loc5_;
            }
            if(_loc6_.length < 2)
            {
               _loc6_ = "0" + _loc6_;
            }
            return StringUtil.substitute(Globalization.getString("activity.124"),_loc5_,_loc6_);
         }
         return Globalization.getString("activity.125");
      }
      
      override public function surplusOpenTime() : Number
      {
         if(this.isActive() || !this.isShow())
         {
            return Number.MAX_VALUE;
         }
         var _loc1_:Number = Number.MAX_VALUE - 1000;
         var _loc2_:Number = 0;
         var _loc3_:Number = TimeManager.getInstance().getTime();
         var _loc4_:Number = MainData.getInstance().guildData.guildboss_starttime;
         _loc2_ = _loc4_ + offSet - _loc3_;
         if(_loc2_ > 0 && _loc2_ < _loc1_)
         {
            _loc1_ = _loc2_;
         }
         return _loc1_ + 1000;
      }
      
      override public function surplusTime() : Number
      {
         if(!this.isActive())
         {
            return 0;
         }
         var _loc1_:Number = TimeManager.getInstance().getTime();
         var _loc2_:Number = MainData.getInstance().guildData.guildboss_starttime;
         var _loc3_:Number = _loc2_ + activityTime;
         return (_loc3_ + offSet - _loc1_) / 1000;
      }
      
      public function canJoinActivity() : Boolean
      {
         var _loc1_:XML = XmlManager.getXml("guildboss").children()[0];
         var _loc2_:int = int(_loc1_.@joinTime);
         var _loc3_:int = int(_loc1_.@activityNum);
         var _loc4_:Number = _loc2_ * 24 * 60 * 60 * 1000;
         var _loc5_:Number = MainData.getInstance().guildData.join_guild_time;
         var _loc6_:Number = TimeManager.getInstance().getTime();
         var _loc7_:int = MainData.getInstance().guildData.guildboss_jointimes;
         var _loc8_:Number = MainData.getInstance().guildData.guildboss_starttime;
         var _loc9_:Number = MainData.getInstance().guildData.guildboss_lastattack;
         var _loc10_:Number = TimeManager.getDiffTime(_loc8_,_loc9_);
         if(_loc6_ - _loc5_ > _loc4_)
         {
            if(_loc7_ < _loc3_)
            {
               return true;
            }
            if(_loc10_ > 0)
            {
               return true;
            }
         }
         return false;
      }
      
      public function isOver() : Boolean
      {
         var _loc1_:Number = TimeManager.getInstance().getTime();
         var _loc2_:Number = MainData.getInstance().guildData.guildboss_starttime;
         var _loc3_:Number = _loc2_ + activityTime;
         return _loc1_ > _loc3_;
      }
   }
}

