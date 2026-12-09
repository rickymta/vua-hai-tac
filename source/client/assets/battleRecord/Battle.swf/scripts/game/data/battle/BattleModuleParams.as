package game.data.battle
{
   public class BattleModuleParams
   {
      
      public var battleString:String = "";
      
      public var talkidList:Array = [];
      
      public var roundList:Array = [];
      
      public var endTalkid:uint = 0;
      
      public var isChallenged:Boolean;
      
      public var isFirstFight:Boolean;
      
      public var isRecord:Boolean;
      
      public var brid:String;
      
      public var serverid:String;
      
      public var selfLeaderName:String;
      
      public var armyLeaderName:String;
      
      public function BattleModuleParams()
      {
         super();
      }
      
      public function get hasTeamNameInfo() : Boolean
      {
         return this.selfLeaderName != null && this.selfLeaderName != "" && this.armyLeaderName != null && this.armyLeaderName != "";
      }
      
      public function hasTalkid(param1:uint) : Boolean
      {
         if(this.talkidList.indexOf(param1) >= 0)
         {
            return true;
         }
         return false;
      }
      
      public function isRoundHasTalk(param1:uint) : Boolean
      {
         if(this.roundList.indexOf(param1) >= 0)
         {
            return true;
         }
         return false;
      }
      
      public function getTalkidWithRound(param1:uint) : int
      {
         var _loc2_:int = this.roundList.indexOf(param1);
         if(_loc2_ >= 0)
         {
            return this.talkidList[_loc2_];
         }
         return -1;
      }
      
      public function traceInfo() : String
      {
         return "battleString:" + this.battleString + "\n  talkidList:" + this.talkidList.toString() + "\n   roundList:" + this.roundList.toString() + "\n  endTalk:" + this.endTalkid + "\n   isChallenged:" + this.isChallenged;
      }
      
      public function reset() : void
      {
         this.battleString = "";
         this.talkidList = [];
         this.roundList = [];
         this.endTalkid = 0;
         this.isChallenged = false;
         this.isFirstFight = false;
         this.brid = "";
      }
   }
}

