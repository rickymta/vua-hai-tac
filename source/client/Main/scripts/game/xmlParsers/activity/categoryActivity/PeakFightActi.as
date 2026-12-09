package game.xmlParsers.activity.categoryActivity
{
   import game.data.MainData;
   import game.data.serviceChallenge.PeakFightState;
   import game.xmlParsers.activity.Activity;
   import game.xmlParsers.activity.ActivityManager;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class PeakFightActi extends Activity
   {
      
      private static var _strideDescVarArr:Array = [];
      
      public function PeakFightActi(param1:XML)
      {
         super(param1);
      }
      
      public static function getInfo() : Array
      {
         var info:Array = null;
         var stateInfo:String = null;
         var timeInfo:String = null;
         var actiRuleInfo:String = null;
         var ruleTittleInfo:String = null;
         var allRuleInfo:String = null;
         var showRuleId:int = 0;
         var signTime:Array = null;
         var firstTime:Array = null;
         var i:int = 0;
         var id:int = 0;
         var setTimeInfo:Function = function(param1:int = 0, param2:int = 0):void
         {
            var _loc3_:Array = null;
            if(param1 == 0 && param2 == 0)
            {
               _loc3_ = signTime;
            }
            else if(param2 == 1)
            {
               _loc3_ = String(firstTime[param1]).split("|");
            }
            timeInfo = ActivityManager.parseDateToTimeDesc(_loc3_[0]) + "——" + ActivityManager.parseDateToTimeDesc(_loc3_[1]);
         };
         var curState:String = PeakFightState.getCurWholeProgressState(getId());
         ruleTittleInfo = getStrideDescArr();
         actiRuleInfo = allRuleInfo;
         var xml:XML = PeakFightState.getXML();
         signTime = xml.@signTime.split("|");
         firstTime = xml.@first_Time.split(",");
         var prizeTime:String = xml.@view_time;
         switch(curState)
         {
            case PeakFightState.STATE_SIGN:
            case PeakFightState.STATE_APPLY$SELECT_GAP:
               setTimeInfo(0);
               stateInfo = Globalization.getString("ServiceChallenge.64");
               showRuleId = 0;
               break;
            case PeakFightState.STATE_SELECT_WINNER:
            case PeakFightState.STATE_SELECT$PROMOTION_GAP:
               setTimeInfo(0,1);
               stateInfo = Globalization.getString("ServiceChallenge.65");
               showRuleId = 1;
               break;
            case PeakFightState.STATE_PROMOTION_WINNER:
               curState = PeakFightState.getPromotionProcessState(getId());
               stateInfo = Globalization.getString("ServiceChallenge.66");
               switch(curState)
               {
                  case PeakFightState.STATE_PART_16:
                  case PeakFightState.STATE_PART_16$8:
                     showRuleId = 2;
                     setTimeInfo(1,1);
                     break;
                  case PeakFightState.STATE_PART_8:
                  case PeakFightState.STATE_PART_8$4:
                     showRuleId = 3;
                     setTimeInfo(2,1);
                     break;
                  case PeakFightState.STATE_PART_4:
                  case PeakFightState.STATE_PART_4$2:
                     showRuleId = 4;
                     setTimeInfo(3,1);
                     break;
                  case PeakFightState.STATE_PART_2:
                  case PeakFightState.STATE_PART_2$1:
                     showRuleId = 5;
                     setTimeInfo(4,1);
                     break;
                  case PeakFightState.STATE_PART_1:
                     setTimeInfo(5,1);
                     showRuleId = 6;
               }
               break;
            case PeakFightState.STATE_PROMOTION$FINAL_WINNER_GAP:
               setTimeInfo(5,1);
               showRuleId = 6;
               stateInfo = Globalization.getString("ServiceChallenge.66");
               break;
            case PeakFightState.STATE_FINAL_WINNER:
               curState = PeakFightState.getAllAreaWinnerState(getId());
               stateInfo = Globalization.getString("PeakFightActivity.8");
               switch(curState)
               {
                  case PeakFightState.STATE_ALL_2:
                  case PeakFightState.STATE_ALL_2$1:
                     setTimeInfo(6,1);
                     showRuleId = 7;
                     break;
                  case PeakFightState.STATE_ALL_1:
                     setTimeInfo(7,1);
                     showRuleId = 8;
               }
               break;
            case PeakFightState.STATE_ACTIVITY_OVER:
            case PeakFightState.STATE_SIGN_BEFORE:
               stateInfo = Globalization.getString("ServiceChallenge.62");
               timeInfo = Globalization.getString("ServiceChallenge.63");
               showRuleId = 9;
         }
         allRuleInfo = ruleTittleInfo;
         if(showRuleId == 9)
         {
            actiRuleInfo = ruleTittleInfo;
         }
         else
         {
            i = 0;
            while(i < _strideDescVarArr.length)
            {
               if(i > showRuleId)
               {
                  id = showRuleId == 0 ? i : int(i - showRuleId);
                  allRuleInfo += id + "" + _strideDescVarArr[i];
               }
               i++;
            }
         }
         actiRuleInfo = allRuleInfo;
         return [stateInfo,timeInfo,actiRuleInfo];
      }
      
      private static function getStrideDescArr(param1:XML = null, param2:String = "") : String
      {
         var _loc3_:Activity = ActivityManager.getActivityByID(21);
         var _loc4_:String = _loc3_.description;
         var _loc5_:Array = decodeURIComponent(_loc4_).split("●");
         var _loc6_:Array = _loc5_[0].split("/n");
         var _loc7_:int = int(_loc6_.length);
         var _loc8_:String = "";
         var _loc9_:int = 0;
         while(_loc9_ < _loc7_)
         {
            _loc8_ += _loc6_[_loc9_] + "\n";
            _loc9_++;
         }
         _strideDescVarArr = _loc5_[1].split("/n");
         param1 = PeakFightState.getXML();
         var _loc10_:String = param1.@first_Time;
         var _loc11_:Array = _loc10_.split(",");
         var _loc12_:int = int(param1.@needLv_sign);
         _strideDescVarArr[0] = StringUtil.substitute("、" + _strideDescVarArr[0] + "\n",_loc12_);
         _strideDescVarArr[1] = StringUtil.substitute("、" + _strideDescVarArr[1],ActivityManager.parseDateToTimeDesc(_loc11_[0].split("|")[0])) + "\n";
         _strideDescVarArr[2] = StringUtil.substitute("、" + _strideDescVarArr[2],ActivityManager.parseDateToTimeDesc(_loc11_[1].split("|")[0])) + "\n";
         _strideDescVarArr[3] = StringUtil.substitute("、" + _strideDescVarArr[3],ActivityManager.parseDateToTimeDesc(_loc11_[2].split("|")[0])) + "\n";
         _strideDescVarArr[4] = StringUtil.substitute("、" + _strideDescVarArr[4],ActivityManager.parseDateToTimeDesc(_loc11_[3].split("|")[0])) + "\n";
         _strideDescVarArr[5] = StringUtil.substitute("、" + _strideDescVarArr[5],ActivityManager.parseDateToTimeDesc(_loc11_[4].split("|")[0])) + "\n";
         _strideDescVarArr[6] = StringUtil.substitute("、" + _strideDescVarArr[6],ActivityManager.parseDateToTimeDesc(_loc11_[5].split("|")[0])) + "\n";
         _strideDescVarArr[7] = StringUtil.substitute("、" + _strideDescVarArr[7],ActivityManager.parseDateToTimeDesc(_loc11_[6].split("|")[0])) + "\n";
         _strideDescVarArr[8] = StringUtil.substitute("、" + _strideDescVarArr[8],ActivityManager.parseDateToTimeDesc(_loc11_[7].split("|")[0])) + "\n";
         var _loc13_:Array = _strideDescVarArr;
         return _loc8_;
      }
      
      private static function getId() : int
      {
         return MainData.getInstance().peakFightData.id;
      }
      
      public static function checkActiLv() : Boolean
      {
         var _loc1_:XML = PeakFightState.getXMLById(getId());
         var _loc2_:int = MainData.getInstance().groupData.roleModle.level;
         var _loc3_:int = int(_loc1_.@needLv_sign);
         if(_loc2_ < _loc3_)
         {
            return false;
         }
         return true;
      }
      
      override public function isShow() : Boolean
      {
         return true;
      }
      
      override public function isActive() : Boolean
      {
         var _loc1_:Boolean = false;
         if(!this.isShow())
         {
            return false;
         }
         var _loc2_:int = MainData.getInstance().peakFightData.id;
         var _loc3_:XML = PeakFightState.getXMLById(_loc2_);
         if(!PeakFightActi.checkActiLv())
         {
            return false;
         }
         var _loc4_:Boolean = MainData.getInstance().peakFightData.hasSignnedUp;
         if(_loc4_)
         {
            return false;
         }
         var _loc5_:String = PeakFightState.getCurWholeProgressState(getId());
         if(_loc5_ == PeakFightState.STATE_SIGN)
         {
            _loc1_ = true;
         }
         else
         {
            _loc1_ = false;
         }
         return _loc1_;
      }
      
      override public function surplusOpenTime() : Number
      {
         var _loc3_:Array = null;
         var _loc4_:Number = NaN;
         if(!this.isShow())
         {
            return Number.MAX_VALUE;
         }
         if(this.isActive())
         {
            return Number.MAX_VALUE;
         }
         var _loc1_:Number = TimeManager.getInstance().getTime();
         var _loc2_:XML = PeakFightState.getXMLById(getId());
         if(PeakFightState.getCurWholeProgressState(getId()) == PeakFightState.STATE_SIGN)
         {
            _loc3_ = PeakFightState.getDateTime(_loc2_.@signTime);
            _loc4_ = this.offSet + _loc3_[0] - _loc1_;
            if(_loc4_ > 0)
            {
               return _loc4_;
            }
            return Number.MAX_VALUE;
         }
         return Number.MAX_VALUE;
      }
      
      override public function surplusTime() : Number
      {
         var _loc3_:Array = null;
         var _loc4_:Number = NaN;
         if(!this.isActive())
         {
            return 0;
         }
         var _loc1_:Number = TimeManager.getInstance().getTime();
         var _loc2_:XML = PeakFightState.getXMLById(getId());
         if(PeakFightState.getCurWholeProgressState(getId()) == PeakFightState.STATE_SIGN)
         {
            _loc3_ = PeakFightState.getDateTime(_loc2_.@signTime);
            _loc4_ = this.offSet + _loc3_[1] - _loc1_;
            if(_loc4_ > 0)
            {
               return _loc4_;
            }
            return 0;
         }
         return 0;
      }
   }
}

