package game.xmlParsers.activity.categoryActivity
{
   import game.Environment;
   import game.data.MainData;
   import game.data.serviceChallenge.ServiceChallengeState;
   import game.manager.XmlManager;
   import game.xmlParsers.activity.Activity;
   import game.xmlParsers.activity.ActivityManager;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.StringToDate;
   import util.time.TimeManager;
   
   public class ServerChallengeActi extends Activity
   {
      
      private static var _strideDescVarArr:Array;
      
      public function ServerChallengeActi(param1:XML)
      {
         super(param1);
      }
      
      private static function getStrideDescArr(param1:XML) : String
      {
         var _loc2_:Activity = ActivityManager.getActivityByID(9);
         var _loc3_:String = _loc2_.description;
         var _loc4_:Array = decodeURIComponent(_loc3_).split("●");
         var _loc5_:Array = _loc4_[0].split("/n");
         var _loc6_:int = int(_loc5_.length);
         var _loc7_:String = "";
         var _loc8_:int = 0;
         while(_loc8_ < _loc6_)
         {
            _loc7_ += _loc5_[_loc8_] + "\n";
            _loc8_++;
         }
         if(!param1)
         {
            return _loc7_;
         }
         _strideDescVarArr = _loc4_[1].split("/n");
         var _loc9_:int = int(param1.@needLv);
         var _loc10_:Array = String(param1.@first_Time).split(",");
         var _loc11_:Array = String(param1.@last_time).split(",");
         _strideDescVarArr[0] = StringUtil.substitute("、" + _strideDescVarArr[0] + "\n",_loc9_);
         _strideDescVarArr[1] = StringUtil.substitute("、" + _strideDescVarArr[1],ActivityManager.parseDateToTimeDesc(_loc10_[0].split("|")[0])) + "\n";
         _strideDescVarArr[2] = "、" + _strideDescVarArr[2] + "\n";
         _strideDescVarArr[3] = StringUtil.substitute("、" + _strideDescVarArr[3],ActivityManager.parseDateToTimeDesc(_loc10_[1].split("|")[0])) + "\n";
         _strideDescVarArr[4] = StringUtil.substitute("、" + _strideDescVarArr[4],ActivityManager.parseDateToTimeDesc(_loc10_[2].split("|")[0])) + "\n";
         _strideDescVarArr[5] = StringUtil.substitute("、" + _strideDescVarArr[5],ActivityManager.parseDateToTimeDesc(_loc10_[3].split("|")[0])) + "\n";
         _strideDescVarArr[6] = StringUtil.substitute("、" + _strideDescVarArr[6],ActivityManager.parseDateToTimeDesc(_loc10_[4].split("|")[0])) + "\n";
         _strideDescVarArr[7] = StringUtil.substitute("、" + _strideDescVarArr[7],ActivityManager.parseDateToTimeDesc(_loc10_[5].split("|")[0])) + "\n";
         _strideDescVarArr[8] = StringUtil.substitute("、" + _strideDescVarArr[8],ActivityManager.parseDateToTimeDesc(_loc11_[0].split("|")[0])) + "\n";
         _strideDescVarArr[9] = "、" + _strideDescVarArr[9] + "\n";
         _strideDescVarArr[10] = StringUtil.substitute("、" + _strideDescVarArr[10],ActivityManager.parseDateToTimeDesc(_loc11_[1].split("|")[0])) + "\n";
         _strideDescVarArr[11] = StringUtil.substitute("、" + _strideDescVarArr[11],ActivityManager.parseDateToTimeDesc(_loc11_[2].split("|")[0])) + "\n";
         _strideDescVarArr[12] = StringUtil.substitute("、" + _strideDescVarArr[12],ActivityManager.parseDateToTimeDesc(_loc11_[3].split("|")[0])) + "\n";
         _strideDescVarArr[13] = StringUtil.substitute("、" + _strideDescVarArr[13],ActivityManager.parseDateToTimeDesc(_loc11_[4].split("|")[0])) + "\n";
         _strideDescVarArr[14] = StringUtil.substitute("、" + _strideDescVarArr[14],ActivityManager.parseDateToTimeDesc(_loc11_[5].split("|")[0])) + "\n";
         return _loc7_;
      }
      
      public static function getCurBattleTimeInfo(param1:int) : Array
      {
         var xml:XML = null;
         var timeInfo:String = null;
         var descInfo:String = null;
         var curState:String = null;
         var startTimeStr:String = null;
         var signOverTimeStr:String = null;
         var firstTime:Array = null;
         var innerOverTimeStr:String = null;
         var lastTime:Array = null;
         var strideSelectStartTimeStr:String = null;
         var strideSelectOverTimeStr:String = null;
         var strideOverTimeStr:String = null;
         var descLen:int = 0;
         var i:int = 0;
         var start:int = 0;
         var innerSelectStartTimeStr:String = null;
         var innerSelectOverTimeStr:String = null;
         var innerProgress:String = null;
         var curProgressTimeArr:Array = null;
         var fullProgress:String = null;
         var fullProgressTimeArr:Array = null;
         var id:int = param1;
         xml = XmlManager.getXml("conquest").children().(@id == id)[0];
         timeInfo = "";
         descInfo = getStrideDescArr(xml);
         curState = ServiceChallengeState.getCurWholeProgressState(id);
         if(curState == ServiceChallengeState.STATE_OVER)
         {
            return [Globalization.getString("ServiceChallenge.62"),Globalization.getString("ServiceChallenge.63"),descInfo];
         }
         startTimeStr = xml.@signTime.split("|")[0];
         signOverTimeStr = xml.@signTime.split("|")[1];
         firstTime = String(xml.@first_Time).split(",");
         innerOverTimeStr = firstTime[5].split("|")[1];
         lastTime = String(xml.@last_time).split(",");
         strideSelectStartTimeStr = lastTime[0].split("|")[0];
         strideSelectOverTimeStr = lastTime[0].split("|")[1];
         strideOverTimeStr = lastTime[5].split("|")[1];
         descLen = int(_strideDescVarArr.length);
         i = 0;
         start = 0;
         if(curState == ServiceChallengeState.STATE_UNSTART || curState == ServiceChallengeState.STATE_SIGN)
         {
            timeInfo = ActivityManager.parseDateToTimeDesc(startTimeStr) + "——" + ActivityManager.parseDateToTimeDesc(signOverTimeStr);
            start = -1;
            while(i < descLen)
            {
               descInfo += i - start + _strideDescVarArr[i];
               i++;
            }
            return [Globalization.getString("ServiceChallenge.64"),timeInfo,descInfo];
         }
         if(curState == ServiceChallengeState.STATE_SIGN_BETWEEN_SELECT || curState == ServiceChallengeState.STATE_SELECT_INNER)
         {
            innerSelectStartTimeStr = firstTime[0].split("|")[0];
            innerSelectOverTimeStr = firstTime[0].split("|")[1];
            timeInfo = ActivityManager.parseDateToTimeDesc(innerSelectStartTimeStr) + "——" + ActivityManager.parseDateToTimeDesc(innerSelectOverTimeStr);
            i = 1;
            start = 0;
            while(i < descLen)
            {
               descInfo += i - start + _strideDescVarArr[i];
               i++;
            }
            return [Globalization.getString("ServiceChallenge.65"),timeInfo,descInfo];
         }
         if(curState == ServiceChallengeState.STATE_PROMOTION_INNER)
         {
            innerProgress = ServiceChallengeState.getQualifierProcessState(id);
            switch(innerProgress)
            {
               case "16":
                  curProgressTimeArr = firstTime[1].split("|");
                  i = 3;
                  start = 2;
                  break;
               case "8":
                  curProgressTimeArr = firstTime[2].split("|");
                  i = 4;
                  start = 3;
                  break;
               case "4":
                  curProgressTimeArr = firstTime[3].split("|");
                  i = 5;
                  start = 4;
                  break;
               case "2":
                  curProgressTimeArr = firstTime[4].split("|");
                  i = 6;
                  start = 5;
                  break;
               case "1":
                  curProgressTimeArr = firstTime[5].split("|");
                  i = 7;
                  start = 6;
            }
            timeInfo = ActivityManager.parseDateToTimeDesc(curProgressTimeArr[0]) + "——" + ActivityManager.parseDateToTimeDesc(curProgressTimeArr[1]);
            while(i < descLen)
            {
               descInfo += i - start + _strideDescVarArr[i];
               i++;
            }
            return [Globalization.getString("ServiceChallenge.66"),timeInfo,descInfo];
         }
         if(curState == ServiceChallengeState.STATE_INNEROVER_BETWEEN_STRIDE || curState == ServiceChallengeState.STATE_STRIDE_SELECT)
         {
            timeInfo = ActivityManager.parseDateToTimeDesc(strideSelectStartTimeStr) + "——" + ActivityManager.parseDateToTimeDesc(strideSelectOverTimeStr);
            i = 8;
            start = 7;
            while(i < descLen)
            {
               descInfo += i - start + _strideDescVarArr[i];
               i++;
            }
            return [Globalization.getString("ServiceChallenge.67"),timeInfo,descInfo];
         }
         if(curState == ServiceChallengeState.STATE_PROMOTION_STRIDE)
         {
            fullProgress = ServiceChallengeState.getQualifierProcessState(id);
            switch(fullProgress)
            {
               case "16":
                  fullProgressTimeArr = lastTime[1].split("|");
                  i = 10;
                  start = 9;
                  break;
               case "8":
                  fullProgressTimeArr = lastTime[2].split("|");
                  i = 11;
                  start = 10;
                  break;
               case "4":
                  fullProgressTimeArr = lastTime[3].split("|");
                  i = 12;
                  start = 11;
                  break;
               case "2":
                  fullProgressTimeArr = lastTime[4].split("|");
                  i = 13;
                  start = 12;
                  break;
               case "1":
                  fullProgressTimeArr = lastTime[5].split("|");
                  i = 14;
                  start = 13;
            }
            timeInfo = ActivityManager.parseDateToTimeDesc(fullProgressTimeArr[0]) + "——" + ActivityManager.parseDateToTimeDesc(fullProgressTimeArr[1]);
            while(i < descLen)
            {
               descInfo += i - start + _strideDescVarArr[i];
               i++;
            }
            return [Globalization.getString("ServiceChallenge.81"),timeInfo,descInfo];
         }
         return [Globalization.getString("ServiceChallenge.62"),Globalization.getString("ServiceChallenge.63"),descInfo];
      }
      
      override public function isShow() : Boolean
      {
         var xml:XML = null;
         var showTime:Number = NaN;
         var openDt:Date = null;
         var openSeverTime:Number = NaN;
         var serverStr:String = null;
         var serverIds:Array = null;
         var periodId:int = MainData.getInstance().serviceChallengeData.id;
         xml = XmlManager.getXml("conquest").children().(@id == periodId)[0];
         if(!xml)
         {
            return false;
         }
         if(!Environment.loadingParams.hasOwnProperty("openDateTime"))
         {
            return false;
         }
         showTime = ServiceChallengeState.parseStringToTime(xml.@showTime).time;
         openDt = StringToDate.transferOpenTimeToDate();
         openSeverTime = openDt.time;
         if(openSeverTime > showTime)
         {
            return false;
         }
         serverStr = xml.attribute("serverId");
         serverIds = serverStr == "" ? [] : xml.@serverId.split(",");
         return isInserverList(serverIds);
      }
      
      override public function isActive() : Boolean
      {
         var isSign:Boolean;
         var periodId:int;
         var xml:XML = null;
         var userLv:int = 0;
         var needLv:int = 0;
         var signTimeArr:Array = null;
         var signStartTime:Number = NaN;
         var signOverTime:Number = NaN;
         var curTime:Number = NaN;
         var serverIds:Array = null;
         if(!this.isShow())
         {
            return false;
         }
         isSign = MainData.getInstance().serviceChallengeData.isSigned;
         if(isSign)
         {
            return false;
         }
         periodId = MainData.getInstance().serviceChallengeData.id;
         xml = XmlManager.getXml("conquest").children().(@id == periodId)[0];
         userLv = MainData.getInstance().groupData.roleModle.level;
         needLv = int(xml.@needLv);
         if(userLv < needLv)
         {
            return false;
         }
         signTimeArr = xml.@signTime.split("|");
         signStartTime = ServiceChallengeState.parseStringToTime(signTimeArr[0]).time;
         signOverTime = ServiceChallengeState.parseStringToTime(signTimeArr[1]).time;
         curTime = TimeManager.getInstance().getTime();
         if(curTime > signStartTime && curTime < signOverTime)
         {
            serverIds = xml.@serverId == "" ? [] : xml.@serverId.split(",");
            return isInserverList(serverIds);
         }
         return false;
      }
      
      override public function surplusTime() : Number
      {
         var periodId:int;
         var curXml:XML = null;
         var curTime:Number = NaN;
         var signTimeArr:Array = null;
         var signStartTime:Number = NaN;
         var signOverTime:Number = NaN;
         if(!this.isActive())
         {
            return 0;
         }
         periodId = MainData.getInstance().serviceChallengeData.id;
         curXml = XmlManager.getXml("conquest").children().(@id == periodId)[0];
         if(curXml == null)
         {
            return 0;
         }
         curTime = TimeManager.getInstance().getTime();
         signTimeArr = curXml.@signTime.split("|");
         signStartTime = ServiceChallengeState.parseStringToTime(signTimeArr[0]).time;
         signOverTime = ServiceChallengeState.parseStringToTime(signTimeArr[1]).time;
         if(signStartTime + this.offSet < curTime && curTime < signOverTime + this.offSet)
         {
            return (signOverTime + this.offSet - curTime) / 1000;
         }
         return 0;
      }
      
      override public function surplusOpenTime() : Number
      {
         var periodId:int;
         var curTime:Number = NaN;
         var curXml:XML = null;
         var overTimeStr:String = null;
         var overTimeArr:Array = null;
         var overTime:Number = NaN;
         var nextXml:XML = null;
         var nextSignTimeArr:Array = null;
         var nextSignStartTime:Number = NaN;
         var surplus:Number = NaN;
         if(!this.isShow())
         {
            return Number.MAX_VALUE;
         }
         if(this.isActive())
         {
            return Number.MAX_VALUE;
         }
         curTime = TimeManager.getInstance().getTime();
         periodId = MainData.getInstance().serviceChallengeData.id;
         curXml = XmlManager.getXml("conquest").children().(@id == periodId)[0];
         overTimeStr = curXml.@last_time.split(",")[5];
         overTimeArr = overTimeStr.split("|");
         overTime = ServiceChallengeState.parseStringToTime(overTimeArr[1]).time;
         if(curTime < overTime)
         {
            return Number.MAX_VALUE;
         }
         nextXml = XmlManager.getXml("conquest").children().(@id == periodId + 1)[0];
         if(nextXml == null)
         {
            return Number.MAX_VALUE;
         }
         nextSignTimeArr = nextXml.@signTime.split("|");
         nextSignStartTime = ServiceChallengeState.parseStringToTime(nextSignTimeArr[0]).time;
         surplus = nextSignStartTime + this.offSet - curTime;
         if(surplus > 0)
         {
            return surplus + 1000;
         }
         return Number.MAX_VALUE;
      }
   }
}

