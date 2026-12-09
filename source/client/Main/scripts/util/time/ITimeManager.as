package util.time
{
   public interface ITimeManager
   {
      
      function getTime() : Number;
      
      function getYear() : Number;
      
      function getMonth() : Number;
      
      function getDay() : Number;
      
      function getDate() : Number;
      
      function getHour() : Number;
      
      function getMinutes() : Number;
      
      function getSeconds() : Number;
      
      function checkTimeRange(param1:Number, param2:Number, param3:Number, param4:Number, param5:Number, param6:Number) : Boolean;
   }
}

