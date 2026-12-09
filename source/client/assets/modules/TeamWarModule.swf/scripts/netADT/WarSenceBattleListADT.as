package netADT
{
   import flash.utils.ByteArray;
   
   public class WarSenceBattleListADT
   {
      
      public static const TYPE_GUILD_TOTAL:int = 6;
      
      public static const TYPE_TEAM:int = 7;
      
      private var stage1List:Array;
      
      private var stage2List:Array;
      
      private var stage3List:Array;
      
      private var _stage1Index:int;
      
      private var _stage2Index:int;
      
      private var _stage3Index:int;
      
      private var _warResult:Boolean;
      
      private var teamIndexInWarList:Array;
      
      public var teamAName:String;
      
      public var teamBName:String;
      
      public var teamANumbers:int = 99;
      
      public var teamBNumbers:int = 99;
      
      public var teamALevel:int;
      
      public var teamBLevel:int;
      
      public var wartype:int;
      
      public var musicid:uint;
      
      private var _praseObj:Object;
      
      private var teamSideDic:Object;
      
      private var depensBattleList:Object;
      
      private const TAG_WAR_DATA:String = "arena";
      
      private const TAG_WAR_INDEX:String = "index";
      
      private const TAG_WAR_RESULT:String = "result";
      
      private const TAG_WAR_TEAM_A:String = "team1";
      
      private const TAG_WAR_TEAM_B:String = "team2";
      
      private const TAG_WAR_LEVEL:String = "level";
      
      private const TAG_WAR_NAME:String = "name";
      
      private const TAG_WAR_TEAM_COUNT:String = "memberCount";
      
      private const TAG_TYPE:String = "type";
      
      public function WarSenceBattleListADT()
      {
         super();
      }
      
      public function reset() : void
      {
         this.stage1List = [];
         this.stage2List = [];
         this.stage3List = [];
         this.teamSideDic = new Object();
         this.depensBattleList = new Object();
      }
      
      public function resetBase() : void
      {
         this._stage1Index = 0;
         this._stage2Index = 0;
         this._stage3Index = 0;
      }
      
      public function indexDependsBrid(param1:uint) : int
      {
         if(Boolean(this.depensBattleList) && Boolean(this.depensBattleList[param1] != null) && this.depensBattleList[param1] > 0)
         {
            return this.depensBattleList[param1];
         }
         return 0;
      }
      
      public function setData(param1:Object) : void
      {
         var _loc6_:uint = 0;
         var _loc7_:Array = null;
         this.reset();
         var _loc2_:ByteArray = Base64Coder.decodeToByteArray(param1 as String);
         _loc2_.position = 0;
         _loc2_.uncompress();
         _loc2_.position = 0;
         var _loc3_:Object = _loc2_.readObject();
         this._praseObj = _loc3_;
         this._warResult = _loc3_[this.TAG_WAR_RESULT] as Boolean;
         var _loc4_:Object = _loc3_.maxWin;
         var _loc5_:uint = 0;
         for each(_loc6_ in _loc4_)
         {
            _loc5_ += _loc6_ - 1;
         }
         this.teamAName = _loc3_[this.TAG_WAR_TEAM_A][this.TAG_WAR_NAME];
         this.teamBName = _loc3_[this.TAG_WAR_TEAM_B][this.TAG_WAR_NAME];
         this.teamANumbers = _loc3_[this.TAG_WAR_TEAM_A][this.TAG_WAR_TEAM_COUNT];
         this.teamBNumbers = _loc3_[this.TAG_WAR_TEAM_B][this.TAG_WAR_TEAM_COUNT];
         this.teamALevel = _loc3_[this.TAG_WAR_TEAM_A][this.TAG_WAR_LEVEL];
         this.teamBLevel = _loc3_[this.TAG_WAR_TEAM_B][this.TAG_WAR_LEVEL];
         this.musicid = _loc3_["musicId"];
         _loc3_[this.TAG_WAR_TEAM_A].level;
         _loc7_ = _loc3_[this.TAG_WAR_DATA] as Array;
         this.teamIndexInWarList = _loc3_[this.TAG_WAR_INDEX] as Array;
         this.wartype = _loc3_[this.TAG_TYPE];
         if(this.wartype == TYPE_GUILD_TOTAL || this.wartype == TYPE_TEAM || this.wartype == 5)
         {
            if(Boolean(_loc7_) && _loc7_.length == 3)
            {
               this.stage1List = _loc7_[0] as Array;
               this.iniTeamSideDic(_loc7_[0]);
               this.stage2List = _loc7_[1] as Array;
               this.iniTeamSideDic(_loc7_[1]);
               this.stage3List = _loc7_[2] as Array;
               this.iniTeamSideDic(_loc7_[2]);
            }
            return;
         }
         throw new Error("团战结束面板类型不正确,传入类型为:" + this.wartype + "::bug id : 2012-3-27 15:36:31");
      }
      
      private function iniTeamSideDic(param1:Array) : void
      {
         var _loc2_:int = int(param1.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            this.teamSideDic[int(param1[_loc3_].brid)] = param1[_loc3_].attacker;
            if(Boolean(param1[_loc3_].hasOwnProperty("lastBrid")) && param1[_loc3_].lastBrid > 0)
            {
               this.depensBattleList[int(param1[_loc3_].brid)] = param1[_loc3_].lastBrid;
            }
            _loc3_++;
         }
      }
      
      public function isTeam1IsAttakerSide(param1:uint) : Boolean
      {
         return this.teamSideDic[param1] == 1;
      }
      
      public function getIndexData() : Object
      {
         var _loc1_:Object = {};
         var _loc2_:int = int(this.teamIndexInWarList.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc1_[this.teamIndexInWarList[_loc3_].uid] = this.teamIndexInWarList[_loc3_].records;
            _loc3_++;
         }
         return _loc1_;
      }
      
      public function getStage1CurrentBattleid() : int
      {
         if(!this.isStage1BattleEnd)
         {
            return this.stage1List[this._stage1Index].brid;
         }
         return -1;
      }
      
      public function getStage2CurrentBattleid() : int
      {
         if(!this.isStage2BattleEnd)
         {
            return this.stage2List[this._stage2Index].brid;
         }
         return -1;
      }
      
      public function getStage3CurrentBattleid() : int
      {
         if(!this.isStage3BattleEnd)
         {
            return this.stage3List[this._stage3Index].brid;
         }
         return -1;
      }
      
      public function upStage1BattleIndex() : void
      {
         ++this._stage1Index;
      }
      
      public function upStage2BattleIndex() : void
      {
         ++this._stage2Index;
      }
      
      public function upStage3BattleIndex() : void
      {
         ++this._stage3Index;
      }
      
      public function get isStage1BattleEnd() : Boolean
      {
         if(this.stage1List.length == 0)
         {
            return true;
         }
         return this._stage1Index > this.stage1List.length - 1;
      }
      
      public function get isStage2BattleEnd() : Boolean
      {
         if(this.stage2List.length == 0)
         {
            return true;
         }
         return this._stage2Index > this.stage2List.length - 1;
      }
      
      public function get isStage3BattleEnd() : Boolean
      {
         if(this.stage3List.length == 0)
         {
            return true;
         }
         return this._stage3Index > this.stage3List.length - 1;
      }
      
      public function get isStage1IsFinalBattle() : Boolean
      {
         return this._stage1Index == this.stage1List.length - 1;
      }
      
      public function get isStage2IsFinalBattle() : Boolean
      {
         return this._stage2Index == this.stage2List.length - 1;
      }
      
      public function get isStage3IsFinalBattle() : Boolean
      {
         return this._stage3Index == this.stage3List.length - 1;
      }
      
      public function get result() : Boolean
      {
         return this._warResult;
      }
      
      public function get praseObj() : Object
      {
         return this._praseObj;
      }
   }
}

