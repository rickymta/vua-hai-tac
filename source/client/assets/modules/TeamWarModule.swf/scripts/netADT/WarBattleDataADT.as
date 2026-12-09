package netADT
{
   import flash.utils.ByteArray;
   import modelOfTW.OneBattleHistoryOfTW;
   import modelOfTW.TeamModelOfTW;
   
   public class WarBattleDataADT
   {
      
      public var isTeam1IsAttacker:Boolean;
      
      private var _sourceData:String;
      
      private var _battleSenceid:uint;
      
      private var _battleid:uint;
      
      private var _battleAllObject:Object;
      
      public var hasPlayed:Boolean;
      
      public var isAttackWin:Boolean;
      
      public var isAttackerTeamDown:Boolean;
      
      public var isDefenserTeamDown:Boolean;
      
      public var teamidOfAttackerTeamSide:uint;
      
      public var winTeamid:uint;
      
      public var teamLeftModel:TeamModelOfTW;
      
      public var teamRightModel:TeamModelOfTW;
      
      public function WarBattleDataADT()
      {
         super();
         this.teamLeftModel = new TeamModelOfTW();
         this.teamRightModel = new TeamModelOfTW();
      }
      
      public static function BatteStringToObject(param1:String) : Object
      {
         var _loc2_:ByteArray = Base64Coder.decodeToByteArray(param1);
         _loc2_.position = 0;
         _loc2_.uncompress();
         _loc2_.position = 0;
         return _loc2_.readObject();
      }
      
      public function setData(param1:String, param2:uint, param3:uint) : void
      {
         this._sourceData = param1;
         this._battleid = param3;
         this._battleSenceid = param2;
         this.iniBattleData();
      }
      
      private function iniBattleData() : void
      {
         if(!this._sourceData)
         {
            return;
         }
         var _loc1_:ByteArray = Base64Coder.decodeToByteArray(this._sourceData);
         _loc1_.position = 0;
         _loc1_.uncompress();
         _loc1_.position = 0;
         this._battleAllObject = _loc1_.readObject();
         var _loc2_:String = String(this._battleAllObject.appraisal).toLowerCase();
         this.isAttackWin = _loc2_ != "e" && _loc2_ != "f";
         this.teamLeftModel.refresh(this._battleAllObject.team1);
         this.teamRightModel.refresh(this._battleAllObject.team2);
      }
      
      public function get teamFirstData() : Object
      {
         return this._battleAllObject.team1;
      }
      
      public function get teamSecondData() : Object
      {
         return this._battleAllObject.team2;
      }
      
      public function get traceInfo() : OneBattleHistoryOfTW
      {
         var _loc1_:OneBattleHistoryOfTW = new OneBattleHistoryOfTW();
         var _loc2_:String = "";
         var _loc3_:String = this._battleAllObject.appraisal;
         _loc1_.winTeamid = this.winTeamid;
         _loc1_.team1id = this.teamLeftModel.uid;
         _loc1_.team2id = this.teamRightModel.uid;
         _loc1_.team1Leaderid = this.teamLeftModel.leaderid;
         _loc1_.team2Leaderid = this.teamRightModel.leaderid;
         _loc1_.team1Name = this.teamLeftModel.leaderName;
         _loc1_.team2Name = this.teamRightModel.leaderName;
         _loc1_.appraisal = _loc3_.toLowerCase();
         _loc1_.battleid = this._battleAllObject.brid;
         _loc1_.battleURLID = this._battleAllObject.url_brid;
         _loc1_.stageid = this._battleSenceid;
         _loc1_.isExchanged = this.teamidOfAttackerTeamSide == this.teamLeftModel.uid;
         _loc1_.isAttackerTeamDown = this.isAttackerTeamDown;
         _loc1_.isDefenserTeamDown = this.isDefenserTeamDown;
         if(this.winTeamid == this.teamLeftModel.uid)
         {
            _loc1_.winTeamName = this.teamLeftModel.leaderName;
            if(_loc1_.appraisal != "e" && _loc1_.appraisal != "f")
            {
               _loc1_.winTeamSide = this.teamLeftModel.sideid;
            }
            else
            {
               _loc1_.winTeamSide = this.teamRightModel.sideid;
            }
         }
         else
         {
            _loc1_.winTeamName = this.teamRightModel.leaderName;
            if(_loc1_.appraisal != "e" && _loc1_.appraisal != "f")
            {
               _loc1_.winTeamSide = this.teamLeftModel.sideid;
            }
            else
            {
               _loc1_.winTeamSide = this.teamRightModel.sideid;
            }
         }
         return _loc1_;
      }
      
      public function get isAllFailed() : Boolean
      {
         var _loc1_:String = null;
         if(this._battleAllObject)
         {
            _loc1_ = this._battleAllObject.appraisal.toLowerCase();
            return _loc1_ == "e";
         }
         return false;
      }
      
      public function get battleAnimationData() : Array
      {
         return this._battleAllObject["battle"] as Array;
      }
      
      public function get battleSenceid() : uint
      {
         return this._battleSenceid;
      }
      
      private function set battleSenceid(param1:uint) : void
      {
         this._battleSenceid = param1;
      }
      
      public function get battleid() : uint
      {
         return this._battleid;
      }
      
      public function get sourceData() : String
      {
         return this._sourceData;
      }
      
      public function set sourceData(param1:String) : void
      {
         this._sourceData = param1;
         this.iniBattleData();
      }
      
      public function get team1Uid() : uint
      {
         return this._battleAllObject.team1.uid;
      }
      
      public function get team2Uid() : uint
      {
         return this._battleAllObject.team2.uid;
      }
      
      public function get battleAllObject() : Object
      {
         return this._battleAllObject;
      }
   }
}

