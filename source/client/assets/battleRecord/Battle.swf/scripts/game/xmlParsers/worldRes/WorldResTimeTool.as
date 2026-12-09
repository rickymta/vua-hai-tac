package game.xmlParsers.worldRes
{
   import game.Environment;
   import game.manager.XmlManager;
   import util.StringToDate;
   
   public class WorldResTimeTool
   {
      
      private static var _instance:WorldResTimeTool;
      
      public static const challengeTimes:int = 4;
      
      private var firstSignupStartTime:Number = 0;
      
      private var signupCD:Number = 0;
      
      public var signupOverRestTime:Number = 0;
      
      public var battleTime:int = 0;
      
      private var fight1StartTime:Number = 0;
      
      private var fight2StartTime:Number = 0;
      
      private var fight1OverTime:Number = this.fight1StartTime;
      
      private var fight2OverTime:Number = this.fight2StartTime;
      
      private var canSignupTime:Number = 0;
      
      public var fightOverRestTime:Number = 0;
      
      public var challengeTimeSpan:Number = 0;
      
      public var challengeTimes:int = 0;
      
      public var fightSpace:Number = 0;
      
      private const SM:int = 1000;
      
      private var _data:Date = new Date();
      
      public function WorldResTimeTool()
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc9_:Array = null;
         super();
         var _loc1_:XML = XmlManager.worldResBattleTimeConf;
         if(Environment.loadingParams.openDateTime)
         {
            _loc9_ = Environment.loadingParams.openDateTime.toString().split("-");
            _loc2_ = int(_loc9_[0]);
            _loc3_ = int(_loc9_[1]);
            _loc4_ = int(_loc9_[2]);
            _loc5_ = int(_loc1_.firstSignupStartTime.hour);
            _loc6_ = int(_loc1_.firstSignupStartTime.minute);
            _loc7_ = int(_loc1_.firstSignupStartTime.second);
         }
         else
         {
            _loc2_ = int(_loc1_.firstSignupStartTime.year);
            _loc3_ = int(_loc1_.firstSignupStartTime.month);
            _loc4_ = int(_loc1_.firstSignupStartTime.day);
            _loc5_ = int(_loc1_.firstSignupStartTime.hour);
            _loc6_ = int(_loc1_.firstSignupStartTime.minute);
            _loc7_ = int(_loc1_.firstSignupStartTime.second);
         }
         var _loc8_:Date = new Date(_loc2_,_loc3_ - 1,_loc4_,_loc5_,_loc6_,_loc7_);
         this.firstSignupStartTime = _loc8_.getTime();
         this.signupCD = Number(_loc1_.circle) * this.SM;
         this.signupOverRestTime = Number(_loc1_.signupOverRestTime) * this.SM;
         this.battleTime = Number(_loc1_.battleTime) * this.SM;
         this.fight1StartTime = Number(_loc1_.fight1StartTime) * this.SM;
         this.fight2StartTime = Number(_loc1_.fight2StartTime) * this.SM;
         this.fight1OverTime = this.fight1StartTime + this.battleTime;
         this.fight2OverTime = this.fight2StartTime + this.battleTime;
         this.canSignupTime = Number(_loc1_.canSignupTime) * this.SM;
         this.fightOverRestTime = Number(_loc1_.fightOverRestTime) * this.SM;
         this.challengeTimeSpan = Number(_loc1_.challengeTimeSpan) * this.SM;
         this.challengeTimes = Number(_loc1_.challengeTimes);
         this.fightSpace = this.battleTime + this.fightOverRestTime;
      }
      
      public static function get instance() : WorldResTimeTool
      {
         return _instance = _instance || new WorldResTimeTool();
      }
      
      public function getWorldResBattleTimes() : int
      {
         return this.getPastTimes(this.signupCD,StringToDate.transferTimeSeason() - this.firstSignupStartTime) + 1;
      }
      
      private function getPastTimes(param1:Number, param2:Number) : int
      {
         return param2 / param1;
      }
      
      private function getFightTime() : Number
      {
         return 0;
      }
      
      public function canSignup() : Boolean
      {
         return this.getTimePart() == 0;
      }
      
      public function getTimePart(param1:Object = null) : uint
      {
         var _loc2_:int = this.getPastTimeFromSignupStrat();
         if(_loc2_ >= 0 && _loc2_ < this.canSignupTime)
         {
            if(param1)
            {
               param1.value = this.canSignupTime - _loc2_;
            }
            return 0;
         }
         if(_loc2_ >= this.canSignupTime && _loc2_ < this.fight1StartTime)
         {
            if(param1)
            {
               param1.value = this.fight1StartTime - _loc2_;
            }
            return 1;
         }
         if(_loc2_ >= this.fight1StartTime && _loc2_ < this.fight1OverTime)
         {
            if(param1)
            {
               param1.value = this.fight1OverTime - _loc2_;
            }
            return 2;
         }
         if(_loc2_ >= this.fight1OverTime && _loc2_ < this.fight2StartTime)
         {
            if(param1)
            {
               param1.value = this.fight2StartTime - _loc2_;
            }
            return 3;
         }
         if(_loc2_ >= this.fight2StartTime && _loc2_ < this.fight2OverTime)
         {
            if(param1)
            {
               param1.value = this.fight2OverTime - _loc2_;
            }
            return 4;
         }
         if(param1)
         {
            param1.value = this.signupCD - _loc2_;
         }
         return 5;
      }
      
      public function getFightWeek() : int
      {
         var _loc1_:Number = StringToDate.transferTimeSeason();
         var _loc2_:int = (_loc1_ - this.firstSignupStartTime) % this.signupCD;
         this._data.setTime(_loc1_ - _loc2_ + this.fight1StartTime);
         return this._data.day;
      }
      
      private function getPastTimeFromSignupStrat() : int
      {
         return (StringToDate.transferTimeSeason() - this.firstSignupStartTime) % this.signupCD;
      }
   }
}

