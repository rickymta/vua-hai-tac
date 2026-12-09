package util.time
{
   import flash.utils.getTimer;
   
   internal class TimeManagerClass implements ITimeManager
   {
      
      private var _timezoneOffsetCompareWithConfigTimeArea:Number;
      
      private var _date:Date;
      
      private var _oldTime:Number;
      
      public function TimeManagerClass()
      {
         super();
         this.init();
      }
      
      private function init() : void
      {
         this.resetOldTime();
         this._date = new Date();
         this._timezoneOffsetCompareWithConfigTimeArea = TimeManager.offset - this._date.timezoneOffset;
         this._date.minutes -= this._timezoneOffsetCompareWithConfigTimeArea;
      }
      
      private function resetOldTime() : void
      {
         this._oldTime = getTimer();
      }
      
      private function getOffsetDate() : Date
      {
         var _loc1_:Date = new Date(this._date.time);
         _loc1_.time += getTimer() - this._oldTime;
         return _loc1_;
      }
      
      public function setTime(param1:Number) : void
      {
         this._date.time = param1;
         this._date.minutes -= this._timezoneOffsetCompareWithConfigTimeArea;
         this.resetOldTime();
      }
      
      public function getTime() : Number
      {
         return this.getOffsetDate().time;
      }
      
      public function getYear() : Number
      {
         return this.getOffsetDate().fullYear;
      }
      
      public function getMonth() : Number
      {
         return this.getOffsetDate().month;
      }
      
      public function getDay() : Number
      {
         return this.getOffsetDate().day;
      }
      
      public function getDate() : Number
      {
         return this.getOffsetDate().date;
      }
      
      public function getHour() : Number
      {
         return this.getOffsetDate().hours;
      }
      
      public function getMinutes() : Number
      {
         return this.getOffsetDate().minutes;
      }
      
      public function getSeconds() : Number
      {
         return this.getOffsetDate().seconds;
      }
      
      public function checkTimeRange(param1:Number, param2:Number, param3:Number, param4:Number, param5:Number, param6:Number) : Boolean
      {
         var _loc7_:Date = this.getOffsetDate();
         var _loc8_:Date = new Date(_loc7_.fullYear,_loc7_.month,_loc7_.date,param1,param2,param3);
         var _loc9_:Date = new Date(_loc7_.fullYear,_loc7_.month,_loc7_.date,param4,param5,param6);
         if(_loc8_.time <= _loc7_.time && _loc7_.time <= _loc9_.time)
         {
            return true;
         }
         return false;
      }
   }
}

