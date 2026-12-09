package game.data.serviceChallenge
{
   import game.data.BindableData;
   import game.manager.XmlManager;
   import util.time.TimeManager;
   
   public class TeamChallengeData extends BindableData
   {
      
      private var _id:int = 1;
      
      private var _isJoin:Boolean;
      
      private var _arenaPrizeId:int;
      
      private var _isGetArenaPrize:Boolean;
      
      private var _preRank:int;
      
      private var _worship_time:Number;
      
      private var _teamConquestCdTime:Number = -1;
      
      private var _isFirstOpen:Boolean = true;
      
      private var _serverId:int;
      
      public var isReMatched:Boolean = false;
      
      public function TeamChallengeData()
      {
         super();
      }
      
      public function get serverId() : int
      {
         return this._serverId;
      }
      
      public function get teamConquestCdTime() : Number
      {
         return this._teamConquestCdTime;
      }
      
      public function set teamConquestCdTime(param1:Number) : void
      {
         this._teamConquestCdTime = param1;
      }
      
      override protected function getRemoteMethod() : String
      {
         return "worldteam.getTeamWarInfo";
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         this._id = param1.id;
         this._isJoin = param1.isJoin;
         this._arenaPrizeId = param1.prizeId;
         this._serverId = param1.curserverid;
         this._isGetArenaPrize = param1.get_prize_time == 0 ? false : true;
         this._preRank = param1.preRank;
         this._worship_time = TimeManager.setTimezoneOffset(param1.worship_time * 1000).time;
      }
      
      public function get isFirstOpen() : Boolean
      {
         return this._isFirstOpen;
      }
      
      public function set isFirstOpen(param1:Boolean) : void
      {
         this._isFirstOpen = param1;
      }
      
      public function set worship_time(param1:Number) : void
      {
         this._worship_time = param1;
      }
      
      public function get worship_time() : Number
      {
         return this._worship_time;
      }
      
      public function get id() : int
      {
         return this._id;
      }
      
      public function set id(param1:int) : void
      {
         this._id = param1;
      }
      
      public function get isJoin() : Boolean
      {
         return this._isJoin;
      }
      
      public function set isJoin(param1:Boolean) : void
      {
         this._isJoin = param1;
      }
      
      public function get isGetArenaPrize() : Boolean
      {
         return this._isGetArenaPrize;
      }
      
      public function set isGetArenaPrize(param1:Boolean) : void
      {
         this._isGetArenaPrize = param1;
      }
      
      public function get arinaPrizeId() : int
      {
         return this._arenaPrizeId;
      }
      
      public function set arinaPrizeId(param1:int) : void
      {
         this._arenaPrizeId = param1;
      }
      
      public function get preRank() : int
      {
         return this._preRank;
      }
      
      public function resetAvailable() : void
      {
         _available = false;
      }
      
      public function resetTeamConquestCdTime() : void
      {
         var time:Number = NaN;
         time = Number(XmlManager.teamConquest.teamConquest.(@id == _id)[0].@battleCd);
         this._teamConquestCdTime = TimeManager.getInstance().getTime() + time * 1000;
      }
      
      public function getViewid() : int
      {
         var viewid:int = 0;
         viewid = int(XmlManager.teamConquest.teamConquest.(@id == _id)[0].@viewId);
         return viewid;
      }
   }
}

