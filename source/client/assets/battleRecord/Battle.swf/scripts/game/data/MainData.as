package game.data
{
   import game.data.bag.BagsData;
   import game.data.blackMarket.BlackShopData;
   import game.data.captain.CaptainData;
   import game.data.city.CityData;
   import game.data.closeNoticeData.CloseGoldNoticeData;
   import game.data.copy.CopyData;
   import game.data.copy.HeroCopyData;
   import game.data.dressRoom.FashionRoomData;
   import game.data.exitTips.ExitTipsData;
   import game.data.formation.FormationsOwnData;
   import game.data.friend.FriendData;
   import game.data.gift.CharityData;
   import game.data.gift.GiftGroupData;
   import game.data.gift.GoldPackData;
   import game.data.gift.SignData;
   import game.data.group.GroupData;
   import game.data.group.TrainingHeroGroupData;
   import game.data.guild.GuildData;
   import game.data.kitchen.KitchenData;
   import game.data.manly.ManlyData;
   import game.data.openSwitch.OpenSwitchData;
   import game.data.pet.PetDeputyData;
   import game.data.pet.PetGroupData;
   import game.data.petRoom.CopetRoomData;
   import game.data.petRoom.PetRoomData;
   import game.data.ride.RideHouseData;
   import game.data.rideDecoration.RideDecorationData;
   import game.data.seaSoul.SeaSoulData;
   import game.data.serviceChallenge.GuildChallengeData;
   import game.data.serviceChallenge.GuildDefendData;
   import game.data.serviceChallenge.PeakFightData;
   import game.data.serviceChallenge.ServiceChallengeData;
   import game.data.serviceChallenge.TeamChallengeData;
   import game.data.ship.ShipData;
   import game.data.soulTransfer.HeroSoulTransferData;
   import game.data.spirit.SpiritBookData;
   import game.data.spirit.SpiritGroupData;
   import game.data.state.ResourceHoldState;
   import game.data.state.RoomBuildGroupState;
   import game.data.state.StrengthenState;
   import game.data.state.StudyState;
   import game.data.strengthen.StrengthenData;
   import game.data.strengthen.StrengthenTransferInfo;
   import game.data.task.DayTaskData;
   import game.data.task.TaskData;
   import game.data.taskactivity.TaskActivityData;
   import game.data.tavern.TavernData;
   import game.data.tech.TechData;
   import game.data.titleList.TitleListData;
   import game.data.towerFight.TowerFightData;
   import game.data.uionSkill.UnionSkillData;
   import game.data.underGround.UnderGroundAuctionData;
   import game.data.user.UserAstrolabeData;
   import game.data.user.UserData;
   import game.data.weekCard.WeekCardData;
   import game.modules.PackPassWordLock.PackPassWordLockData;
   
   public class MainData
   {
      
      private static var _instance:MainData;
      
      private var _userData:UserData;
      
      private var _bagData:BagsData;
      
      private var _shipData:ShipData;
      
      private var _kitchenData:KitchenData;
      
      private var _guildData:GuildData;
      
      private var _groupData:GroupData;
      
      private var _taskData:TaskData;
      
      private var _openSwitchData:OpenSwitchData;
      
      private var _ownFormationsData:FormationsOwnData;
      
      private var _strengthenData:StrengthenData;
      
      private var _petGroupData:PetGroupData;
      
      private var _petDeputyData:PetDeputyData;
      
      private var _copetRoomData:CopetRoomData;
      
      private var _rideHouseData:RideHouseData;
      
      private var _tavernData:TavernData;
      
      private var _copyData:CopyData;
      
      private var _trainHeroGroup:TrainingHeroGroupData;
      
      private var _captainData:CaptainData;
      
      private var _dayTaskData:DayTaskData;
      
      private var _techData:TechData;
      
      private var _cityData:CityData;
      
      private var _friendData:FriendData;
      
      private var _strengthenCD:StrengthenState;
      
      private var _studyCD:StudyState;
      
      private var _roomBuild:RoomBuildGroupState;
      
      private var _giftData:GiftGroupData;
      
      private var _signData:SignData;
      
      private var _charityData:CharityData;
      
      private var _forgeTransferInfo:StrengthenTransferInfo;
      
      private var _goldPackData:GoldPackData;
      
      private var _heroCopyData:HeroCopyData;
      
      private var _heroSoulTransferData:HeroSoulTransferData;
      
      private var _astrolabeData:UserAstrolabeData;
      
      private var _closeGoldNoticeData:CloseGoldNoticeData;
      
      private var _serviceChallengeData:ServiceChallengeData;
      
      private var _guildChallengeData:GuildChallengeData;
      
      private var _teamChallengeData:TeamChallengeData;
      
      private var _resourceHoldState:ResourceHoldState;
      
      private var _towerFight:TowerFightData;
      
      private var _titeList:TitleListData;
      
      private var _exitTipsData:ExitTipsData;
      
      private var _fashionRoomData:FashionRoomData;
      
      private var _petRoomData:PetRoomData;
      
      private var _manlyData:ManlyData;
      
      private var _seaSoulData:SeaSoulData;
      
      private var _rideDecorationData:RideDecorationData;
      
      private var _unionSkillData:UnionSkillData;
      
      private var _PackPassWordLockData:PackPassWordLockData;
      
      private var _weekCardData:WeekCardData;
      
      private var _taskActivityData:TaskActivityData;
      
      private var _blackShopData:BlackShopData;
      
      private var _underGroundData:UnderGroundAuctionData;
      
      private var _spiritGroupData:SpiritGroupData;
      
      private var _spiritBookData:SpiritBookData;
      
      private var _peakFightData:PeakFightData;
      
      private var _guildDefendData:GuildDefendData;
      
      public function MainData(param1:Singleton)
      {
         super();
         if(!param1)
         {
            throw new Error("Singleton Error.");
         }
      }
      
      public static function getInstance() : MainData
      {
         return _instance = _instance || new MainData(new Singleton());
      }
      
      public function get userData() : UserData
      {
         return this._userData = this._userData || new UserData();
      }
      
      public function get bagData() : BagsData
      {
         return this._bagData = this._bagData || new BagsData();
      }
      
      public function get shipData() : ShipData
      {
         return this._shipData = this._shipData || new ShipData();
      }
      
      public function get kitchenData() : KitchenData
      {
         return this._kitchenData = this._kitchenData || new KitchenData();
      }
      
      public function get guildData() : GuildData
      {
         return this._guildData = this._guildData || new GuildData();
      }
      
      public function get groupData() : GroupData
      {
         return this._groupData = this._groupData || new GroupData();
      }
      
      public function get taskData() : TaskData
      {
         return this._taskData = this._taskData || new TaskData();
      }
      
      public function get openSwitchData() : OpenSwitchData
      {
         return this._openSwitchData = this._openSwitchData || new OpenSwitchData();
      }
      
      public function get ownFormationsData() : FormationsOwnData
      {
         return this._ownFormationsData = this._ownFormationsData || new FormationsOwnData();
      }
      
      public function get strengthenData() : StrengthenData
      {
         return this._strengthenData = this._strengthenData || new StrengthenData();
      }
      
      public function get petGroupData() : PetGroupData
      {
         return this._petGroupData = this._petGroupData || new PetGroupData();
      }
      
      public function get petDeputyData() : PetDeputyData
      {
         return this._petDeputyData = this._petDeputyData || new PetDeputyData();
      }
      
      public function get copetRoomData() : CopetRoomData
      {
         return this._copetRoomData = this._copetRoomData || new CopetRoomData();
      }
      
      public function get rideHouseData() : RideHouseData
      {
         return this._rideHouseData = this._rideHouseData || new RideHouseData();
      }
      
      public function get tavernData() : TavernData
      {
         return this._tavernData = this._tavernData || new TavernData();
      }
      
      public function get copyData() : CopyData
      {
         return this._copyData = this._copyData || new CopyData();
      }
      
      public function get trainHeroGroup() : TrainingHeroGroupData
      {
         return this._trainHeroGroup = this._trainHeroGroup || new TrainingHeroGroupData();
      }
      
      public function get captainData() : CaptainData
      {
         return this._captainData = this._captainData || new CaptainData();
      }
      
      public function get dayTaskData() : DayTaskData
      {
         return this._dayTaskData = this._dayTaskData || new DayTaskData();
      }
      
      public function get techData() : TechData
      {
         return this._techData = this._techData || new TechData();
      }
      
      public function get cityData() : CityData
      {
         return this._cityData = this._cityData || new CityData();
      }
      
      public function get friendData() : FriendData
      {
         return this._friendData = this._friendData || new FriendData();
      }
      
      public function get strengthenCD() : StrengthenState
      {
         return this._strengthenCD = this._strengthenCD || new StrengthenState();
      }
      
      public function get studyCD() : StudyState
      {
         return this._studyCD = this._studyCD || new StudyState();
      }
      
      public function get resourceHoldState() : ResourceHoldState
      {
         return this._resourceHoldState = this._resourceHoldState || new ResourceHoldState();
      }
      
      public function get roomBuild() : RoomBuildGroupState
      {
         return this._roomBuild = this._roomBuild || new RoomBuildGroupState();
      }
      
      public function get giftData() : GiftGroupData
      {
         return this._giftData = this._giftData || new GiftGroupData();
      }
      
      public function get signData() : SignData
      {
         return this._signData = this._signData || new SignData();
      }
      
      public function get charityData() : CharityData
      {
         return this._charityData = this._charityData || new CharityData();
      }
      
      public function get forgeTransferInfo() : StrengthenTransferInfo
      {
         return this._forgeTransferInfo = this._forgeTransferInfo || new StrengthenTransferInfo();
      }
      
      public function get goldPackData() : GoldPackData
      {
         return this._goldPackData = this._goldPackData || new GoldPackData();
      }
      
      public function get heroCopyData() : HeroCopyData
      {
         return this._heroCopyData = this._heroCopyData || new HeroCopyData();
      }
      
      public function get heroSoulTransferData() : HeroSoulTransferData
      {
         return this._heroSoulTransferData = this._heroSoulTransferData || new HeroSoulTransferData();
      }
      
      public function get astrolabeData() : UserAstrolabeData
      {
         return this._astrolabeData = this._astrolabeData || new UserAstrolabeData();
      }
      
      public function get closeGoldNoticeData() : CloseGoldNoticeData
      {
         return this._closeGoldNoticeData = this._closeGoldNoticeData || new CloseGoldNoticeData();
      }
      
      public function get serviceChallengeData() : ServiceChallengeData
      {
         return this._serviceChallengeData = this._serviceChallengeData || new ServiceChallengeData();
      }
      
      public function get guildChallengeData() : GuildChallengeData
      {
         return this._guildChallengeData = this._guildChallengeData || new GuildChallengeData();
      }
      
      public function get teamChallengeData() : TeamChallengeData
      {
         return this._teamChallengeData = this._teamChallengeData || new TeamChallengeData();
      }
      
      public function get towerFight() : TowerFightData
      {
         return this._towerFight = this._towerFight || new TowerFightData();
      }
      
      public function get titeList() : TitleListData
      {
         return this._titeList = this._titeList || new TitleListData();
      }
      
      public function get exitTipsData() : ExitTipsData
      {
         return this._exitTipsData = this._exitTipsData || new ExitTipsData();
      }
      
      public function get fashionRoomData() : FashionRoomData
      {
         return this._fashionRoomData = this._fashionRoomData || new FashionRoomData();
      }
      
      public function get petRoomData() : PetRoomData
      {
         return this._petRoomData = this._petRoomData || new PetRoomData();
      }
      
      public function get manlyData() : ManlyData
      {
         return this._manlyData = this._manlyData || new ManlyData();
      }
      
      public function get seaSoulData() : SeaSoulData
      {
         return this._seaSoulData = this._seaSoulData || new SeaSoulData();
      }
      
      public function get rideDecorationData() : RideDecorationData
      {
         return this._rideDecorationData = this._rideDecorationData || new RideDecorationData();
      }
      
      public function get unionSkillData() : UnionSkillData
      {
         return this._unionSkillData = this._unionSkillData || new UnionSkillData();
      }
      
      public function get packPassWordLockData() : PackPassWordLockData
      {
         return this._PackPassWordLockData = this._PackPassWordLockData || new PackPassWordLockData();
      }
      
      public function get weekCardData() : WeekCardData
      {
         return this._weekCardData = this._weekCardData || new WeekCardData();
      }
      
      public function get taskActivityData() : TaskActivityData
      {
         return this._taskActivityData = this._taskActivityData || new TaskActivityData();
      }
      
      public function get blackShopData() : BlackShopData
      {
         return this._blackShopData = this._blackShopData || new BlackShopData();
      }
      
      public function get underGroundData() : UnderGroundAuctionData
      {
         return this._underGroundData = this._underGroundData || new UnderGroundAuctionData();
      }
      
      public function get spiritGroupData() : SpiritGroupData
      {
         return this._spiritGroupData = this._spiritGroupData || new SpiritGroupData();
      }
      
      public function get spiritBookData() : SpiritBookData
      {
         return this._spiritBookData = this._spiritBookData || new SpiritBookData();
      }
      
      public function get peakFightData() : PeakFightData
      {
         return this._peakFightData = this._peakFightData || new PeakFightData();
      }
      
      public function get guildDefendData() : GuildDefendData
      {
         return this._guildDefendData = this._guildDefendData || new GuildDefendData();
      }
   }
}

class Singleton
{
   
   public function Singleton()
   {
      super();
   }
}
