package pushtowerfight.model.vo
{
   import flash.utils.Dictionary;
   
   public class DataVO
   {
      
      public var firstIn:Boolean;
      
      public var eventID:int;
      
      public var day:int;
      
      public var actualStartTime:Number;
      
      public var addTimes:Boolean;
      
      public var addTimesTime:Number;
      
      public var addTimes2:Boolean;
      
      public var addTimesTime2:Number;
      
      public var dataRefreshTime:Number;
      
      public var startTimeEvent:Number;
      
      public var endTimeFight:Number;
      
      public var endTimeEvent:Number;
      
      public var bigIDOder:Vector.<int>;
      
      public var levels:Dictionary;
      
      public var bigIDPlaying:int;
      
      public var bigIndexPlaying:int;
      
      public var levelVOPlaying:LevelVO;
      
      public var armyIDPlaying:int;
      
      public var armyIndexPlaying:int;
      
      public var fightPassIDMin:int;
      
      public var isSkipBattle:Boolean;
      
      public var fightLevel:int;
      
      public var fightExp:int;
      
      public var currentFightLevelExp:int;
      
      public var nextFightLevelExp:int;
      
      public var failTimes:Array;
      
      public var remainingFail:int;
      
      public var buyFailNeedGold:Vector.<int>;
      
      public var buyFailTimesCan:int;
      
      public var buyFailTimesAlready:int;
      
      public var buyFailTimesMax:int;
      
      public var actualBuyFailTimes:int;
      
      public var buyFailTimesNeedGold:int;
      
      public var freeRefreshTimes:int;
      
      public var goldRefreshTimes:int;
      
      public var goldRefreshTimesAlready:int;
      
      public var refreshTimesNeedGold:Vector.<int>;
      
      public var heros:Array;
      
      public var report:Dictionary;
      
      public var top:Vector.<Vector.<InfoVO>>;
      
      public var topMaxSinglePage:int;
      
      public var topCurrentPage:Vector.<int>;
      
      public var topTotalPages:Vector.<int>;
      
      public var myTop:Vector.<int>;
      
      public var myClearances:int;
      
      public var saveFormation:Array;
      
      public var campFiveUser:Dictionary;
      
      public var allSeverThreeUser:Vector.<InfoVO>;
      
      public var armiesConfig:Dictionary;
      
      public var fightLevelConfig:Dictionary;
      
      public var heroesConfig:Dictionary;
      
      public var rewards:Array;
      
      public var ifAutoRefresh:Boolean;
      
      public var isSucces:Boolean;
      
      public function DataVO()
      {
         super();
      }
   }
}

