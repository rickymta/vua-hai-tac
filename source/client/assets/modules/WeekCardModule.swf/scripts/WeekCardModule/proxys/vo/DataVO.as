package WeekCardModule.proxys.vo
{
   public class DataVO
   {
      
      public var inEventTime:Boolean;
      
      public var eventTime:String;
      
      public var startTime:Number;
      
      public var endTime:Number;
      
      public var needGold:int;
      
      public var dayReward:int;
      
      public var days:int;
      
      public var cost_gold:int;
      
      public var rewardList:Vector.<RewardVO> = new Vector.<RewardVO>();
      
      public function DataVO()
      {
         super();
      }
   }
}

