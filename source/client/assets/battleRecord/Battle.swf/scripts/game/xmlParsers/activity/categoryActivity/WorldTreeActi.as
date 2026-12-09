package game.xmlParsers.activity.categoryActivity
{
   import game.Environment;
   import game.data.serviceChallenge.ServiceChallengeState;
   import game.xmlParsers.activity.Activity;
   import game.xmlParsers.activity.ActivityManager;
   import util.Globalization;
   import util.StringToDate;
   import util.time.TimeManager;
   
   public class WorldTreeActi extends Activity
   {
      
      public function WorldTreeActi(param1:XML)
      {
         super(param1);
      }
      
      override public function isShow() : Boolean
      {
         var _loc1_:XML = ActivityManager.getCurWorldTreeXML();
         if(!_loc1_)
         {
            return true;
         }
         if(!Environment.loadingParams.hasOwnProperty("openDateTime"))
         {
            return false;
         }
         var _loc2_:Number = ServiceChallengeState.parseStringToTime(_loc1_.@showTime).time;
         var _loc3_:Date = StringToDate.transferOpenTimeToDate();
         var _loc4_:Number = _loc3_.time;
         if(_loc4_ > _loc2_)
         {
            return false;
         }
         var _loc5_:String = _loc1_.attribute("serverId");
         var _loc6_:Array = _loc5_ == "" ? [] : _loc1_.@serverId.split(",");
         return isInserverList(_loc6_);
      }
      
      override public function isActive() : Boolean
      {
         var _loc1_:Number = TimeManager.getInstance().getTime();
         var _loc2_:XML = ActivityManager.getCurWorldTreeXML();
         if(!_loc2_)
         {
            return false;
         }
         var _loc3_:Number = ServiceChallengeState.parseStringToTime(_loc2_.@startTime).time;
         var _loc4_:Number = ServiceChallengeState.parseStringToTime(_loc2_.@enterEndTime).time;
         if(_loc1_ >= _loc3_ && _loc1_ <= _loc4_)
         {
            return true;
         }
         return false;
      }
      
      override public function get timeInfo() : String
      {
         var _loc2_:String = null;
         var _loc3_:Number = NaN;
         var _loc4_:Date = null;
         var _loc5_:String = null;
         var _loc1_:XML = ActivityManager.getCurWorldTreeXML();
         if(_loc1_)
         {
            _loc2_ = _loc1_.@startTime;
            _loc3_ = TimeManager.getInstance().getTime();
            _loc4_ = ServiceChallengeState.parseStringToTime(_loc2_);
            if(_loc3_ < _loc4_.time)
            {
               return Globalization.getString("ServiceChallenge.63");
            }
            _loc5_ = _loc1_.@enterEndTime;
            return ActivityManager.parseTimeStrToDesc(_loc2_) + "——" + ActivityManager.parseTimeStrToDesc(_loc5_);
         }
         return Globalization.getString("ServiceChallenge.63");
      }
   }
}

