package treasure.proxy
{
   import game.data.MainData;
   import game.data.group.HeroDetailData;
   import game.xmlParsers.treasure.TreasureConfigManager;
   import game.xmlParsers.treasure.TreasureLevel;
   import game.xmlParsers.treasure.TreasureLevelManager;
   import game.xmlParsers.user.VIPManager;
   
   public class MyTreasureModel
   {
      
      private var _treasureLevel:int;
      
      private var _returnBeginTime:Number;
      
      private var _endTime:Number;
      
      private var _robbedTimes:int;
      
      private var _robCdTime:Number;
      
      private var _wildOpenIndex:int;
      
      private var _oceanOpenIndex:int;
      
      private var _robNumber:int;
      
      private var _wildMapCount:int;
      
      private var _oceanMapCount:int;
      
      private var _residueHuntTimes:int;
      
      private var _residueRobTimes:int;
      
      private var _huntTimes:int;
      
      private var _hunt_aviable_num:int;
      
      private var _red_score:int;
      
      private var _purple_score:int;
      
      private var _expRefreshTimes:int;
      
      private var _goldFefreshTimes:int;
      
      private var _currentWildTreasureId:int;
      
      private var _currentOceanTreasureId:int;
      
      private var _isReturn:Boolean;
      
      private var _robNpcTimes:int;
      
      private var _black_rob_cnt:int;
      
      public function MyTreasureModel()
      {
         super();
      }
      
      public function get treasureLevel() : int
      {
         return this._treasureLevel;
      }
      
      public function set treasureLevel(param1:int) : void
      {
         this._treasureLevel = param1;
      }
      
      public function get returnBeginTime() : Number
      {
         return this._returnBeginTime;
      }
      
      public function set returnBeginTime(param1:Number) : void
      {
         this._returnBeginTime = param1;
      }
      
      public function get endTime() : Number
      {
         return this._endTime;
      }
      
      public function set endTime(param1:Number) : void
      {
         this._endTime = param1;
      }
      
      public function get rebbedTimes() : int
      {
         return this._robbedTimes;
      }
      
      public function set rebbedTimes(param1:int) : void
      {
         this._robbedTimes = param1;
      }
      
      public function get robCdTime() : Number
      {
         return this._robCdTime;
      }
      
      public function set robCdTime(param1:Number) : void
      {
         this._robCdTime = param1;
      }
      
      public function get wildOpenIndex() : int
      {
         return this._wildOpenIndex;
      }
      
      public function set wildOpenIndex(param1:int) : void
      {
         this._wildOpenIndex = param1;
      }
      
      public function get oceanOpenIndex() : int
      {
         return this._oceanOpenIndex;
      }
      
      public function set oceanOpenIndex(param1:int) : void
      {
         this._oceanOpenIndex = param1;
      }
      
      public function get robNumber() : int
      {
         return this._robNumber;
      }
      
      public function set robNumber(param1:int) : void
      {
         this._robNumber = param1;
      }
      
      public function get robNpcTims() : int
      {
         return this._robNpcTimes;
      }
      
      public function set robNpcTims(param1:int) : void
      {
         this._robNpcTimes = param1;
      }
      
      public function get black_rob_cnt() : int
      {
         return this._black_rob_cnt;
      }
      
      public function set black_rob_cnt(param1:int) : void
      {
         this._black_rob_cnt = param1;
      }
      
      public function get wildMapCount() : int
      {
         return this._wildMapCount;
      }
      
      public function set wildMapCount(param1:int) : void
      {
         this._wildMapCount = param1;
      }
      
      public function get oceanMapCount() : int
      {
         return this._oceanMapCount;
      }
      
      public function set oceanMapCount(param1:int) : void
      {
         this._oceanMapCount = param1;
      }
      
      public function get residueHuntTimes() : int
      {
         return this._hunt_aviable_num;
      }
      
      public function get residueRobTimes() : int
      {
         return TreasureConfigManager.robTimes - this.robNumber;
      }
      
      public function get residueExperienceRerefreshTimes() : int
      {
         var _loc1_:HeroDetailData = MainData.getInstance().groupData.roleModle;
         return TreasureConfigManager.getExperienceRefreshTimesByLevel(_loc1_.level) - this._expRefreshTimes;
      }
      
      public function get residueGoldRerefreshTimes() : int
      {
         return VIPManager.instance.getVIPDataByVIP(MainData.getInstance().userData.vip).getTreasureRefreshTimes() - this._goldFefreshTimes;
      }
      
      public function get huntTimes() : int
      {
         return this._huntTimes;
      }
      
      public function set huntTimes(param1:int) : void
      {
         this._huntTimes = param1;
      }
      
      public function get expRefreshTimes() : int
      {
         return this._expRefreshTimes;
      }
      
      public function set expRefreshTimes(param1:int) : void
      {
         this._expRefreshTimes = param1;
      }
      
      public function get goldFefreshTimes() : int
      {
         return this._goldFefreshTimes;
      }
      
      public function set goldFefreshTimes(param1:int) : void
      {
         this._goldFefreshTimes = param1;
      }
      
      public function get currentWildTreasureId() : int
      {
         var _loc1_:TreasureLevel = TreasureLevelManager.getTreasureLevelById(this.treasureLevel);
         return _loc1_.cloakIds[this.wildOpenIndex];
      }
      
      public function get currentOceanTreasureId() : int
      {
         var _loc1_:TreasureLevel = TreasureLevelManager.getTreasureLevelById(this.treasureLevel);
         return _loc1_.hatIds[this.oceanOpenIndex];
      }
      
      public function get isReturn() : Boolean
      {
         return this._isReturn;
      }
      
      public function set isReturn(param1:Boolean) : void
      {
         this._isReturn = param1;
      }
      
      public function get red_score() : int
      {
         return this._red_score;
      }
      
      public function set red_score(param1:int) : void
      {
         this._red_score = param1;
      }
      
      public function get purple_score() : int
      {
         return this._purple_score;
      }
      
      public function set purple_score(param1:int) : void
      {
         this._purple_score = param1;
      }
      
      public function set residueHuntTimes(param1:int) : void
      {
         this._hunt_aviable_num = param1;
      }
   }
}

