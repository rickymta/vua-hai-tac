package game.data.serviceChallenge
{
   import game.manager.XmlManager;
   import util.time.TimeManager;
   
   public class GuildChallengeState
   {
      
      public static const STATE_UNSTART:String = "guildChallenge_unstart";
      
      public static const STATE_SIGN:String = "guildChallenge_sign";
      
      public static const STATE_SIGN_BETWEEN_SELECT:String = "guildChallenge_between_signAndSelect";
      
      public static const STATE_SELECT:String = "guildChallenge_select";
      
      public static const STATE_PROMOTION:String = "guildChallenge_promotion";
      
      public static const STATE_OVER:String = "guildChallenge_over";
      
      public static const STATE_8:String = "8";
      
      public static const STATE_4:String = "4";
      
      public static const STATE_2:String = "2";
      
      public static const STATE_1:String = "1";
      
      public static const STATE_PROMOTION_OVER:String = "0";
      
      public function GuildChallengeState()
      {
         super();
      }
      
      public static function getCurWholeProgressState(param1:int) : String
      {
         var curTime:Number = NaN;
         var xml:XML = null;
         var signStartTimeStr:String = null;
         var startTime:Number = NaN;
         var signOverTimeStr:String = null;
         var signOverTime:Number = NaN;
         var promotedTime:Array = null;
         var selectStartTime:Number = NaN;
         var selectOverTime:Number = NaN;
         var promotionOverTime:Number = NaN;
         var id:int = param1;
         curTime = TimeManager.getInstance().getTime();
         xml = XmlManager.getXml("guildConquest").children().(@id == id)[0];
         if(!xml)
         {
            return STATE_OVER;
         }
         signStartTimeStr = xml.@signTime.split("|")[0];
         startTime = ServiceChallengeState.parseStringToTime(signStartTimeStr).time;
         if(curTime < startTime)
         {
            return STATE_UNSTART;
         }
         signOverTimeStr = xml.@signTime.split("|")[1];
         signOverTime = ServiceChallengeState.parseStringToTime(signOverTimeStr).time;
         if(curTime < signOverTime)
         {
            return STATE_SIGN;
         }
         promotedTime = String(xml.@promoted_time).split(",");
         selectStartTime = ServiceChallengeState.parseStringToTime(promotedTime[0].split("|")[0]).time;
         if(curTime < selectStartTime)
         {
            return STATE_SIGN_BETWEEN_SELECT;
         }
         selectOverTime = ServiceChallengeState.parseStringToTime(promotedTime[0].split("|")[1]).time;
         if(curTime < selectOverTime)
         {
            return STATE_SELECT;
         }
         promotionOverTime = ServiceChallengeState.parseStringToTime(promotedTime[4].split("|")[1]).time;
         if(curTime < promotionOverTime)
         {
            return STATE_PROMOTION;
         }
         return STATE_OVER;
      }
      
      public static function getPromoteProcessState(param1:int) : String
      {
         var _loc2_:Number = TimeManager.getInstance().getTime();
         return getRankByTime(_loc2_,param1);
      }
      
      public static function getRankByTime(param1:Number, param2:int) : String
      {
         var xml:XML = null;
         var time:Number = param1;
         var id:int = param2;
         xml = XmlManager.getXml("guildConquest").children().(@id == id)[0];
         if(xml == null)
         {
            return STATE_PROMOTION_OVER;
         }
         if(curTimeIsInTimePro(xml,1,time))
         {
            return STATE_8;
         }
         if(curTimeIsInTimePro(xml,2,time))
         {
            return STATE_4;
         }
         if(curTimeIsInTimePro(xml,3,time))
         {
            return STATE_2;
         }
         if(curTimeIsInTimePro(xml,4,time))
         {
            return STATE_1;
         }
         return STATE_PROMOTION_OVER;
      }
      
      private static function curTimeIsInTimePro(param1:XML, param2:int, param3:Number) : Boolean
      {
         var _loc4_:Array = String(param1.@promoted_time).split(",");
         var _loc5_:Array = _loc4_[param2 - 1].split("|");
         var _loc6_:Array = _loc4_[param2].split("|");
         return param3 >= ServiceChallengeState.parseStringToTime(_loc5_[1]).time && param3 < ServiceChallengeState.parseStringToTime(_loc6_[1]).time;
      }
      
      public static function getSignStartTime(param1:int) : Date
      {
         var xml:XML = null;
         var id:int = param1;
         xml = XmlManager.getXml("guildConquest").children().(@id == id)[0];
         return ServiceChallengeState.parseStringToTime(String(xml.@signTime).split("|")[0]);
      }
   }
}

