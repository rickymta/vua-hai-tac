package game.data.serviceChallenge
{
   import game.manager.XmlManager;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class ServiceChallengeState
   {
      
      public static const STATE_UNSTART:String = "serviceChallenge_unstart";
      
      public static const STATE_SIGN:String = "serviceChallenge_sign";
      
      public static const STATE_SIGN_BETWEEN_SELECT:String = "serviceChallenge_between_signAndSelect";
      
      public static const STATE_SELECT_INNER:String = "serviceChallenge_select_inner";
      
      public static const STATE_PROMOTION_INNER:String = "serviceChallenge_promotion_inner";
      
      public static const STATE_INNEROVER_BETWEEN_STRIDE:String = "serviceChallenge_innerover_between_stride";
      
      public static const STATE_STRIDE_SELECT:String = "serviceChallenge_stride_select";
      
      public static const STATE_PROMOTION_STRIDE:String = "serviceChallenge_promotion_stride";
      
      public static const STATE_OVER:String = "serviceChallenge_over";
      
      public static const STATE_BEFORE_WAR:String = "serviceChallenge_beforeWar";
      
      public static const STATE_INNERSERVICE:String = "serviceChallenge_innerService";
      
      public static const STATE_CROSSSERVICE:String = "serviceChallenge_crossService";
      
      public static const STATE_16:String = "16";
      
      public static const STATE_8:String = "8";
      
      public static const STATE_4:String = "4";
      
      public static const STATE_2:String = "2";
      
      public static const STATE_1:String = "1";
      
      public static const STATE_PROMOTION_OVER:String = "0";
      
      public static const TYPE_DAY_HOURS_MINITE:String = "type_day_hours_minite";
      
      public static const TYPE_HOURS_MINITE:String = "type_hours_minite";
      
      public function ServiceChallengeState()
      {
         super();
      }
      
      public static function getCurWholeProgressState(param1:int) : String
      {
         var curTime:Number = NaN;
         var xml:XML = null;
         var startTime:Number = NaN;
         var signOverTime:Number = NaN;
         var firstTime:Array = null;
         var innerSelectStartTime:Number = NaN;
         var selectOverTime:Number = NaN;
         var promotionOverTimeInner:Number = NaN;
         var lastTime:Array = null;
         var lastSelectStartTime:Number = NaN;
         var lastSelectOverTime:Number = NaN;
         var promotionOverTimeStride:Number = NaN;
         var id:int = param1;
         curTime = TimeManager.getInstance().getTime();
         xml = XmlManager.getXml("conquest").children().(@id == id)[0];
         if(!xml)
         {
            return STATE_OVER;
         }
         startTime = parseStringToTime(xml.@signTime.split("|")[0]).time;
         if(curTime < startTime)
         {
            return STATE_UNSTART;
         }
         signOverTime = parseStringToTime(xml.@signTime.split("|")[1]).time;
         if(curTime < signOverTime)
         {
            return STATE_SIGN;
         }
         firstTime = String(xml.@first_Time).split(",");
         innerSelectStartTime = parseStringToTime(firstTime[0].split("|")[0]).time;
         if(curTime < innerSelectStartTime)
         {
            return STATE_SIGN_BETWEEN_SELECT;
         }
         selectOverTime = parseStringToTime(firstTime[0].split("|")[1]).time;
         if(curTime < selectOverTime)
         {
            return STATE_SELECT_INNER;
         }
         promotionOverTimeInner = parseStringToTime(firstTime[5].split("|")[1]).time;
         if(curTime < promotionOverTimeInner)
         {
            return STATE_PROMOTION_INNER;
         }
         lastTime = String(xml.@last_time).split(",");
         lastSelectStartTime = parseStringToTime(lastTime[0].split("|")[0]).time;
         if(curTime < lastSelectStartTime)
         {
            return STATE_INNEROVER_BETWEEN_STRIDE;
         }
         lastSelectOverTime = parseStringToTime(lastTime[0].split("|")[1]).time;
         if(curTime < lastSelectOverTime)
         {
            return STATE_STRIDE_SELECT;
         }
         promotionOverTimeStride = parseStringToTime(lastTime[5].split("|")[1]).time;
         if(curTime < promotionOverTimeStride)
         {
            return STATE_PROMOTION_STRIDE;
         }
         return STATE_OVER;
      }
      
      public static function getWhichChallengeState(param1:int) : String
      {
         var curTime:Number = NaN;
         var xml:XML = null;
         var firstTime:Array = null;
         var firstSelectStartTime:Number = NaN;
         var lastTime:Array = null;
         var lastSelectStartTime:Number = NaN;
         var id:int = param1;
         curTime = TimeManager.getInstance().getTime();
         xml = XmlManager.getXml("conquest").children().(@id == id)[0];
         if(xml == null)
         {
            return STATE_CROSSSERVICE;
         }
         firstTime = String(xml.@first_Time).split(",");
         firstSelectStartTime = parseStringToTime(firstTime[0].split("|")[0]).time;
         lastTime = String(xml.@last_time).split(",");
         lastSelectStartTime = parseStringToTime(lastTime[0].split("|")[0]).time;
         if(curTime < firstSelectStartTime)
         {
            return STATE_BEFORE_WAR;
         }
         if(firstSelectStartTime <= curTime && curTime < lastSelectStartTime)
         {
            return STATE_INNERSERVICE;
         }
         return STATE_CROSSSERVICE;
      }
      
      public static function getSignStartTime(param1:int) : Date
      {
         var xml:XML = null;
         var id:int = param1;
         xml = XmlManager.getXml("conquest").children().(@id == id)[0];
         return parseStringToTime(String(xml.@signTime).split("|")[0]);
      }
      
      public static function getQualifierProcessState(param1:int) : String
      {
         var _loc2_:Number = TimeManager.getInstance().getTime();
         return getRankByTime(_loc2_,param1);
      }
      
      public static function getRankByTime(param1:Number, param2:int) : String
      {
         var xml:XML = null;
         var time:Number = param1;
         var id:int = param2;
         xml = XmlManager.getXml("conquest").children().(@id == id)[0];
         if(xml == null)
         {
            return STATE_PROMOTION_OVER;
         }
         if(curTimeIsInTimePro(xml,1,time))
         {
            return STATE_16;
         }
         if(curTimeIsInTimePro(xml,2,time))
         {
            return STATE_8;
         }
         if(curTimeIsInTimePro(xml,3,time))
         {
            return STATE_4;
         }
         if(curTimeIsInTimePro(xml,4,time))
         {
            return STATE_2;
         }
         if(curTimeIsInTimePro(xml,5,time))
         {
            return STATE_1;
         }
         return STATE_PROMOTION_OVER;
      }
      
      public static function parseStringToTime(param1:String) : Date
      {
         return new Date(param1.substr(0,4),int(param1.substr(4,2)) - 1,param1.substr(6,2),param1.substr(8,2),param1.substr(10,2),param1.substr(12,2));
      }
      
      public static function parseStringToTimeByType(param1:String, param2:String) : String
      {
         var _loc3_:Date = parseStringToTime(param1);
         return parseDateToTimeStrByType(_loc3_,param2);
      }
      
      public static function parseDateToTimeStrByType(param1:Date, param2:String) : String
      {
         var _loc4_:Date = null;
         var _loc5_:Date = null;
         var _loc6_:Number = NaN;
         var _loc3_:String = "";
         switch(param2)
         {
            case TYPE_DAY_HOURS_MINITE:
               _loc3_ = fillTimeToNormal(param1.hours.toString()) + "：" + fillTimeToNormal(param1.minutes.toString());
               _loc4_ = new Date(param1.fullYear,param1.month,param1.date,0,0,0);
               _loc5_ = new Date(param1.fullYear,param1.month,param1.date,23,59,59);
               _loc6_ = TimeManager.getInstance().getTime();
               if(_loc4_.time < _loc6_ && _loc6_ <= _loc5_.time)
               {
                  _loc3_ = Globalization.getString("ServiceChallenge.88") + _loc3_;
               }
               else
               {
                  _loc6_ += 24 * 3600000;
                  if(_loc4_.time < _loc6_ && _loc6_ <= _loc5_.time)
                  {
                     _loc3_ = Globalization.getString("ServiceChallenge.89") + _loc3_;
                  }
                  else
                  {
                     _loc3_ = StringUtil.substitute(Globalization.getString("guildService.20"),param1.fullYear,param1.month,param1.date) + _loc3_;
                  }
               }
               break;
            case TYPE_HOURS_MINITE:
               _loc3_ = fillTimeToNormal(param1.hours.toString()) + ":" + fillTimeToNormal(param1.minutes.toString());
         }
         return _loc3_;
      }
      
      private static function fillTimeToNormal(param1:String) : String
      {
         if(param1.length == 1)
         {
            param1 = "0" + param1;
         }
         return param1;
      }
      
      private static function curTimeIsInTimePro(param1:XML, param2:int, param3:Number) : Boolean
      {
         var _loc6_:Array = null;
         var _loc7_:Array = null;
         var _loc4_:Array = String(param1.@first_Time).split(",");
         var _loc5_:Array = String(param1.@last_time).split(",");
         if(param2 == 0)
         {
            _loc6_ = String(param1.@signTime).split("|");
            _loc7_ = _loc4_[_loc4_.length - 1].split("|");
         }
         else
         {
            _loc6_ = _loc4_[param2 - 1].split("|");
            _loc7_ = _loc5_[param2 - 1].split("|");
         }
         var _loc8_:Array = _loc4_[param2].split("|");
         var _loc9_:Array = _loc5_[param2].split("|");
         var _loc10_:Boolean = param3 >= parseStringToTime(_loc6_[1]).time && param3 < parseStringToTime(_loc8_[1]).time;
         var _loc11_:Boolean = param3 >= parseStringToTime(_loc7_[1]).time && param3 < parseStringToTime(_loc9_[1]).time;
         return _loc10_ || _loc11_;
      }
   }
}

