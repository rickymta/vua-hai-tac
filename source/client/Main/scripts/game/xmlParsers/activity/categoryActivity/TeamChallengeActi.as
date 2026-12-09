package game.xmlParsers.activity.categoryActivity
{
   import game.Environment;
   import game.data.MainData;
   import game.data.serviceChallenge.ServiceChallengeState;
   import game.data.serviceChallenge.TeamChallengeState;
   import game.manager.XmlManager;
   import game.xmlParsers.activity.Activity;
   import game.xmlParsers.activity.ActivityManager;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.StringToDate;
   import util.time.TimeManager;
   
   public class TeamChallengeActi extends Activity
   {
      
      private static var _strideDescArr:Array;
      
      public function TeamChallengeActi(param1:XML)
      {
         super(param1);
      }
      
      private static function getTeamStrideDescArr(param1:XML) : String
      {
         var _loc2_:Activity = ActivityManager.getActivityByID(14);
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
         _strideDescArr = _loc4_[1].split("/n");
         var _loc9_:int = int(param1.@level);
         _strideDescArr[0] = StringUtil.substitute("、" + _strideDescArr[0] + "\n",_loc9_);
         var _loc10_:Array = String(param1.@scoreTime).split(",");
         _strideDescArr[1] = StringUtil.substitute("、" + _strideDescArr[1],ActivityManager.parseDateToTimeDesc(_loc10_[0].split("|")[0])) + "\n";
         _strideDescArr[2] = "、" + _strideDescArr[2] + "\n";
         var _loc11_:Array = String(param1.@promoted_time).split(",");
         _strideDescArr[3] = StringUtil.substitute("、" + _strideDescArr[3],ActivityManager.parseDateToTimeDesc(_loc11_[0].split("|")[0])) + "\n";
         _strideDescArr[4] = StringUtil.substitute("、" + _strideDescArr[4],ActivityManager.parseDateToTimeDesc(_loc11_[1].split("|")[0])) + "\n";
         _strideDescArr[5] = StringUtil.substitute("、" + _strideDescArr[5],ActivityManager.parseDateToTimeDesc(_loc11_[2].split("|")[0])) + "\n";
         _strideDescArr[6] = StringUtil.substitute("、" + _strideDescArr[6],ActivityManager.parseDateToTimeDesc(_loc11_[3].split("|")[0])) + "\n";
         return _loc7_;
      }
      
      public static function getCurTeamBattleTimeInfo(param1:int) : Array
      {
         var xml:XML = null;
         var timeInfo:String = null;
         var descInfo:String = null;
         var curState:String = null;
         var startTimeStr:String = null;
         var signOverTimeStr:String = null;
         var descLen:int = 0;
         var i:int = 0;
         var start:int = 0;
         var promoteTime:Array = null;
         var selectTimeStr:String = null;
         var selectOverTimeStr:String = null;
         var promoteProgress:String = null;
         var curProgressTimeArr:Array = null;
         var id:int = param1;
         xml = XmlManager.getXml("teamConquest").children().(@id == id)[0];
         timeInfo = "";
         descInfo = getTeamStrideDescArr(xml);
         curState = TeamChallengeState.getCurWholeProgressState(id);
         if(curState == TeamChallengeState.STATE_OVER)
         {
            return [Globalization.getString("ServiceChallenge.62"),Globalization.getString("ServiceChallenge.63"),descInfo];
         }
         startTimeStr = xml.@signTime.split("|")[0];
         signOverTimeStr = xml.@signTime.split("|")[1];
         descLen = int(_strideDescArr.length);
         i = 0;
         start = 0;
         if(curState == TeamChallengeState.STATE_UNSTART || curState == TeamChallengeState.STATE_SIGN)
         {
            timeInfo = ActivityManager.parseDateToTimeDesc(startTimeStr) + "——" + ActivityManager.parseDateToTimeDesc(signOverTimeStr);
            start = -1;
            while(i < descLen)
            {
               descInfo += i - start + _strideDescArr[i];
               i++;
            }
            return [Globalization.getString("ServiceChallenge.64"),timeInfo,descInfo];
         }
         if(curState == TeamChallengeState.STATE_SIGN_BETWEEN_SELECT || curState == TeamChallengeState.STATE_SELECT)
         {
            selectTimeStr = String(xml.@scoreTime).split("|")[0];
            selectOverTimeStr = String(xml.@scoreTime).split("|")[1];
            timeInfo = ActivityManager.parseDateToTimeDesc(selectTimeStr) + "——" + ActivityManager.parseDateToTimeDesc(selectOverTimeStr);
            i = 1;
            start = 0;
            while(i < descLen)
            {
               descInfo += i - start + _strideDescArr[i];
               i++;
            }
            return [Globalization.getString("ActiTeamChallenge.16"),timeInfo,descInfo];
         }
         promoteTime = String(xml.@promoted_time).split(",");
         if(curState == TeamChallengeState.STATE_PROMOTION)
         {
            promoteProgress = TeamChallengeState.getPromoteProcessState(id);
            switch(promoteProgress)
            {
               case "8":
                  curProgressTimeArr = promoteTime[0].split("|");
                  i = 3;
                  start = 2;
                  break;
               case "4":
                  curProgressTimeArr = promoteTime[1].split("|");
                  i = 4;
                  start = 3;
                  break;
               case "2":
                  curProgressTimeArr = promoteTime[2].split("|");
                  i = 5;
                  start = 4;
                  break;
               case "1":
                  curProgressTimeArr = promoteTime[3].split("|");
                  i = 6;
                  start = 5;
            }
            timeInfo = ActivityManager.parseDateToTimeDesc(curProgressTimeArr[0]) + "——" + ActivityManager.parseDateToTimeDesc(curProgressTimeArr[1]);
            while(i < descLen)
            {
               descInfo += i - start + _strideDescArr[i];
               i++;
            }
            return [Globalization.getString("ServiceChallenge.66"),timeInfo,descInfo];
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
         var periodId:int = MainData.getInstance().teamChallengeData.id;
         xml = XmlManager.getXml("teamConquest").children().(@id == periodId)[0];
         if(!xml)
         {
            return false;
         }
         if(!Environment.loadingParams.hasOwnProperty("openDateTime"))
         {
            return false;
         }
         showTime = ServiceChallengeState.parseStringToTime(xml.@openNeedTime).time;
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
         var periodId:int;
         var xml:XML = null;
         var signTimeArr:Array = null;
         var signStartTime:Number = NaN;
         var signOverTime:Number = NaN;
         var curTime:Number = NaN;
         var isSign:Boolean = false;
         var userLv:int = 0;
         var needLv:int = 0;
         var serverIds:Array = null;
         if(!this.isShow())
         {
            return false;
         }
         periodId = MainData.getInstance().teamChallengeData.id;
         xml = XmlManager.getXml("teamConquest").children().(@id == periodId)[0];
         signTimeArr = xml.@signTime.split("|");
         signStartTime = ServiceChallengeState.parseStringToTime(signTimeArr[0]).time;
         signOverTime = ServiceChallengeState.parseStringToTime(signTimeArr[1]).time;
         curTime = TimeManager.getInstance().getTime();
         if(curTime > signStartTime && curTime < signOverTime)
         {
            isSign = MainData.getInstance().teamChallengeData.isJoin;
            if(isSign)
            {
               return false;
            }
            userLv = MainData.getInstance().groupData.roleModle.level;
            needLv = int(xml.@level);
            if(userLv < needLv)
            {
               return false;
            }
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
         periodId = MainData.getInstance().teamChallengeData.id;
         curXml = XmlManager.getXml("teamConquest").children().(@id == periodId)[0];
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
         periodId = MainData.getInstance().teamChallengeData.id;
         curXml = XmlManager.getXml("teamConquest").children().(@id == periodId)[0];
         overTimeStr = curXml.@promoted_time.split(",")[3];
         overTimeArr = overTimeStr.split("|");
         overTime = ServiceChallengeState.parseStringToTime(overTimeArr[1]).time;
         if(curTime < overTime)
         {
            return Number.MAX_VALUE;
         }
         nextXml = XmlManager.getXml("teamConquest").children().(@id == periodId + 1)[0];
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
      
      public function isRequestTeamData() : Boolean
      {
         var _loc4_:XML = null;
         var _loc11_:XML = null;
         var _loc12_:Date = null;
         var _loc13_:XML = null;
         var _loc1_:XML = XmlManager.getXml("teamConquest");
         var _loc2_:int = _loc1_.children().length();
         var _loc3_:Number = TimeManager.getInstance().getTime();
         var _loc5_:int = 0;
         while(_loc5_ < _loc2_)
         {
            _loc11_ = _loc1_.children()[_loc5_];
            _loc12_ = ServiceChallengeState.parseStringToTime(_loc11_.@endTime);
            if(_loc3_ < _loc12_.time)
            {
               _loc4_ = _loc11_;
               break;
            }
            _loc13_ = _loc1_.children()[_loc5_ + 1];
            if(!_loc13_)
            {
               _loc4_ = _loc11_;
               break;
            }
            _loc5_++;
         }
         if(_loc4_ == null)
         {
            return false;
         }
         if(!Environment.loadingParams.hasOwnProperty("openDateTime"))
         {
            return false;
         }
         var _loc6_:Number = ServiceChallengeState.parseStringToTime(_loc4_.@openNeedTime).time;
         var _loc7_:Date = StringToDate.transferOpenTimeToDate();
         var _loc8_:Number = _loc7_.time;
         if(_loc8_ > _loc6_)
         {
            return false;
         }
         var _loc9_:String = _loc4_.attribute("serverId");
         var _loc10_:Array = _loc9_ == "" ? [] : _loc4_.@serverId.split(",");
         return isInserverList(_loc10_);
      }
   }
}

