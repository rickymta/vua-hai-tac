package game.items.framework.items
{
   import game.items.framework.templates.Template_TimeLimit;
   import util.StringToDate;
   import util.time.TimeManager;
   
   public class TimeLimitItem extends Item
   {
      
      public function TimeLimitItem(param1:*)
      {
         super(param1);
      }
      
      public function get deadlineTime() : Number
      {
         var _loc1_:String = Template_TimeLimit(template).disTime;
         return StringToDate.parseTimeStrToDate(_loc1_).time;
      }
      
      public function get isDeadLine() : Boolean
      {
         var _loc1_:Number = TimeManager.getInstance().getTime();
         return this.deadlineTime < _loc1_;
      }
   }
}

