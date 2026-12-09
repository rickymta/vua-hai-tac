package summerholidayonlinemodule.mvc.model.vo
{
   public class DataVO
   {
      
      public var eventTime:String;
      
      public var rewards:Vector.<RewardVO>;
      
      public var rewardAll:Vector.<int>;
      
      public var rewarded:Vector.<int>;
      
      public var nowGrade:int;
      
      public var cumulative:Number;
      
      public var nowGradeOnlineTime:Number;
      
      public var nextGradeTime:Number;
      
      public var show:Boolean;
      
      public function DataVO()
      {
         super();
      }
   }
}

