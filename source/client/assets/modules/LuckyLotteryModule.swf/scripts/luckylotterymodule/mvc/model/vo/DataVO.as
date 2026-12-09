package luckylotterymodule.mvc.model.vo
{
   import flash.utils.Dictionary;
   
   public class DataVO
   {
      
      public var eventTime:String;
      
      public var info:String;
      
      public var singleGold:int;
      
      public var levelLimit:int;
      
      public var firstRewardFreeTimes:int;
      
      public var freeTimesMax:int;
      
      public var goldTimesMax:int;
      
      public var freeRemainingTimes:int;
      
      public var goldRemainingTimes:int;
      
      public var spendGoldTimes:int;
      
      public var batch:Vector.<int>;
      
      public var clothesRewardID:int;
      
      public var clothesGridID:int = 99999;
      
      public var outStart:int = -1;
      
      public var innerStart:int = -2;
      
      public var outGrids:Vector.<GridVO>;
      
      public var innerGrids:Vector.<GridVO>;
      
      public var inner:Boolean;
      
      public var rewards:Dictionary = new Dictionary();
      
      public var rewardContent:String;
      
      public var rewardGoods:Vector.<Vector.<int>>;
      
      public var playGridNum:int;
      
      public var playGrid:Vector.<GridVO>;
      
      public var playType:int;
      
      public function DataVO()
      {
         super();
      }
   }
}

