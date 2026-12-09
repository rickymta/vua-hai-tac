package game.modules.newworldmine.mvc.model.vo
{
   import flash.utils.Dictionary;
   
   public class DataVO
   {
      
      private var _initDataSourceNeedNum:int;
      
      private var _initDataSourceReadyNum:int;
      
      private var _startTime:Number;
      
      private var _endTime:Number;
      
      private var _npcConfig:Dictionary;
      
      private var _minesConfig:Dictionary;
      
      private var _nowInPageNum:int;
      
      private var _pageNum:int;
      
      private var _pageName:String;
      
      private var _mineNum:int;
      
      private var _pageMineNumMax:int;
      
      private var _pageMines:Vector.<MineVO>;
      
      private var _myMineID:int;
      
      private var _myMineInPageNum:int;
      
      private var _myMineIcon:String;
      
      private var _myMineOutput:String;
      
      private var _myMineOccupationCD:Vector.<Number>;
      
      private var _myMineProtectionCD:Vector.<Number>;
      
      private var _protectionCD:Vector.<Number>;
      
      private var _myPlunderFailCD:Vector.<Number>;
      
      private var _nextNPCAttackCD:Vector.<Number>;
      
      private var _occupationTipCD:Vector.<Number>;
      
      private var _occupationCD:Vector.<Number>;
      
      private var _npcAttackNowCD:Vector.<Number>;
      
      private var _myOccupationTimesRemaining:int;
      
      private var _myPlunderTimesRemaining:int;
      
      private var _portID:int;
      
      private var _nowViewMineID:int;
      
      private var _nowViewMineInPageNum:int;
      
      private var _nowViewMineUName:String;
      
      private var _nowViewMineUID:int;
      
      private var _nowViewMineGuildID:int;
      
      private var _nowViewMineProtectionEndTime:Number;
      
      private var _reports:Vector.<ReportVO>;
      
      private var _linkViewUser:Array;
      
      private var _npcAttackNowSpendType:int;
      
      private var _npcAttackNowSpend:int;
      
      public function DataVO()
      {
         super();
      }
      
      public function get initDataSourceNeedNum() : int
      {
         return this._initDataSourceNeedNum;
      }
      
      public function set initDataSourceNeedNum(param1:int) : void
      {
         this._initDataSourceNeedNum = param1;
      }
      
      public function get initDataSourceReadyNum() : int
      {
         return this._initDataSourceReadyNum;
      }
      
      public function set initDataSourceReadyNum(param1:int) : void
      {
         this._initDataSourceReadyNum = param1;
      }
      
      public function get npcConfig() : Dictionary
      {
         return this._npcConfig;
      }
      
      public function set npcConfig(param1:Dictionary) : void
      {
         this._npcConfig = param1;
      }
      
      public function get pageNum() : int
      {
         return this._pageNum;
      }
      
      public function set pageNum(param1:int) : void
      {
         this._pageNum = param1;
      }
      
      public function get mineNum() : int
      {
         return this._mineNum;
      }
      
      public function set mineNum(param1:int) : void
      {
         this._mineNum = param1;
      }
      
      public function get pageMineNumMax() : int
      {
         return this._pageMineNumMax;
      }
      
      public function set pageMineNumMax(param1:int) : void
      {
         this._pageMines = new Vector.<MineVO>(param1,true);
         this._pageMineNumMax = param1;
      }
      
      public function get pageMines() : Vector.<MineVO>
      {
         return this._pageMines;
      }
      
      public function set pageMines(param1:Vector.<MineVO>) : void
      {
         this._pageMines = param1;
      }
      
      public function get nowInPageNum() : int
      {
         return this._nowInPageNum;
      }
      
      public function set nowInPageNum(param1:int) : void
      {
         this._nowInPageNum = param1;
      }
      
      public function get minesConfig() : Dictionary
      {
         return this._minesConfig;
      }
      
      public function set minesConfig(param1:Dictionary) : void
      {
         this._minesConfig = param1;
      }
      
      public function get myMineIcon() : String
      {
         return this._myMineIcon;
      }
      
      public function set myMineIcon(param1:String) : void
      {
         this._myMineIcon = param1;
      }
      
      public function get myMineOutput() : String
      {
         return this._myMineOutput;
      }
      
      public function set myMineOutput(param1:String) : void
      {
         this._myMineOutput = param1;
      }
      
      public function get myMineOccupationCD() : Vector.<Number>
      {
         return this._myMineOccupationCD;
      }
      
      public function set myMineOccupationCD(param1:Vector.<Number>) : void
      {
         this._myMineOccupationCD = param1;
      }
      
      public function get myMineProtectionCD() : Vector.<Number>
      {
         return this._myMineProtectionCD;
      }
      
      public function set myMineProtectionCD(param1:Vector.<Number>) : void
      {
         this._myMineProtectionCD = param1;
      }
      
      public function get myPlunderFailCD() : Vector.<Number>
      {
         return this._myPlunderFailCD;
      }
      
      public function set myPlunderFailCD(param1:Vector.<Number>) : void
      {
         this._myPlunderFailCD = param1;
      }
      
      public function get myOccupationTimesRemaining() : int
      {
         return this._myOccupationTimesRemaining;
      }
      
      public function set myOccupationTimesRemaining(param1:int) : void
      {
         this._myOccupationTimesRemaining = param1;
      }
      
      public function get myPlunderTimesRemaining() : int
      {
         return this._myPlunderTimesRemaining;
      }
      
      public function set myPlunderTimesRemaining(param1:int) : void
      {
         this._myPlunderTimesRemaining = param1;
      }
      
      public function get occupationCD() : Vector.<Number>
      {
         return this._occupationCD;
      }
      
      public function set occupationCD(param1:Vector.<Number>) : void
      {
         this._occupationCD = param1;
      }
      
      public function get myMineID() : int
      {
         return this._myMineID;
      }
      
      public function set myMineID(param1:int) : void
      {
         this._myMineID = param1;
      }
      
      public function get myMineInPageNum() : int
      {
         return this._myMineInPageNum;
      }
      
      public function set myMineInPageNum(param1:int) : void
      {
         this._myMineInPageNum = param1;
      }
      
      public function get portID() : int
      {
         return this._portID;
      }
      
      public function set portID(param1:int) : void
      {
         this._portID = param1;
      }
      
      public function get nowViewMineID() : int
      {
         return this._nowViewMineID;
      }
      
      public function set nowViewMineID(param1:int) : void
      {
         this._nowViewMineID = param1;
      }
      
      public function get nowViewMineInPageNum() : int
      {
         return this._nowViewMineInPageNum;
      }
      
      public function set nowViewMineInPageNum(param1:int) : void
      {
         this._nowViewMineInPageNum = param1;
      }
      
      public function get nowViewMineGuildID() : int
      {
         return this._nowViewMineGuildID;
      }
      
      public function set nowViewMineGuildID(param1:int) : void
      {
         this._nowViewMineGuildID = param1;
      }
      
      public function get nowViewMineUID() : int
      {
         return this._nowViewMineUID;
      }
      
      public function set nowViewMineUID(param1:int) : void
      {
         this._nowViewMineUID = param1;
      }
      
      public function get nowViewMineUName() : String
      {
         return this._nowViewMineUName;
      }
      
      public function set nowViewMineUName(param1:String) : void
      {
         this._nowViewMineUName = param1;
      }
      
      public function get pageName() : String
      {
         return this._pageName;
      }
      
      public function set pageName(param1:String) : void
      {
         this._pageName = param1;
      }
      
      public function get reports() : Vector.<ReportVO>
      {
         return this._reports;
      }
      
      public function set reports(param1:Vector.<ReportVO>) : void
      {
         this._reports = param1;
      }
      
      public function get startTime() : Number
      {
         return this._startTime;
      }
      
      public function set startTime(param1:Number) : void
      {
         this._startTime = param1;
      }
      
      public function get endTime() : Number
      {
         return this._endTime;
      }
      
      public function set endTime(param1:Number) : void
      {
         this._endTime = param1;
      }
      
      public function get nowViewMineProtectionEndTime() : Number
      {
         return this._nowViewMineProtectionEndTime;
      }
      
      public function set nowViewMineProtectionEndTime(param1:Number) : void
      {
         this._nowViewMineProtectionEndTime = param1;
      }
      
      public function get nextNPCAttackCD() : Vector.<Number>
      {
         return this._nextNPCAttackCD;
      }
      
      public function set nextNPCAttackCD(param1:Vector.<Number>) : void
      {
         this._nextNPCAttackCD = param1;
      }
      
      public function get occupationTipCD() : Vector.<Number>
      {
         return this._occupationTipCD;
      }
      
      public function set occupationTipCD(param1:Vector.<Number>) : void
      {
         this._occupationTipCD = param1;
      }
      
      public function get protectionCD() : Vector.<Number>
      {
         return this._protectionCD;
      }
      
      public function set protectionCD(param1:Vector.<Number>) : void
      {
         this._protectionCD = param1;
      }
      
      public function get linkViewUser() : Array
      {
         return this._linkViewUser;
      }
      
      public function set linkViewUser(param1:Array) : void
      {
         this._linkViewUser = param1;
      }
      
      public function get npcAttackNowCD() : Vector.<Number>
      {
         return this._npcAttackNowCD;
      }
      
      public function set npcAttackNowCD(param1:Vector.<Number>) : void
      {
         this._npcAttackNowCD = param1;
      }
      
      public function get npcAttackNowSpendType() : int
      {
         return this._npcAttackNowSpendType;
      }
      
      public function set npcAttackNowSpendType(param1:int) : void
      {
         this._npcAttackNowSpendType = param1;
      }
      
      public function get npcAttackNowSpend() : int
      {
         return this._npcAttackNowSpend;
      }
      
      public function set npcAttackNowSpend(param1:int) : void
      {
         this._npcAttackNowSpend = param1;
      }
   }
}

