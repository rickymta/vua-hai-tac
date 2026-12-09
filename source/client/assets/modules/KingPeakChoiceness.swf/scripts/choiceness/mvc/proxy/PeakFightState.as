package choiceness.mvc.proxy
{
   import game.manager.XmlManager;
   import util.time.TimeManager;
   
   public class PeakFightState
   {
      
      public static const STATE_SIGN:String = "sign";
      
      public static const STATE_SELECT_WINNER:String = "select_winner";
      
      public static const STATE_PROMOTION_WINNER:String = "promotion_winner";
      
      public static const STATE_PART_16:String = "part_16";
      
      public static const STATE_PART_8:String = "part_8";
      
      public static const STATE_PART_4:String = "part_4";
      
      public static const STATE_PART_2:String = "part_2";
      
      public static const STATE_PART_1:String = "part_1";
      
      public static const STATE_FINAL_WINNER:String = "final_winner";
      
      public static const STATE_ALL_2:String = "all_2";
      
      public static const STATE_ALL_1:String = "all_1";
      
      public static const STATE_GET_PRIZE:String = "get_prize";
      
      public static const STATE_ACTIVITY_OVER:String = "activity_over";
      
      public function PeakFightState()
      {
         super();
      }
      
      public static function getCurWholeProgressState(param1:int) : String
      {
         var _loc2_:Number = Number(TimeManager.getInstance().getTime());
         var _loc3_:XML = getXMLById(param1);
         if(!_loc3_)
         {
            return PeakFightState.STATE_ACTIVITY_OVER;
         }
         var _loc4_:Array = String(_loc3_.@signTime).split("|");
         var _loc5_:Date = PeakFightState.parseDate(_loc4_[0]);
         var _loc6_:Date = PeakFightState.parseDate(_loc4_[1]);
         var _loc7_:Number = Number(_loc3_.@cd_time_fresh.split("|")[1]);
         var _loc8_:Number = _loc6_.time - _loc7_ * 1000;
         if(_loc2_ < _loc5_.time)
         {
            return PeakFightState.STATE_ACTIVITY_OVER;
         }
         if(checkTimeInRange([_loc5_.time,_loc8_],_loc2_))
         {
            return PeakFightState.STATE_SIGN;
         }
         var _loc9_:Array = String(_loc3_.@first_Time).split(",");
         var _loc10_:Array = getDateWholeTime(_loc9_[0]);
         if(checkTimeInRange([_loc10_[0],_loc10_[1]],_loc2_))
         {
            return PeakFightState.STATE_SELECT_WINNER;
         }
         var _loc11_:Array = getDateWholeTime(_loc9_[0]);
         var _loc12_:Array = getDateWholeTime(_loc9_[5]);
         if(checkTimeInRange([_loc11_[0],_loc12_[1]],_loc2_))
         {
            return PeakFightState.STATE_PROMOTION_WINNER;
         }
         var _loc13_:Array = getDateWholeTime(_loc9_[5]);
         var _loc14_:Array = getDateWholeTime(_loc9_[7]);
         if(checkTimeInRange([_loc13_[1],_loc14_[1]],_loc2_))
         {
            return PeakFightState.STATE_FINAL_WINNER;
         }
         var _loc15_:Date = PeakFightState.parseDate(_loc3_.@view_time);
         if(checkTimeInRange([_loc14_[1],_loc15_.time],_loc2_))
         {
            return PeakFightState.STATE_GET_PRIZE;
         }
         return PeakFightState.STATE_ACTIVITY_OVER;
      }
      
      public static function getXMLById(param1:int) : XML
      {
         var pkId:int = param1;
         return XmlManager.getXml("peak_fight").children().(@id == pkId)[0];
      }
      
      public static function getPromotionProcessState(param1:int) : String
      {
         var _loc4_:String = null;
         var _loc2_:Number = Number(TimeManager.getInstance().getTime());
         var _loc3_:XML = getXMLById(param1);
         if(checkTimeInRange(getFirstTime(param1,1),_loc2_))
         {
            _loc4_ = PeakFightState.STATE_PART_16;
         }
         else if(checkTimeInRange(getFirstTime(param1,2),_loc2_))
         {
            _loc4_ = PeakFightState.STATE_PART_8;
         }
         else if(checkTimeInRange(getFirstTime(param1,3),_loc2_))
         {
            _loc4_ = PeakFightState.STATE_PART_4;
         }
         else if(checkTimeInRange(getFirstTime(param1,4),_loc2_))
         {
            _loc4_ = PeakFightState.STATE_PART_2;
         }
         else if(checkTimeInRange(getFirstTime(param1,5),_loc2_))
         {
            _loc4_ = PeakFightState.STATE_PART_1;
         }
         return _loc4_;
      }
      
      public static function getAllAreaWinnerState(param1:int) : String
      {
         var _loc2_:String = null;
         var _loc3_:Number = Number(TimeManager.getInstance().getTime());
         var _loc4_:XML = getXMLById(param1);
         if(checkTimeInRange(getFirstTime(param1,6),_loc3_))
         {
            _loc2_ = PeakFightState.STATE_ALL_2;
         }
         else if(checkTimeInRange(getFirstTime(param1,7),_loc3_))
         {
            _loc2_ = PeakFightState.STATE_ALL_1;
         }
         return _loc2_;
      }
      
      private static function getFirstTime(param1:int, param2:int) : Array
      {
         var _loc3_:XML = getXMLById(param1);
         var _loc4_:Array = String(_loc3_.@first_Time).split(",");
         return getDateTime(_loc4_,param2);
      }
      
      public static function getcurTimeStr(param1:int, param2:int) : String
      {
         var _loc3_:XML = getXMLById(param1);
         var _loc4_:Array = String(_loc3_.@first_Time).split(",");
         var _loc5_:Array = _loc4_[param2].split("|");
         var _loc6_:String = _loc5_[0];
         return _loc6_.substr(8,2) + ":" + _loc6_.substr(10,2);
      }
      
      private static function checkTimeInRange(param1:Array, param2:Number) : Boolean
      {
         var _loc3_:Boolean = false;
         if(param1.length != 2)
         {
            return false;
         }
         var _loc4_:Number = Number(param1[0]);
         var _loc5_:Number = Number(param1[1]);
         if(param2 >= _loc4_ && param2 < _loc5_)
         {
            _loc3_ = true;
         }
         else
         {
            _loc3_ = false;
         }
         return _loc3_;
      }
      
      public static function getDateTime(param1:Array, param2:*) : Array
      {
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         if(param2 - 1 < 0)
         {
            _loc3_ = PeakFightState.parseDate(String(param1[param2]).split("|")[0]).time;
            _loc4_ = PeakFightState.parseDate(String(param1[param2]).split("|")[1]).time;
         }
         else
         {
            _loc3_ = PeakFightState.parseDate(String(param1[param2 - 1]).split("|")[1]).time;
            _loc4_ = PeakFightState.parseDate(String(param1[param2]).split("|")[1]).time;
         }
         return [_loc3_,_loc4_];
      }
      
      public static function getDateWholeTime(param1:String) : Array
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:Array = param1.split("|");
         _loc2_ = PeakFightState.parseDate(_loc4_[0]).time;
         _loc3_ = PeakFightState.parseDate(_loc4_[1]).time;
         return [_loc2_,_loc3_];
      }
      
      public static function parseDate(param1:String) : Date
      {
         return new Date(param1.substr(0,4),int(param1.substr(4,2)) - 1,param1.substr(6,2),param1.substr(8,2),param1.substr(10,2),param1.substr(12,2));
      }
      
      public static function getCurrState(param1:int) : int
      {
         var _loc2_:String = null;
         var _loc3_:String = PeakFightState.getCurWholeProgressState(param1);
         if(_loc3_ == PeakFightState.STATE_PROMOTION_WINNER)
         {
            _loc2_ = PeakFightState.getPromotionProcessState(param1);
         }
         else if(_loc3_ == PeakFightState.STATE_FINAL_WINNER)
         {
            _loc2_ = PeakFightState.getAllAreaWinnerState(param1);
         }
         else
         {
            _loc2_ = _loc3_;
         }
         var _loc4_:Array = [PeakFightState.STATE_SELECT_WINNER,PeakFightState.STATE_PART_16,PeakFightState.STATE_PART_8,PeakFightState.STATE_PART_4,PeakFightState.STATE_PART_2,PeakFightState.STATE_PART_1,PeakFightState.STATE_ALL_2,PeakFightState.STATE_ALL_1,PeakFightState.STATE_GET_PRIZE,PeakFightState.STATE_ACTIVITY_OVER];
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_.length)
         {
            if(_loc2_ == _loc4_[_loc5_])
            {
               return _loc5_;
            }
            _loc5_++;
         }
         return -1;
      }
   }
}

