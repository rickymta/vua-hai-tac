package game.data.serviceChallenge
{
   import game.data.MainData;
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
      
      public static const STATE_APPLY$SELECT_GAP:String = "apply_select_gap";
      
      public static const STATE_SELECT$PROMOTION_GAP:String = "select_promotion_gap";
      
      public static const STATE_PROMOTION$FINAL_WINNER_GAP:String = "promotion_finalWinner_gap";
      
      public static const STATE_SIGN_BEFORE:String = "sign_before";
      
      public static var STATE_PART_16$8:String = "STATE_PART_16$8";
      
      public static var STATE_PART_8$4:String = "STATE_PART_8$4";
      
      public static var STATE_PART_4$2:String = "STATE_PART_4$2";
      
      public static var STATE_PART_2$1:String = "STATE_PART_2$1";
      
      public static var STATE_ALL_2$1:String = "STATE_ALL_2$1";
      
      public function PeakFightState()
      {
         super();
      }
      
      public static function getCurWholeProgressState(param1:int) : String
      {
         var _loc2_:Number = TimeManager.getInstance().getTime();
         var _loc3_:XML = getXMLById(param1);
         if(!_loc3_)
         {
            return PeakFightState.STATE_ACTIVITY_OVER;
         }
         var _loc4_:Array = String(_loc3_.@signTime).split("|");
         var _loc5_:Date = PeakFightState.parseDate(_loc4_[0]);
         var _loc6_:Date = PeakFightState.parseDate(_loc4_[1]);
         var _loc7_:Number = _loc6_.time;
         if(_loc2_ < _loc5_.time)
         {
            return PeakFightState.STATE_SIGN_BEFORE;
         }
         if(checkTimeInRange([_loc5_.time,_loc7_],_loc2_))
         {
            return PeakFightState.STATE_SIGN;
         }
         var _loc8_:Array = String(_loc3_.@first_Time).split(",");
         var _loc9_:Array = getDateTime(_loc8_[0]);
         if(checkTimeInRange([_loc7_,_loc9_[0]],_loc2_))
         {
            return PeakFightState.STATE_APPLY$SELECT_GAP;
         }
         if(checkTimeInRange([_loc9_[0],_loc9_[1]],_loc2_))
         {
            return PeakFightState.STATE_SELECT_WINNER;
         }
         var _loc10_:Array = getDateTime(_loc8_[1]);
         var _loc11_:Array = getDateTime(_loc8_[5]);
         if(checkTimeInRange([_loc9_[1],_loc10_[0]],_loc2_))
         {
            return PeakFightState.STATE_SELECT$PROMOTION_GAP;
         }
         if(checkTimeInRange([_loc10_[0],_loc11_[1]],_loc2_))
         {
            return PeakFightState.STATE_PROMOTION_WINNER;
         }
         var _loc12_:Array = getDateTime(_loc8_[6]);
         var _loc13_:Array = getDateTime(_loc8_[7]);
         if(checkTimeInRange([_loc11_[1],_loc12_[0]],_loc2_))
         {
            return PeakFightState.STATE_PROMOTION$FINAL_WINNER_GAP;
         }
         if(checkTimeInRange([_loc12_[0],_loc13_[1]],_loc2_))
         {
            return PeakFightState.STATE_FINAL_WINNER;
         }
         if(_loc13_[1] < _loc2_)
         {
            return PeakFightState.STATE_ACTIVITY_OVER;
         }
         var _loc14_:Date = PeakFightState.parseDate(_loc3_.@view_time);
         if(checkTimeInRange([_loc13_[1],_loc14_.time],_loc2_))
         {
            return PeakFightState.STATE_GET_PRIZE;
         }
         return "";
      }
      
      public static function getXMLById(param1:int) : XML
      {
         var pkId:int = param1;
         return XmlManager.getXml("peak_fight").children().(@id == pkId)[0];
      }
      
      public static function getXML() : XML
      {
         var _loc1_:int = MainData.getInstance().peakFightData.id;
         return PeakFightState.getXMLById(_loc1_);
      }
      
      public static function getPromotionProcessState(param1:int) : String
      {
         var _loc4_:String = null;
         var _loc2_:Number = TimeManager.getInstance().getTime();
         var _loc3_:XML = getXMLById(param1);
         if(checkTimeInRange(getFirstTime(1),_loc2_))
         {
            _loc4_ = PeakFightState.STATE_PART_16;
         }
         else if(checkTimeInRange([getFirstTime(1)[1],getFirstTime(2)[0]],_loc2_))
         {
            _loc4_ = PeakFightState.STATE_PART_16$8;
         }
         else if(checkTimeInRange(getFirstTime(2),_loc2_))
         {
            _loc4_ = PeakFightState.STATE_PART_8;
         }
         else if(checkTimeInRange([getFirstTime(2)[1],getFirstTime(3)[0]],_loc2_))
         {
            _loc4_ = PeakFightState.STATE_PART_8$4;
         }
         else if(checkTimeInRange(getFirstTime(3),_loc2_))
         {
            _loc4_ = PeakFightState.STATE_PART_4;
         }
         else if(checkTimeInRange([getFirstTime(3)[1],getFirstTime(4)[0]],_loc2_))
         {
            _loc4_ = PeakFightState.STATE_PART_4$2;
         }
         else if(checkTimeInRange(getFirstTime(4),_loc2_))
         {
            _loc4_ = PeakFightState.STATE_PART_2;
         }
         else if(checkTimeInRange([getFirstTime(4)[1],getFirstTime(5)[0]],_loc2_))
         {
            _loc4_ = PeakFightState.STATE_PART_2$1;
         }
         else if(checkTimeInRange(getFirstTime(5),_loc2_))
         {
            _loc4_ = PeakFightState.STATE_PART_1;
         }
         return _loc4_;
      }
      
      public static function getAllAreaWinnerState(param1:int) : String
      {
         var _loc2_:String = null;
         var _loc3_:Number = TimeManager.getInstance().getTime();
         var _loc4_:XML = getXMLById(param1);
         if(checkTimeInRange(getFirstTime(6),_loc3_))
         {
            _loc2_ = PeakFightState.STATE_ALL_2;
         }
         else if(checkTimeInRange([getFirstTime(6)[1],getFirstTime(7)[0]],_loc3_))
         {
            _loc2_ = PeakFightState.STATE_ALL_2$1;
         }
         else if(checkTimeInRange(getFirstTime(7),_loc3_))
         {
            _loc2_ = PeakFightState.STATE_ALL_1;
         }
         return _loc2_;
      }
      
      public static function getFirstTime(param1:int) : Array
      {
         var _loc2_:int = MainData.getInstance().peakFightData.id;
         var _loc3_:XML = getXMLById(_loc2_);
         var _loc4_:Array = String(_loc3_.@first_Time).split(",");
         return getDateTime(_loc4_[param1]);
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
      
      public static function getDateTime(param1:String) : Array
      {
         var _loc2_:Array = param1.split("|");
         var _loc3_:Number = PeakFightState.parseDate(_loc2_[0]).time;
         var _loc4_:Number = PeakFightState.parseDate(_loc2_[1]).time;
         return [_loc3_,_loc4_];
      }
      
      public static function parseDate(param1:String) : Date
      {
         return new Date(param1.substr(0,4),int(param1.substr(4,2)) - 1,param1.substr(6,2),param1.substr(8,2),param1.substr(10,2),param1.substr(12,2));
      }
   }
}

