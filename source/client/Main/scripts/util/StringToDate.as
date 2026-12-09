package util
{
   import game.Environment;
   import mx.utils.StringUtil;
   import util.time.TimeManager;
   
   public class StringToDate
   {
      
      public function StringToDate()
      {
         super();
      }
      
      public static function parseTimeStrToDate(param1:String) : Date
      {
         return new Date(param1.substr(0,4),int(param1.substr(4,2)) - 1,param1.substr(6,2),param1.substr(8,2),param1.substr(10,2),param1.substr(12,2));
      }
      
      public static function parseCountTime(param1:int) : String
      {
         var _loc2_:String = (param1 / 3600 >> 0).toString();
         if(_loc2_.length < 2)
         {
            _loc2_ = "0" + _loc2_;
         }
         param1 -= (param1 / 3600 >> 0) * 3600;
         var _loc3_:String = (param1 / 60 >> 0).toString();
         if(_loc3_.length < 2)
         {
            _loc3_ = "0" + _loc3_;
         }
         var _loc4_:String = (param1 % 60 >> 0).toString();
         if(_loc4_.length < 2)
         {
            _loc4_ = "0" + _loc4_;
         }
         return StringUtil.substitute(Globalization.getString("Globalization.403"),_loc2_,_loc3_,_loc4_);
      }
      
      public static function parseTimeStr(param1:int, param2:int, param3:int) : String
      {
         var _loc4_:String = param1.toString();
         if(_loc4_.length < 2)
         {
            _loc4_ = "0" + _loc4_;
         }
         var _loc5_:String = param2.toString();
         if(_loc5_.length < 2)
         {
            _loc5_ = "0" + _loc5_;
         }
         var _loc6_:String = param3.toString();
         if(_loc6_.length < 2)
         {
            _loc6_ = "0" + _loc6_;
         }
         return _loc4_ + "：" + _loc5_ + "：" + _loc6_;
      }
      
      public static function parseTimeString(param1:String, param2:Boolean = false) : String
      {
         var _loc3_:Date = parseTimeStrToDate(param1);
         var _loc4_:String = int(_loc3_.month + 1) + "";
         var _loc5_:String = _loc3_.date + "";
         var _loc6_:String = _loc3_.hours + "";
         var _loc7_:String = _loc3_.minutes + "";
         if(_loc4_.length < 2)
         {
            _loc4_ = "0" + _loc4_;
         }
         if(_loc5_.length < 2)
         {
            _loc5_ = "0" + _loc5_;
         }
         if(_loc6_.length < 2)
         {
            _loc6_ = "0" + _loc6_;
         }
         if(_loc7_.length < 2)
         {
            _loc7_ = "0" + _loc7_;
         }
         if(param2)
         {
            return StringUtil.substitute(Globalization.getString("cardLucky.39"),_loc3_.fullYear,_loc4_,_loc5_,_loc6_,_loc7_);
         }
         return StringUtil.substitute(Globalization.getString("playerReturn.7"),_loc3_.fullYear,_loc4_,_loc5_,_loc6_);
      }
      
      public static function parseDateString(param1:Number, param2:String = "chinese") : String
      {
         var _loc3_:Date = new Date(param1);
         var _loc4_:String = int(_loc3_.month + 1) + "";
         var _loc5_:String = _loc3_.date + "";
         var _loc6_:String = _loc3_.hours + "";
         var _loc7_:String = _loc3_.minutes + "";
         if(_loc4_.length < 2)
         {
            _loc4_ = "0" + _loc4_;
         }
         if(_loc5_.length < 2)
         {
            _loc5_ = "0" + _loc5_;
         }
         if(_loc6_.length < 2)
         {
            _loc6_ = "0" + _loc6_;
         }
         if(_loc7_.length < 2)
         {
            _loc7_ = "0" + _loc7_;
         }
         if(param2 == "chinese")
         {
            return StringUtil.substitute(Globalization.getString("cardLucky.14"),_loc3_.fullYear,_loc4_,_loc5_,_loc6_,_loc7_);
         }
         return StringUtil.substitute(Globalization.getString("cardLucky.39"),_loc3_.fullYear,_loc4_,_loc5_,_loc6_,_loc7_);
      }
      
      public static function parseDateToShortString(param1:*, param2:String = "chinese", param3:Boolean = false) : String
      {
         var _loc4_:Date = null;
         if(param3)
         {
            _loc4_ = parseTimeStrToDate(param1);
         }
         else
         {
            _loc4_ = new Date(param1);
         }
         var _loc5_:String = int(_loc4_.month + 1) + "";
         var _loc6_:String = _loc4_.date + "";
         var _loc7_:String = _loc4_.hours + "";
         var _loc8_:String = _loc4_.minutes + "";
         var _loc9_:String = _loc4_.seconds + "";
         if(_loc5_.length < 2)
         {
            _loc5_ = "0" + _loc5_;
         }
         if(_loc6_.length < 2)
         {
            _loc6_ = "0" + _loc6_;
         }
         if(_loc7_.length < 2)
         {
            _loc7_ = "0" + _loc7_;
         }
         if(_loc8_.length < 2)
         {
            _loc8_ = "0" + _loc8_;
         }
         if(_loc9_.length < 2)
         {
            _loc9_ = "0" + _loc9_;
         }
         if(param2 == "chinese")
         {
            if(param3)
            {
               return StringUtil.substitute(Globalization.getString("integralBackModule.8"),_loc4_.fullYear,_loc5_,_loc6_,_loc7_,_loc8_,_loc9_);
            }
            return StringUtil.substitute(Globalization.getString("integralBackModule.3"),_loc4_.fullYear,_loc5_,_loc6_);
         }
         return StringUtil.substitute(Globalization.getString("integralBackModule.3"),_loc4_.fullYear,_loc5_,_loc6_);
      }
      
      public static function judeIsOneDay(param1:String) : Boolean
      {
         var _loc2_:Date = parseTimeStrToDate(param1);
         var _loc3_:Number = _loc2_.getDate();
         var _loc4_:Number = TimeManager.getInstance().getDate();
         if(_loc3_ == _loc4_)
         {
            return true;
         }
         return false;
      }
      
      public static function praseTimeStrToNum(param1:String) : Number
      {
         var _loc2_:Date = null;
         if(param1 == "0")
         {
            return 0;
         }
         var _loc3_:String = param1;
         var _loc4_:Date = new Date(TimeManager.getInstance().getTime());
         _loc4_.hours = parseInt(_loc3_.slice(0,2));
         _loc4_.minutes = parseInt(_loc3_.slice(2,4));
         _loc4_.seconds = parseInt(_loc3_.slice(4));
         _loc2_ = _loc4_;
         return Number(_loc2_.time);
      }
      
      public static function transferOpenTimeToDate() : Date
      {
         var _loc1_:Array = Environment.loadingParams.openDateTime.toString().split("-");
         return new Date(_loc1_[0],_loc1_[1] - 1,_loc1_[2],_loc1_[3],_loc1_[4],_loc1_[5]);
      }
      
      public static function transferTimeSeason() : Number
      {
         var _loc1_:Date = transferOpenTimeToDate();
         var _loc2_:Number = _loc1_.timezoneOffset;
         var _loc3_:Date = new Date(TimeManager.getInstance().getTime());
         var _loc4_:Number = _loc3_.timezoneOffset;
         var _loc5_:Number = _loc2_ - _loc4_;
         var _loc6_:Number = TimeManager.getInstance().getTime();
         return _loc6_ + _loc5_ * 60 * 1000;
      }
   }
}

