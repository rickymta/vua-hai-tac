package roulettewheelmodule.mvc.model.vo
{
   import flash.utils.Dictionary;
   
   public class DataVO
   {
      
      public var speed:Number;
      
      public var equalAngles:Vector.<Number>;
      
      public var rounds:int;
      
      public var currentAngle:Number;
      
      public var totalAngle:Number;
      
      public var eventTime:String;
      
      public var info:String;
      
      public var batchMax:int;
      
      public var lastFreeTimes:int;
      
      public var lastGoldTimes:int;
      
      public var lastMultiple:int;
      
      public var lastRewardID:int;
      
      public var gold:int;
      
      public var exchangeGood:Vector.<String>;
      
      public var rewards:Dictionary;
      
      public var levels:Vector.<int>;
      
      public var levelsRewards:Vector.<Vector.<int>>;
      
      public var myLevelRewards:Vector.<RewardVO>;
      
      public var levelsRewardsPreview:Vector.<Vector.<int>>;
      
      public var myLevelsIndex:int;
      
      public var rewardType:int;
      
      public var rewardTXT:String;
      
      public var rewardGoods:Dictionary;
      
      public var rewardOne:RewardVO;
      
      public var totalTimes:int;
      
      public var freeTimes:int;
      
      public var goodsTimes:int;
      
      public var goldTimes:int;
      
      public var needGoodsNum:int;
      
      public var needGold:int;
      
      public var singleType:int;
      
      public function DataVO()
      {
         super();
      }
   }
}

