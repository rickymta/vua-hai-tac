package game.modules.mainUI.mediator
{
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import game.Environment;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.gift.GiftData;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.data.serviceChallenge.GuildChallengeData;
   import game.data.serviceChallenge.GuildChallengeState;
   import game.data.serviceChallenge.TeamChallengeState;
   import game.data.task.enum.TaskState;
   import game.manager.LocalShowWinManager;
   import game.manager.XmlManager;
   import game.modules.CommonProxy;
   import game.modules.activity.command.ActivityCommand;
   import game.modules.activity.proxy.ActivityProxy;
   import game.modules.charity.manager.CharityManager;
   import game.modules.guide.manager.GuideManager;
   import game.modules.guide.step.Step;
   import game.modules.guide.view.GuideArrow;
   import game.modules.mainUI.command.GetIsGetPayRewardCommand;
   import game.modules.mainUI.command.HasRewardCommand;
   import game.modules.mainUI.command.ReceiveBattlePrizeCommand;
   import game.modules.mainUI.command.ReceiveBattlePrizeProxy;
   import game.modules.mainUI.command.RewardCommand;
   import game.modules.mainUI.component.GiftMC;
   import game.modules.mainUI.component.SpecialImgButton;
   import game.modules.mainUI.proxy.CompensateProxy;
   import game.modules.mainUI.view.MergeServerRedressWin;
   import game.modules.mainUI.view.SpecialButtonModule;
   import game.modules.prize.view.OpenPrizeWindow;
   import game.modules.task.model.TeamTools;
   import game.modules.taskactivity.TaskActivityManager;
   import game.modules.worldResBattle.WorldResBattleProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleManager;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.xmlParsers.activity.ActivityManager;
   import game.xmlParsers.activity.categoryActivity.TeamChallengeActi;
   import game.xmlParsers.cardActivity.CardActivityActManager;
   import game.xmlParsers.holiday.HolidayActivityManager;
   import game.xmlParsers.onLineReward.OnLineRewardManager;
   import game.xmlParsers.underGround.UnderGroundBidXmlManager;
   import mmo.Config;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.window.AlertWindow;
   import mmo.utils.GeneralUtil;
   import mmo.utils.Guid;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   import util.ModelUtilities;
   import util.StringToDate;
   import util.TextStyle;
   import util.time.TimeManager;
   
   public class SpecialButtonMediator extends PirateMediator
   {
      
      public static const NAME:String = "game.modules.mainUI.mediator.SpecialButtonMediator";
      
      private var showWorldResource:Boolean;
      
      private var showBattleAreaPrize:Boolean;
      
      private var showDaily:Boolean;
      
      private var showDailyTask:Boolean;
      
      private var showActivty:Boolean;
      
      private var showCharity:Boolean = true;
      
      private var isCharity:Boolean = true;
      
      private var isPay:Boolean;
      
      private var isAllGift:Boolean;
      
      private var isBestAllGift:Boolean;
      
      private var isGuildAllGift:Boolean;
      
      private var isCrossServerGift:Boolean;
      
      private var isReward:Boolean;
      
      private var maxW:Number;
      
      private var isShowArrow:Boolean;
      
      private var arrowDirect:int;
      
      private var tips:String;
      
      private var historyBtn:ImgButton;
      
      private var prizeWin:OpenPrizeWindow;
      
      private var _showMergeServerRedress:Boolean;
      
      private var _showPlayerRegress:Boolean;
      
      private var needLevel:int;
      
      private var isSecondShow:Boolean;
      
      private var _showGrowPlan:Boolean;
      
      private var _specialButton:SpecialButtonModule;
      
      private var growPlanShowEffected:Boolean;
      
      private var _discountPromotionsEffect:Boolean = true;
      
      private var _summerHolidayOnlineEffect:Boolean;
      
      private var _showGuildWar:Boolean;
      
      private var _depositPlanEffect:Boolean = true;
      
      private var _depositPlanReturn:Boolean;
      
      private var _depositPlanNeedLevel:int;
      
      private var _compensateProxy:CompensateProxy;
      
      private var _christmas2013ModuleEffect:Boolean = true;
      
      private var _valentinesDay2014Effect:Boolean = true;
      
      private var _underGroundBtnShowEffect:Boolean = true;
      
      private var _weekCardReturnBtn:Boolean = false;
      
      private var node:XML;
      
      private var _isFirstShow:Boolean = true;
      
      private var _isSecondFirstShow:Boolean = true;
      
      private var i:int = 0;
      
      private var infoCount:int = 8;
      
      private var prizeDic:Dictionary = new Dictionary();
      
      private var prizeDic1:Dictionary = new Dictionary();
      
      private var isTownIn:Boolean = false;
      
      private var isRewardBack:Boolean = false;
      
      private var isShowNotice:Boolean = false;
      
      private var clickCharityed:Boolean = false;
      
      private var isCompensate:Boolean = false;
      
      public function SpecialButtonMediator(param1:SpecialButtonModule)
      {
         super(NAME,param1);
         this._specialButton = param1;
         SpecialImgButton(this._specialButton.dailyTaskBtn).addEventListener(MouseEvent.CLICK,this.clickdailyTaskHandler);
         SpecialImgButton(this._specialButton.battleAreaBtn).addEventListener(MouseEvent.CLICK,this.clickBattleAreaHandler);
         SpecialImgButton(this._specialButton.activityBtn).addEventListener(MouseEvent.CLICK,this.activityHandler);
         SpecialImgButton(this._specialButton.equipmentBtn).addEventListener(MouseEvent.CLICK,this.clickEquipmentBtn_Handler);
         SpecialImgButton(this._specialButton.stoneBtn).addEventListener(MouseEvent.CLICK,this.clickStoneBtn_Handler);
         SpecialImgButton(this._specialButton.btn_receiveBattlePrize).addEventListener(MouseEvent.CLICK,this.clickBattleAreaPrize_Handler);
         SpecialImgButton(this._specialButton.btn_worldSourcebattle).addEventListener(MouseEvent.CLICK,this.clickWorldSource_Handler);
         SpecialImgButton(this._specialButton.btn_daySign).addEventListener(MouseEvent.CLICK,this.clickSign_Handler);
         SpecialImgButton(this._specialButton.btn_activitySign).addEventListener(MouseEvent.CLICK,this.clickActivitySign_Handler);
         SpecialImgButton(this._specialButton.btn_allGift).addEventListener(MouseEvent.CLICK,this.clickBtnAllGift_Handler);
         SpecialImgButton(this._specialButton.btn_guildAllGift).addEventListener(MouseEvent.CLICK,this.clickBtnAllGift_Handler1);
         SpecialImgButton(this._specialButton.btn_crossServerGift).addEventListener(MouseEvent.CLICK,this.clickBtnAllGift_Handler2);
         SpecialImgButton(this._specialButton.btn_gold_pack).addEventListener(MouseEvent.CLICK,this.clickReceiveGold_Handler);
         SpecialImgButton(this._specialButton.btn_openActive).addEventListener(MouseEvent.CLICK,this.clickOpenActivity_Handler);
         SpecialImgButton(this._specialButton.btn_chargeReturn).addEventListener(MouseEvent.CLICK,this.clickChargeReturn_Handler);
         SpecialImgButton(this._specialButton.btn_firstCharge).addEventListener(MouseEvent.CLICK,this.clickfirstCharge_Handler);
         SpecialImgButton(this._specialButton.btn_consumption).addEventListener(MouseEvent.CLICK,this.clickConsumption_Handler);
         SpecialImgButton(this._specialButton.btn_festival).addEventListener(MouseEvent.CLICK,this.clickFestival_Handler);
         SpecialImgButton(this._specialButton.btn_VipSalary).addEventListener(MouseEvent.CLICK,this.clickVipSalary_Handler);
         SpecialImgButton(this._specialButton.btn_Charity).addEventListener(MouseEvent.CLICK,this.clickCharity_Handler);
         SpecialImgButton(this._specialButton.btn_launchPrize).addEventListener(MouseEvent.CLICK,this.clickLaunchPrize_Handler);
         SpecialImgButton(this._specialButton.btn_ChunPulaunchPrize).addEventListener(MouseEvent.CLICK,this.clickChunPulLaunchPrize_Handler);
         SpecialImgButton(this._specialButton.btn_compensate).addEventListener(MouseEvent.CLICK,this.clickCompensate_compensate);
         SpecialImgButton(this._specialButton.btn_merge).addEventListener(MouseEvent.CLICK,this.clickMerge_Handler);
         SpecialImgButton(this._specialButton.btn_AllBlue).addEventListener(MouseEvent.CLICK,this.clickAllBlue_Handler);
         SpecialImgButton(this._specialButton.btn_Push).addEventListener(MouseEvent.CLICK,this.clickpushCity_Handler);
         SpecialImgButton(this._specialButton.btn_soul).addEventListener(MouseEvent.CLICK,this.clickSoul_Handler);
         SpecialImgButton(this._specialButton.btn_mergeServerRedress).addEventListener(MouseEvent.CLICK,this.clickMergeServerRedress_Handler);
         SpecialImgButton(this._specialButton.btn_dig_treasure).addEventListener(MouseEvent.CLICK,this.DigTreasureClickHandler);
         SpecialImgButton(this._specialButton.btn_lucky_lottery).addEventListener(MouseEvent.CLICK,this.LuckyLotteryClickHandler);
         SpecialImgButton(this._specialButton.btn_changeGoods).addEventListener(MouseEvent.CLICK,this.clickChangeGoods_Handler);
         SpecialImgButton(this._specialButton.btn_playerRegress).addEventListener(MouseEvent.CLICK,this.clickPlayerRegress_Handler);
         SpecialImgButton(this._specialButton.btn_playingPrize).addEventListener(MouseEvent.CLICK,this.clickPlayerRegress_Handler);
         SpecialImgButton(this._specialButton.btn_growPlan).addEventListener(MouseEvent.CLICK,this.clickGrowPlan_Handler);
         SpecialImgButton(this._specialButton.btn_mining).addEventListener(MouseEvent.CLICK,this.clickmining_Handler);
         SpecialImgButton(this._specialButton.btn_discount_promotions).addEventListener(MouseEvent.CLICK,this._discountPromotionsClickHandler);
         SpecialImgButton(this._specialButton.btn_summer_holiday_online).addEventListener(MouseEvent.CLICK,this._summerHolidayOnlineClickHandler);
         SpecialImgButton(this._specialButton.btn_deposit_plan).addEventListener(MouseEvent.CLICK,this._depositPlanClickHandler);
         SpecialImgButton(this._specialButton.btn_guildWar).addEventListener(MouseEvent.CLICK,this.clickGuildWar_Handler);
         SpecialImgButton(this._specialButton.btn_cardActivity).addEventListener(MouseEvent.CLICK,this.clickCardActivityHandler);
         SpecialImgButton(this._specialButton.bloodyBattleEnterBTN).addEventListener(MouseEvent.CLICK,this._bloodyBattleClickHandler);
         SpecialImgButton(this._specialButton.pushCopyMatch).addEventListener(MouseEvent.CLICK,this.pushCopyHandler);
         SpecialImgButton(this._specialButton.attackOnGeneralsEnterBTN).addEventListener(MouseEvent.CLICK,this._attackOnGeneralsClickHandler);
         SpecialImgButton(this._specialButton.experiencePlateBTN).addEventListener(MouseEvent.CLICK,this.onRxperiencePlateClickHandler);
         SpecialImgButton(this._specialButton.prestigePlateBTN).addEventListener(MouseEvent.CLICK,this.onPrestigePlateClickHandler);
         SpecialImgButton(this._specialButton.cardLuckyBtn).addEventListener(MouseEvent.CLICK,this.cardLuckyHandler);
         SpecialImgButton(this._specialButton.obtActivityBtn).addEventListener(MouseEvent.CLICK,this.obtActivityHandler);
         SpecialImgButton(this._specialButton.mysterySailingBtn).addEventListener(MouseEvent.CLICK,this.cruiseHandler);
         SpecialImgButton(this._specialButton.pirateTeamFightBtn).addEventListener(MouseEvent.CLICK,this.teamFightHandler);
         SpecialImgButton(this._specialButton.christmas2013EnterBTN).addEventListener(MouseEvent.CLICK,this._christmas2013ModuleClickHandler);
         SpecialImgButton(this._specialButton.newYearFireworksBtn).addEventListener(MouseEvent.CLICK,this.newYearFireworkHandler);
         SpecialImgButton(this._specialButton.randomBoxBtn).addEventListener(MouseEvent.CLICK,this.randomHandler);
         SpecialImgButton(this._specialButton.manlyEnterBTN).addEventListener(MouseEvent.CLICK,this._manlyClickHandler);
         SpecialImgButton(this._specialButton.valentinesDay2014EnterBTN).addEventListener(MouseEvent.CLICK,this._valentinesDay2014ClickHandler);
         SpecialImgButton(this._specialButton.secondRechargeBtn).addEventListener(MouseEvent.CLICK,this._secondRechargeClickHandler);
         SpecialImgButton(this._specialButton.seaSoulBtn).addEventListener(MouseEvent.CLICK,this.seaSoulHandler);
         SpecialImgButton(this._specialButton.preferenceShopBtn).addEventListener(MouseEvent.CLICK,this._preferenceShopClickHandler);
         SpecialImgButton(this._specialButton.rechargeBtn).addEventListener(MouseEvent.CLICK,this.rechargeBtnHandler);
         SpecialImgButton(this._specialButton.btn_roulette_wheel).addEventListener(MouseEvent.CLICK,this.RouletteWheelClickHandler);
         SpecialImgButton(this._specialButton.btn_wantedActBtn).addEventListener(MouseEvent.CLICK,this.wantedHandler);
         SpecialImgButton(this._specialButton.btn_happyBigWheelBtn).addEventListener(MouseEvent.CLICK,this.happyBigWheelHandler);
         SpecialImgButton(this._specialButton.btn_scratchCardBtn).addEventListener(MouseEvent.CLICK,this.scratchCardHandler);
         SpecialImgButton(this._specialButton.btn_powerballBtn).addEventListener(MouseEvent.CLICK,this.powerballHandler);
         SpecialImgButton(this._specialButton.btn_elementSysBtn).addEventListener(MouseEvent.CLICK,this.elementLevelUpHandler);
         SpecialImgButton(this._specialButton.btn_gatherWord).addEventListener(MouseEvent.CLICK,this.btn_gatherWordHandler);
         SpecialImgButton(this._specialButton.btn_weekCard).addEventListener(MouseEvent.CLICK,this.onWeekCardHandler);
         SpecialImgButton(this._specialButton.btn_TaskActivity).addEventListener(MouseEvent.CLICK,this.btn_TaskActivityHandler);
         SpecialImgButton(this._specialButton.btn_UnderGroundActivity).addEventListener(MouseEvent.CLICK,this.btn_UnderGroundHandler);
         SpecialImgButton(this._specialButton.btn_NewhappyBigWheelBtn).addEventListener(MouseEvent.CLICK,this.happyBigWheelHandler);
         SpecialImgButton(this._specialButton.btn_TwelveMountainBtn).addEventListener(MouseEvent.CLICK,this.twelveMountainHandler);
         SpecialImgButton(this._specialButton.btn_TwelvePuke).addEventListener(MouseEvent.CLICK,this.btn_TwelvePukeHandler);
         SpecialImgButton(this._specialButton.btn_bestAllGift).addEventListener(MouseEvent.CLICK,this.clickBtnBestAllGift_Handler);
         SpecialImgButton(this._specialButton.btn_RedPaperBtn).addEventListener(MouseEvent.CLICK,this.redPaperHandler);
         SpecialButtonModule(param1).showHandler = this.showHandler;
         this.prizeWin = new OpenPrizeWindow();
      }
      
      public static function parserTime(param1:String) : Array
      {
         return param1.split("-");
      }
      
      private function clickBtnBestAllGift_Handler(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.NOTICE_GET_BESTALLGIFT,this.prizeDic[this._specialButton.btn_bestAllGift]);
      }
      
      private function btn_TwelvePukeHandler(param1:MouseEvent) : void
      {
         this.openModule(ModuleName.BLACKJACKWINDOW_MOUDLE);
      }
      
      private function btn_TaskActivityHandler(param1:MouseEvent) : void
      {
         TaskActivityManager.getInstance().showEffect = false;
         if(TaskActivityManager.getInstance().currentActivity)
         {
            this._specialButton.btn_TaskActivity.hideEffect();
            this.openModule(ModuleName.TaskActivityWindow);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("obtActicity.2"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            this.reset();
         }
      }
      
      private function powerballHandler(param1:MouseEvent) : void
      {
         if(this.powerballShow())
         {
            this.openModule(ModuleName.SWEEPSTAKES_PANEL);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("teamModule.32"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
      
      private function rechargeBtnHandler(param1:MouseEvent) : void
      {
         if(!CharityManager.getInstance().canReceive())
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("charging.8"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            this.reset();
            return;
         }
         this.openModule(ModuleName.RECHARGEINCENTIVE);
      }
      
      protected function randomHandler(param1:MouseEvent) : void
      {
         this.openModule(ModuleName.RONDOM_BOX_WINDOW);
      }
      
      private function newYearFireworkHandler(param1:MouseEvent) : void
      {
         if(!this.isShowHorseFireworksBtn())
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("notice.2"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         this.openModule(ModuleName.MODULE_HORSE_FIREWORKS);
      }
      
      protected function onPrestigePlateClickHandler(param1:MouseEvent) : void
      {
         this.openModule(ModuleName.ROLL_PRESTIGE_MODULE);
      }
      
      protected function onRxperiencePlateClickHandler(param1:MouseEvent) : void
      {
         this.openModule(ModuleName.EXPERIENCE_PLATE_WINDOW);
      }
      
      private function btn_gatherWordHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = this.getAciTimeId(XmlManager.collectionWordXml);
         var _loc3_:XML = XmlManager.collectionWordXml.collection_words[_loc2_];
         this.openModule(ModuleName.GATHERWORD_ACTIVITY,_loc3_);
      }
      
      private function elementLevelUpHandler(param1:MouseEvent) : void
      {
         if(TeamTools.isMopup())
         {
            return;
         }
         if(TeamTools.checkTeamModuleOpen())
         {
            return;
         }
         GameScene.enterScene(GameScene.ELEMENT_SYSYTEM_MODULE);
      }
      
      private function seaSoulHandler(param1:MouseEvent) : void
      {
         GameScene.enterScene(GameScene.SEA_SOUL);
      }
      
      private function teamFightHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = MainData.getInstance().teamChallengeData.id;
         var _loc3_:String = TeamChallengeState.getCurWholeProgressState(_loc2_);
         if(_loc3_ == TeamChallengeState.STATE_SIGN_BETWEEN_SELECT || _loc3_ == TeamChallengeState.STATE_SELECT)
         {
            GameScene.enterScene(GameScene.TEAM_CONQUEST_WINDOW);
         }
         else if(_loc3_ == TeamChallengeState.STATE_PROMOTION)
         {
            GameScene.enterScene(GameScene.TEAM_CHALLENGE_SCENCE_WINDOW);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("notice.2"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      private function cruiseHandler(param1:MouseEvent) : void
      {
         this.hideGuide(this._specialButton.mysterySailingBtn);
         GameScene.enterScene(GameScene.MYSTERY_SAILING_MODULE);
      }
      
      private function obtActivityHandler(param1:MouseEvent) : void
      {
         var _loc2_:Array = this.isShowObtActicityBtn();
         if(!_loc2_[0])
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("notice.2"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         this.openModule(ModuleName.MODULE_OBT_ACTIVITY);
      }
      
      private function cardLuckyHandler(param1:MouseEvent) : void
      {
         if(!this.isShowCardLuckyBtn())
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("notice.2"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         this.openModule(ModuleName.MODULE_CARD_LUCKLY);
      }
      
      private function pushCopyHandler(param1:MouseEvent) : void
      {
         if(this.showPushCopy())
         {
            sendNotification(NoticeConst.HIDE_CHAT_PANEL);
            GameScene.enterScene(GameScene.MODULE_PUSHCOPY_MATCH);
            return;
         }
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("PushTowerFightTuituPan.51"),
            "textFormat":TextFormatLib.format_0xFF0000_14px
         });
      }
      
      private function _bloodyBattleClickHandler(param1:MouseEvent) : void
      {
         if(TeamTools.checkTeamModuleOpen())
         {
            return;
         }
         this.hideGuide(this._specialButton.bloodyBattleEnterBTN);
         this.openModule(ModuleName.BLOODY_BATTLE_PREPARE_TEAM_MODULE);
      }
      
      private function _manlyClickHandler(param1:MouseEvent) : void
      {
         if(TeamTools.checkTeamModuleOpen())
         {
            return;
         }
         if(PopUpCenter.containsWin(ModuleName.COPY_HOOKON_ATTACK))
         {
            facade.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.fubenguajitishi,
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         this.hideGuide(this._specialButton.manlyEnterBTN);
         GameScene.enterScene(GameScene.MANLY_MODULE);
      }
      
      private function _attackOnGeneralsClickHandler(param1:MouseEvent) : void
      {
         if(TeamTools.checkTeamModuleOpen())
         {
            return;
         }
         this.hideGuide(this._specialButton.attackOnGeneralsEnterBTN);
         GameScene.enterScene(GameScene.ATTACK_ON_GENERALS_TEAM_MODULE);
      }
      
      private function clickBtnAllGift_Handler1(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.NOTICE_GET_GUILD_ALLGIFT,this.prizeDic1[this._specialButton.btn_guildAllGift]);
      }
      
      private function clickBtnAllGift_Handler2(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.NOTICE_GET_CROSSSERVER_GIFT,this.prizeDic1[this._specialButton.btn_crossServerGift]);
      }
      
      private function clickmining_Handler(param1:MouseEvent) : void
      {
         this.hideGuide(this._specialButton.btn_mining);
         GameScene.enterScene(GameScene.MODULE_CRYSTAL);
      }
      
      private function clickGuildWar_Handler(param1:MouseEvent) : void
      {
         this.openModule(ModuleName.MODULE_ACTIVITY,"guildwar");
      }
      
      private function clickGrowPlan_Handler(param1:MouseEvent) : void
      {
         if(!this._showGrowPlan)
         {
            this._specialButton.btn_growPlan.hideEffect();
            this.growPlanShowEffected = true;
         }
         this.openModule(ModuleName.MODULE_GROWPLANWIN,ReceiveBattlePrizeProxy(facade.retrieveProxy(ReceiveBattlePrizeProxy.NAME)).growInfo);
      }
      
      private function clickPlayerRegress_Handler(param1:MouseEvent) : void
      {
         this.openModule(ModuleName.MODULE_OLEPLAYERRETURN);
      }
      
      private function clickpushCity_Handler(param1:MouseEvent) : void
      {
         if(PopUpCenter.containsWin(ModuleName.COPY_HOOKON_ATTACK))
         {
            facade.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.fubenguajitishi,
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(TeamTools.isMopup())
         {
            return;
         }
         this.hideGuide(param1.currentTarget as ImgButton);
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step43))
         {
            GameScene.enterScene(GameScene.TOWER_FIGHT_STAGE);
            sendNotification(NoticeConst.HIDE_CHAT_PANEL);
         }
      }
      
      private function clickActivitySign_Handler(param1:MouseEvent) : void
      {
         this.openModule(ModuleName.MODULE_ACTIVITY_SIGN);
      }
      
      private function clickBtnAllGift_Handler(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.NOTICE_GET_ALLGIFT,this.prizeDic[this._specialButton.btn_allGift]);
      }
      
      protected function clickChangeGoods_Handler(param1:MouseEvent) : void
      {
         this.openModule(ModuleName.ScoreChangeGoodsModule);
      }
      
      private function clickSoul_Handler(param1:MouseEvent) : void
      {
         if(PopUpCenter.containsWin(ModuleName.COPY_HOOKON_ATTACK))
         {
            facade.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.fubenguajitishi,
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(TeamTools.isMopup())
         {
            return;
         }
         GameScene.enterScene(GameScene.MODULE_SOUL);
      }
      
      private function openModule(param1:String, param2:Object = null, param3:Boolean = true) : void
      {
         var _loc4_:ModuleParams = new ModuleParams(param1);
         if(PopUpCenter.containsWin(param1))
         {
            _loc4_.action = ModuleParams.act_Close;
            _loc4_.data = param2;
            sendNotification(NoticeConst.HANDLE_MODULE,_loc4_);
         }
         else if(!ModuleManager.instance.getModule(param1) || param3)
         {
            _loc4_.action = ModuleParams.act_Open;
            _loc4_.data = param2;
            sendNotification(NoticeConst.HANDLE_MODULE,_loc4_);
         }
      }
      
      private function RouletteWheelClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         if(this.RouletteWheelIsShow())
         {
            _loc2_ = int(XmlManager.LuckyPointer.children()[0].@needlevel);
            if(MainData.getInstance().groupData.roleModle.level < _loc2_)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":StringUtil.substitute(Globalization.getString("DigTreasure.23"),_loc2_),
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
            }
            else
            {
               this.openModule(ModuleName.ROULETTE_WHEEL_MODULE);
            }
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("obtActicity.2"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            this.reset();
         }
      }
      
      private function DigTreasureClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         if(this.digTreasureIsShow())
         {
            _loc2_ = int(XmlManager.dig_active.dig_active[0].@levelLimit);
            if(MainData.getInstance().groupData.roleModle.level < _loc2_)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":StringUtil.substitute(Globalization.getString("DigTreasure.23"),_loc2_),
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
            }
            else
            {
               this.openModule(ModuleName.DIG_TREASURE_MODULE);
            }
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("obtActicity.2"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            this.reset();
         }
      }
      
      private function LuckyLotteryClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         if(this.luckyLotteryIsShow())
         {
            _loc2_ = int(XmlManager.ernie.ernie[0].@levelLimit);
            if(MainData.getInstance().groupData.roleModle.level < _loc2_)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":StringUtil.substitute(Globalization.getString("DigTreasure.23"),_loc2_),
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
            }
            else
            {
               this.openModule(ModuleName.LUCKY_LOTTERY_MODULE,null,false);
            }
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Holiday.4"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            this.reset();
         }
      }
      
      private function _valentinesDay2014ClickHandler(param1:MouseEvent) : void
      {
         if(this._valentinesDay2014IsShow())
         {
            if(this._valentinesDay2014Effect)
            {
               this._specialButton.valentinesDay2014EnterBTN.hideEffect();
            }
            this._valentinesDay2014Effect = false;
            this.openModule(ModuleName.VALENTINES_DAY_2014_MODULE);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("obtActicity.2"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            this.reset();
         }
      }
      
      private function _christmas2013ModuleClickHandler(param1:MouseEvent) : void
      {
         if(this._christmas2013ModuleIsShow())
         {
            if(this._christmas2013ModuleEffect)
            {
               this._specialButton.christmas2013EnterBTN.hideEffect();
            }
            this._christmas2013ModuleEffect = false;
            this.openModule(ModuleName.CHRISTMAS_2013_MODULE);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("obtActicity.2"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            this.reset();
         }
      }
      
      private function _discountPromotionsClickHandler(param1:MouseEvent) : void
      {
         if(this._discountPromotionsIsShow())
         {
            if(this._discountPromotionsEffect)
            {
               this._specialButton.btn_discount_promotions.hideEffect();
            }
            this._discountPromotionsEffect = false;
            this.openModule(ModuleName.DISCOUNT_PROMOTIONS_MODULE);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("obtActicity.2"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            this.reset();
         }
      }
      
      private function _summerHolidayOnlineClickHandler(param1:MouseEvent) : void
      {
         if(this._summerHolidayOnlineIsShow())
         {
            if(this._summerHolidayOnlineEffect)
            {
               this._specialButton.btn_summer_holiday_online.hideEffect();
            }
            this._summerHolidayOnlineEffect = false;
            this.openModule(ModuleName.SUMMER_HOLIDAY_ONLINE_MODULE);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("obtActicity.2"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            this.reset();
         }
      }
      
      private function _depositPlanClickHandler(param1:MouseEvent) : void
      {
         if(this._depositPlanReturn || this._depositPlanIsShow())
         {
            if(Boolean(this._depositPlanNeedLevel) && MainData.getInstance().groupData.roleModle.level < this._depositPlanNeedLevel)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":StringUtil.substitute(Globalization.getString("DigTreasure.23"),this._depositPlanNeedLevel),
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
               return;
            }
            if(this._depositPlanEffect)
            {
               this._specialButton.btn_deposit_plan.hideEffect();
            }
            this._depositPlanEffect = false;
            if(this._depositPlanReturn)
            {
               this.openModule(ModuleName.DEPOSIT_PLAN_RETURN_MODULE);
            }
            else
            {
               this.openModule(ModuleName.DEPOSIT_PLAN_MODULE);
            }
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("obtActicity.2"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            this.reset();
         }
      }
      
      private function clickMerge_Handler(param1:MouseEvent) : void
      {
         var _loc2_:XMLList = null;
         if(this.getMergeServerIsShow())
         {
            _loc2_ = XmlManager.hefu_activity.children();
            if(this._compensateProxy.mergeServerConfig)
            {
               _loc2_ = this._compensateProxy.mergeServerConfig;
            }
            this.openModule(ModuleName.MERGE_SERVER_EVENTS_MODULE,_loc2_);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Holiday.4"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            this.reset();
         }
      }
      
      private function clickMergeServerRedress_Handler(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.MERGE_SERVER_SHOW_REDRESS,false);
         this._specialButton.btn_mergeServerRedress.hideEffect();
         (facade.retrieveProxy(CompensateProxy.NAME) as CompensateProxy).getMergeServerRedress();
      }
      
      protected function clickCompensate_compensate(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.NOTICE_GET_COMPENSATE,this.prizeDic[this._specialButton.btn_compensate]);
      }
      
      private function clickCharity_Handler(param1:MouseEvent) : void
      {
         this.clickCharityed = true;
         SpecialImgButton(this._specialButton.btn_Charity).hideEffect();
         this.openModule(ModuleName.MODULE_CHARRITY);
      }
      
      private function clickVipSalary_Handler(param1:MouseEvent) : void
      {
         this.openModule(ModuleName.EVERYDAYSALARY_WINDOW);
      }
      
      private function getPrizeInfo(param1:int, param2:int) : String
      {
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc3_:XML = XmlManager.giftPrize[param1];
         var _loc4_:String = "";
         var _loc5_:int = int(_loc3_.attribute("max_prize"));
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_)
         {
            _loc7_ = int(_loc3_.attribute("type_" + (_loc6_ + 1)));
            _loc8_ = int(_loc3_.attribute("value_" + (_loc6_ + 1)));
            _loc4_ += OnLineRewardManager.getRewardInfo(param1,_loc6_ + 1,param2);
            _loc6_++;
         }
         if(_loc4_.charAt(_loc4_.length - 1) == "，")
         {
            _loc4_ = _loc4_.substring(0,_loc4_.length - 1) + "。";
         }
         return _loc4_;
      }
      
      private function clickFestival_Handler(param1:MouseEvent) : void
      {
         this.openModule(ModuleName.MODULE_HOLIDAYACTIVITY);
      }
      
      private function clickLaunchPrize_Handler(param1:MouseEvent) : void
      {
         this.openModule(ModuleName.MODULE_LAUNCH_PRIZE);
      }
      
      private function clickChunPulLaunchPrize_Handler(param1:MouseEvent) : void
      {
         this.openModule(ModuleName.MODULE_CHUNPU_LAUNCH_PRIZE);
      }
      
      private function clickConsumption_Handler(param1:MouseEvent) : void
      {
         if(this.checkConsumptionShow())
         {
            this.openModule(ModuleName.CONSUMPTION_TOTAL_MODULE);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Holiday.4"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            this.reset();
         }
      }
      
      private function scratchCardHandler(param1:MouseEvent) : void
      {
         if(this._scratchCardIsShow())
         {
            this.openModule(ModuleName.MODULE_SCRATCHCARD);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Holiday.4"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            this.reset();
         }
      }
      
      private function wantedHandler(param1:MouseEvent) : void
      {
         if(this._wantedActIsShow())
         {
            this.openModule(ModuleName.WANTED_RANK_WIN_MODULE);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Holiday.4"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            this.reset();
         }
      }
      
      private function twelveMountainHandler(param1:MouseEvent) : void
      {
         this.openModule(ModuleName.PEAKEDNESS_BOX_MODULE);
      }
      
      private function happyBigWheelHandler(param1:MouseEvent) : void
      {
         if(this.happyBigWheelActIsShow())
         {
            if(this.getHappyBigWheelActivityType())
            {
               this.openModule(ModuleName.NEW_HAPPY_BIGWHEEL_MODULE);
            }
            else
            {
               this.openModule(ModuleName.HAPPY_BIGWHEEL_MODULE);
            }
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Holiday.4"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
         this.reset();
      }
      
      private function getHappyBigWheelActivityType() : Boolean
      {
         var _loc3_:XML = null;
         var _loc5_:Boolean = false;
         var _loc6_:int = 0;
         var _loc7_:String = null;
         var _loc8_:String = null;
         var _loc9_:String = null;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc15_:int = 0;
         var _loc1_:Boolean = false;
         var _loc2_:XMLList = XmlManager.HappyBigWheel.children();
         var _loc4_:* = int(_loc2_.length() - 1);
         while(_loc4_ > -1)
         {
            _loc3_ = _loc2_[_loc4_];
            _loc6_ = int(_loc3_.@id);
            _loc7_ = _loc3_.@showtime;
            _loc8_ = _loc3_.@starttime;
            _loc9_ = _loc3_.@endtime;
            _loc10_ = ModelUtilities.timeArrayToNumber(String(Environment.loadingParams.openDateTime).split(TextStyle.CHAR_HYPHEN));
            _loc11_ = ModelUtilities.timeStringToNumber(_loc7_);
            if(_loc10_ <= _loc11_)
            {
               _loc5_ = true;
            }
            if(_loc5_)
            {
               _loc12_ = ModelUtilities.timeStringToNumber(_loc8_);
               _loc13_ = ModelUtilities.timeStringToNumber(_loc9_);
               _loc14_ = TimeManager.getInstance().getTime();
               if(_loc14_ > _loc12_ && _loc14_ <= _loc13_)
               {
                  _loc15_ = int(_loc3_.attribute("activityType"));
                  if(_loc15_ == 1)
                  {
                     _loc1_ = true;
                  }
                  break;
               }
            }
            _loc4_--;
         }
         return _loc1_;
      }
      
      private function _preferenceShopClickHandler(param1:MouseEvent) : void
      {
         this.openModule(ModuleName.PREFERENCE_SHOP_MODULE);
      }
      
      private function _secondRechargeClickHandler(param1:MouseEvent) : void
      {
         this.openModule(ModuleName.SECOND_RECHARGE_MODULE);
         this._isSecondFirstShow = false;
      }
      
      private function clickfirstCharge_Handler(param1:MouseEvent) : void
      {
         this.openModule(ModuleName.module_FirstRecharge);
      }
      
      private function clickOpenActivity_Handler(param1:MouseEvent) : void
      {
         if(PopUpCenter.containsWin(OpenPrizeWindow.NAME))
         {
            PopUpCenter.removePopUp(OpenPrizeWindow.NAME);
         }
         else
         {
            PopUpCenter.addPopUp(OpenPrizeWindow.NAME,this.prizeWin,true);
         }
      }
      
      private function clickChargeReturn_Handler(param1:MouseEvent) : void
      {
         this.openModule(ModuleName.RECHARGE_MODULE);
      }
      
      private function clickReceiveGold_Handler(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.CS_REWARD_GETREWARDGOLD);
      }
      
      private function clickdailyTaskHandler(param1:MouseEvent) : void
      {
         this.openModule(ModuleName.module_dayTaskWin);
      }
      
      private function clickCardActivityHandler(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.MODULE_CARD_ACTIVITY,ModuleParams.act_Open,null,true,true));
      }
      
      private function clickSign_Handler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         this.openModule(ModuleName.MODULE_SIGNINFO);
      }
      
      private function showHandler() : void
      {
         if(ReceiveBattlePrizeProxy(facade.retrieveProxy(ReceiveBattlePrizeProxy.NAME)).getPlayerPrizeInfo() == null)
         {
            sendNotification(NoticeConst.CS_REWARD_ISREGRESSPLAYER);
         }
         if(ReceiveBattlePrizeProxy(facade.retrieveProxy(ReceiveBattlePrizeProxy.NAME)).growInfo == null)
         {
            sendNotification(NoticeConst.CS_GROWPLAN_GETINFO);
         }
         this.maxW = Core.stgW - 470;
         this.reset();
         checkDataAvialable(this.checkOver);
      }
      
      private function checkOver() : void
      {
         var _loc2_:String = null;
         var _loc1_:Dictionary = MainData.getInstance().giftData.giftList;
         MainData.getInstance().giftData.bindSetter("changeGift",this.changeGiftHandler);
         MainData.getInstance().signData.bindSetter("canSign",this.changeSignDataHandler);
         MainData.getInstance().signData.bindSetter("runing",this.changeSignDataHandler);
         MainData.getInstance().goldPackData.bindSetter("step",this.changeGoldPackDataHandler);
         GuideManager.getInstance().getRunningGuide(Step.SPECIAL,viewComponent);
         if(this._isFirstShow)
         {
            sendNotification(NoticeConst.CS_ISGETPAYREWARD);
         }
         if(!facade.hasProxy(ActivityProxy.NAME))
         {
            facade.registerProxy(new ActivityProxy());
         }
         if(this._isSecondFirstShow)
         {
            sendNotification(NoticeConst.CS_IS_SHOW_SECRECHARGE);
         }
         if(CommonProxy(facade.retrieveProxy(CommonProxy.NAME)).guildWarData == null)
         {
            if(MainData.getInstance().guildChallengeData.id > 1 && Boolean(MainData.getInstance().userData.guild_id))
            {
               sendNotification(NoticeConst.CS_GUILDSERVICEWAR_GETGUILDWARINFO,MainData.getInstance().userData.guild_id);
            }
            else
            {
               _loc2_ = GuildChallengeState.getCurWholeProgressState(1);
               if(_loc2_ != GuildChallengeState.STATE_UNSTART && Boolean(MainData.getInstance().userData.guild_id))
               {
                  sendNotification(NoticeConst.CS_GUILDSERVICEWAR_GETGUILDWARINFO,MainData.getInstance().userData.guild_id);
               }
            }
         }
      }
      
      private function changeIsPlayerHandler(param1:Object) : void
      {
         this._showGuildWar = this.showGuildWar();
      }
      
      private function changeGoldPackDataHandler(param1:Object) : void
      {
         this.countInfoNum();
      }
      
      private function clickTestHandler(param1:MouseEvent) : void
      {
         if(this.i == 0)
         {
            this.showButton(OpenSwitchEnum.step48);
         }
         else if(this.i == 1)
         {
            this.showButton(OpenSwitchEnum.step19);
         }
         else if(this.i == 2)
         {
            this.showButton(OpenSwitchEnum.step26);
         }
         else if(this.i == 3)
         {
            this.showButton(OpenSwitchEnum.step27);
         }
         else if(this.i == 4)
         {
            this.showButton(OpenSwitchEnum.step21);
         }
         else if(this.i == 5)
         {
            sendNotification(OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step22));
         }
         else if(this.i == 6)
         {
            this.showButton(OpenSwitchEnum.step61);
         }
         ++this.i;
      }
      
      private function changeSignDataHandler(param1:Object) : void
      {
         if(MainData.getInstance().signData.runing)
         {
            this.showDaily = MainData.getInstance().signData.canSign;
         }
         else
         {
            this.showDaily = false;
         }
         this.countInfoNum();
      }
      
      private function changeGiftHandler(param1:Object) : void
      {
         this.resetGifts();
      }
      
      private function clickWorldSource_Handler(param1:MouseEvent) : void
      {
         this.hideGuide(param1.currentTarget as ImgButton);
         this.openModule(ModuleName.module_worldResBattleRoundList);
      }
      
      private function clickBattleAreaPrize_Handler(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.CS_RECEIVEBATTLE_PRIZE);
      }
      
      private function clickStoneBtn_Handler(param1:MouseEvent) : void
      {
         this.hideGuide(param1.currentTarget as ImgButton);
         GameScene.enterScene(GameScene.TREASURE);
      }
      
      private function redPaperHandler(param1:MouseEvent) : void
      {
         if(this._redPaperSendAcitivityShow())
         {
            this.openModule(ModuleName.REDPAPER_SEND_MODULE);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("teamModule.32"),
               "textFormat":TextFormatLib.red_12px
            });
            this.reset();
         }
      }
      
      private function clickEquipmentBtn_Handler(param1:MouseEvent) : void
      {
         this.hideGuide(param1.currentTarget as ImgButton);
         GameScene.enterScene(GameScene.MAKEEQUIPMENT);
      }
      
      private function clickBattleAreaHandler(param1:MouseEvent) : void
      {
         this.hideGuide(param1.currentTarget as ImgButton);
         sendNotification(NoticeConst.AUTOWAY_CLEAR);
         GameScene.enterScene(GameScene.GAMEARENA);
      }
      
      private function clickAllBlue_Handler(param1:MouseEvent) : void
      {
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step43))
         {
            GameScene.enterScene(GameScene.ALLBLUE);
         }
      }
      
      private function btn_UnderGroundHandler(param1:MouseEvent) : void
      {
         this._underGroundBtnShowEffect = false;
         if(UnderGroundBidXmlManager.instance.isInActivie())
         {
            this.openModule(ModuleName.UNDER_GROUND_MODULE);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("notice.2"),
               "textFormat":TextFormatLib.format_0xFF0000_12px,
               "offsetX":100,
               "offsetY":-90
            });
         }
         this.reset();
      }
      
      private function onWeekCardHandler(param1:MouseEvent) : void
      {
         if(this.weekCardIsShow())
         {
            this.openModule(ModuleName.WEEK_CARD_MODULE);
         }
      }
      
      private function getShowButtons() : Array
      {
         var _loc9_:ReceiveBattlePrizeProxy = null;
         var _loc10_:Array = null;
         var _loc11_:Array = null;
         var _loc12_:int = 0;
         var _loc13_:int = 0;
         var _loc14_:int = 0;
         var _loc15_:String = null;
         var _loc16_:Array = null;
         var _loc1_:Array = [];
         var _loc2_:Array = [];
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step19))
         {
            _loc1_.push(this._specialButton.battleAreaBtn);
            _loc2_.push(false);
         }
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step26))
         {
            _loc1_.push(this._specialButton.equipmentBtn);
            _loc2_.push(false);
         }
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step27))
         {
            _loc1_.push(this._specialButton.stoneBtn);
            _loc2_.push(false);
         }
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step28))
         {
            _loc1_.push(this._specialButton.dailyTaskBtn);
            _loc2_.push(this.showDailyTask);
         }
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step42))
         {
            _loc1_.push(this._specialButton.btn_soul);
            _loc2_.push(false);
         }
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step43))
         {
            _loc1_.push(this._specialButton.btn_AllBlue);
            _loc2_.push(false);
         }
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step44))
         {
            _loc1_.push(this._specialButton.btn_Push);
            _loc2_.push(false);
         }
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step21))
         {
            _loc1_.push(this._specialButton.activityBtn);
            _loc2_.push(this.showActivty);
         }
         if(this.showBattleAreaPrize)
         {
            _loc1_.push(this._specialButton.btn_receiveBattlePrize);
            _loc2_.push(this.showBattleAreaPrize);
         }
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step22))
         {
            _loc1_.push(this._specialButton.btn_worldSourcebattle);
            _loc2_.push(this.showWorldResource);
         }
         if(this.checkChangeGoods())
         {
            _loc1_.push(this._specialButton.btn_changeGoods);
            _loc2_.push(false);
         }
         if(this.checkConsumptionShow())
         {
            _loc1_.push(this._specialButton.btn_consumption);
            _loc2_.push(false);
         }
         if(this.isAllGift)
         {
            _loc1_.push(this._specialButton.btn_allGift);
            _loc2_.push(false);
         }
         if(this.isBestAllGift)
         {
            _loc1_.push(this._specialButton.btn_bestAllGift);
            _loc2_.push(false);
         }
         if(this.isGuildAllGift)
         {
            _loc1_.push(this._specialButton.btn_guildAllGift);
            _loc2_.push(false);
         }
         if(this.isCrossServerGift)
         {
            _loc1_.push(this._specialButton.btn_crossServerGift);
            _loc2_.push(false);
         }
         _loc1_.push(this._specialButton.btn_daySign);
         _loc2_.push(this.showDaily);
         if(this.checkActivitySign())
         {
            _loc1_.push(this._specialButton.btn_activitySign);
            _loc2_.push(false);
         }
         _loc1_.push(this._specialButton.sp_package);
         _loc2_.push(false);
         if(MainData.getInstance().goldPackData.available && MainData.getInstance().goldPackData.getGoldCanReceive())
         {
            _loc1_.push(this._specialButton.btn_gold_pack);
            _loc2_.push(true);
         }
         var _loc3_:Boolean = MainData.getInstance().userData.vip <= 0 || MainData.getInstance().charityData.isReceived;
         var _loc4_:Boolean = MainData.getInstance().charityData.isPrestigeReceived;
         var _loc5_:Boolean = MainData.getInstance().userData.isWantedReceived;
         if(!(_loc3_ && _loc4_ && _loc5_))
         {
            _loc1_.push(this._specialButton.btn_VipSalary);
            _loc2_.push(false);
         }
         if(!this.isOpenActiveOver(3) && this.specialDeal())
         {
            _loc1_.push(this._specialButton.btn_openActive);
            _loc2_.push(false);
         }
         if(!this.isChargeOver(7) && Environment.loadingParams.reward != 0)
         {
            _loc1_.push(this._specialButton.btn_chargeReturn);
            _loc2_.push(false);
         }
         if(!this.isReward && (!this.isChargeOver(14,"userCreateTime") || this.isPay) && Environment.loadingParams.reward != 0)
         {
            _loc1_.push(this._specialButton.btn_firstCharge);
            _loc2_.push(false);
         }
         if(HolidayActivityManager.getInstance().isActive() > 0)
         {
            _loc1_.push(this._specialButton.btn_festival);
            _loc2_.push(false);
         }
         if(!this.isChargeOver(30,"updateTime"))
         {
            _loc1_.push(this._specialButton.btn_Charity);
            _loc2_.push(!this.clickCharityed);
         }
         var _loc6_:String = Environment.loadingParams.clientDownLoad;
         if(_loc6_ != "" && _loc6_ != null)
         {
            if(MainData.getInstance().userData.opclient_reward == 0)
            {
               _loc1_.push(this._specialButton.btn_launchPrize);
               if(Environment.loadingParams.opclient == 1)
               {
                  _loc2_.push(true);
               }
               else
               {
                  _loc2_.push(false);
               }
            }
         }
         if(this.isCompensate)
         {
            _loc1_.push(this._specialButton.btn_compensate);
            _loc2_.push(true);
         }
         if(this._compensateProxy.mergeServerConfig)
         {
            if(this.getMergeServerIsShow())
            {
               _loc1_.push(this._specialButton.btn_merge);
               _loc2_.push(false);
            }
         }
         else if(this._compensateProxy.mergeServerInit)
         {
            this._compensateProxy.getMergerServerTimes();
         }
         if(this._showMergeServerRedress)
         {
            _loc1_.push(this._specialButton.btn_mergeServerRedress);
            _loc2_.push(true);
         }
         if(this.digTreasureIsShow())
         {
            _loc1_.push(this._specialButton.btn_dig_treasure);
            _loc2_.push(false);
         }
         if(this.luckyLotteryIsShow())
         {
            _loc1_.push(this._specialButton.btn_lucky_lottery);
            _loc2_.push(false);
         }
         if(this.showPlayerRegressBtn())
         {
            _loc9_ = facade.retrieveProxy(ReceiveBattlePrizeProxy.NAME) as ReceiveBattlePrizeProxy;
            if(_loc9_)
            {
               if(_loc9_.isReturnPlayer())
               {
                  _loc1_.push(this._specialButton.btn_playerRegress);
               }
               else
               {
                  _loc1_.push(this._specialButton.btn_playingPrize);
               }
               _loc2_.push(false);
            }
         }
         var _loc7_:Array = this.showGrowPlan();
         if(_loc7_[0])
         {
            _loc1_.push(this._specialButton.btn_growPlan);
            _loc2_.push(_loc7_[1]);
         }
         if(this._discountPromotionsIsShow())
         {
            _loc1_.push(this._specialButton.btn_discount_promotions);
            _loc2_.push(this._discountPromotionsEffect);
         }
         if(this._summerHolidayOnlineIsShow())
         {
            _loc1_.push(this._specialButton.btn_summer_holiday_online);
            _loc2_.push(this._summerHolidayOnlineEffect);
            if(this._compensateProxy.holidaysInfoNo)
            {
               this._compensateProxy.getHolidaysInfo();
            }
         }
         if(this._depositPlanReturn || this._depositPlanIsShow())
         {
            _loc1_.push(this._specialButton.btn_deposit_plan);
            _loc2_.push(this._depositPlanEffect);
         }
         else if(this._compensateProxy.depositPlanInit)
         {
            this._compensateProxy.getDepositPlanInfo();
         }
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step48))
         {
            _loc1_.push(this._specialButton.btn_mining);
            _loc2_.push(false);
         }
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step21) && this._showGuildWar)
         {
            _loc1_.push(this._specialButton.btn_guildWar);
            _loc2_.push(false);
         }
         if(CardActivityActManager.getInstance().isActive() > 0)
         {
            if(MainData.getInstance().groupData.available && MainData.getInstance().groupData.roleModle.level >= CardActivityActManager.getInstance().getOpenLevel())
            {
               _loc1_.push(this._specialButton.btn_cardActivity);
               _loc2_.push(false);
            }
         }
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step50))
         {
            _loc1_.push(this._specialButton.bloodyBattleEnterBTN);
            _loc2_.push(false);
         }
         if(this.showPushCopy())
         {
            if(this.node.@serverId == "")
            {
               if(MainData.getInstance().groupData.available && MainData.getInstance().groupData.roleModle.level > this.needLevel)
               {
                  _loc1_.push(this._specialButton.pushCopyMatch);
                  _loc2_.push(false);
               }
            }
            else
            {
               _loc10_ = String(this.node.@serverId).split(",");
               _loc11_ = MainData.getInstance().userData.all_servers;
               _loc12_ = 0;
               while(_loc12_ < _loc10_.length)
               {
                  _loc13_ = int(_loc10_[_loc12_]);
                  if(_loc11_.indexOf(_loc13_) != -1)
                  {
                     if(MainData.getInstance().groupData.available && MainData.getInstance().groupData.roleModle.level > this.needLevel)
                     {
                        _loc1_.push(this._specialButton.pushCopyMatch);
                        _loc2_.push(false);
                     }
                     break;
                  }
                  _loc12_++;
               }
            }
         }
         if(this.isShowCardLuckyBtn())
         {
            _loc1_.push(this._specialButton.cardLuckyBtn);
            _loc2_.push(false);
         }
         var _loc8_:Array = this.isShowObtActicityBtn();
         if(Boolean(_loc8_[0]) && MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step5))
         {
            _loc1_.push(this._specialButton.obtActivityBtn);
            _loc2_.push(_loc8_[1]);
         }
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step52))
         {
            _loc1_.push(this._specialButton.attackOnGeneralsEnterBTN);
            _loc2_.push(false);
         }
         if(this.checkExperiencePlate())
         {
            _loc1_.push(this._specialButton.experiencePlateBTN);
            _loc2_.push(false);
         }
         if(this.checkPrestigePlate())
         {
            _loc1_.push(this._specialButton.prestigePlateBTN);
            _loc2_.push(false);
         }
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step53))
         {
            _loc1_.push(this._specialButton.mysterySailingBtn);
            _loc2_.push(false);
         }
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step21))
         {
            _loc14_ = MainData.getInstance().teamChallengeData.id;
            _loc15_ = TeamChallengeState.getCurWholeProgressState(_loc14_);
            _loc16_ = [TeamChallengeState.STATE_SIGN_BETWEEN_SELECT,TeamChallengeState.STATE_SELECT,TeamChallengeState.STATE_PROMOTION];
            if(_loc16_.indexOf(_loc15_) != -1)
            {
               _loc1_.push(this._specialButton.pirateTeamFightBtn);
               _loc2_.push(false);
            }
         }
         if(this._christmas2013ModuleIsShow())
         {
            _loc1_.push(this._specialButton.christmas2013EnterBTN);
            _loc2_.push(this._christmas2013ModuleEffect);
         }
         if(this.isShowHorseFireworksBtn())
         {
            _loc1_.push(this._specialButton.newYearFireworksBtn);
            _loc2_.push(false);
         }
         if(this.checkRondomBoxBtn())
         {
            _loc1_.push(this._specialButton.randomBoxBtn);
            _loc2_.push(false);
         }
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step54))
         {
            _loc1_.push(this._specialButton.manlyEnterBTN);
            _loc2_.push(false);
         }
         if(this._valentinesDay2014IsShow())
         {
            _loc1_.push(this._specialButton.valentinesDay2014EnterBTN);
            _loc2_.push(this._valentinesDay2014Effect);
         }
         if(this._secondRechargeIsShow() && !this.isSecondShow)
         {
            _loc1_.push(this._specialButton.secondRechargeBtn);
            _loc2_.push(false);
         }
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step56))
         {
            _loc1_.push(this._specialButton.seaSoulBtn);
            _loc2_.push(false);
         }
         if(CharityManager.getInstance().canReceive())
         {
            if(CharityManager.getInstance().canReceiveList().length != MainData.getInstance().charityData.receivedAward.length && this.isCharity)
            {
               _loc1_.push(this._specialButton.rechargeBtn);
               _loc2_.push(this.showCharity);
            }
         }
         if(this.RouletteWheelIsShow())
         {
            _loc1_.push(this._specialButton.btn_roulette_wheel);
            _loc2_.push(false);
         }
         if(this._preferenceShopIsShow())
         {
            _loc1_.push(this._specialButton.preferenceShopBtn);
            _loc2_.push(false);
         }
         if(this._wantedActIsShow())
         {
            _loc1_.push(this._specialButton.btn_wantedActBtn);
            _loc2_.push(false);
         }
         if(this.happyBigWheelActIsShow())
         {
            if(this.getHappyBigWheelActivityType())
            {
               _loc1_.push(this._specialButton.btn_NewhappyBigWheelBtn);
               _loc2_.push(false);
            }
            else
            {
               _loc1_.push(this._specialButton.btn_happyBigWheelBtn);
               _loc2_.push(false);
            }
         }
         if(this._scratchCardIsShow())
         {
            _loc1_.push(this._specialButton.btn_scratchCardBtn);
            _loc2_.push(false);
         }
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step61))
         {
            _loc1_.push(this._specialButton.btn_elementSysBtn);
            _loc2_.push(false);
         }
         if(this.isShowGather())
         {
            _loc1_.push(this._specialButton.btn_gatherWord);
            _loc2_.push(false);
         }
         if(TaskActivityManager.getInstance().currentActivity)
         {
            _loc1_.push(this._specialButton.btn_TaskActivity);
            if(TaskActivityManager.getInstance().showEffect)
            {
               _loc2_.push(true);
            }
            else
            {
               _loc2_.push(false);
            }
         }
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step62))
         {
            _loc1_.push(this._specialButton.btn_TwelveMountainBtn);
            _loc2_.push(false);
         }
         if(this.powerballShow())
         {
            _loc1_.push(this._specialButton.btn_powerballBtn);
            _loc2_.push(false);
         }
         if(this.weekCardIsShow())
         {
            _loc1_.push(this._specialButton.btn_weekCard);
            _loc2_.push(false);
         }
         if(this.balckJackShow())
         {
            _loc1_.push(this._specialButton.btn_TwelvePuke);
            _loc2_.push(false);
         }
         if(this._redPaperSendAcitivityShow())
         {
            _loc1_.push(this._specialButton.btn_RedPaperBtn);
            _loc2_.push(false);
         }
         if(MainData.getInstance().underGroundData.available && MainData.getInstance().underGroundData.hasTeamIdB)
         {
            if(UnderGroundBidXmlManager.instance.isInActivie())
            {
               if(MainData.getInstance().groupData.available && MainData.getInstance().groupData.roleModle.level >= UnderGroundBidXmlManager.instance.needLevel)
               {
                  _loc1_.push(this._specialButton.btn_UnderGroundActivity);
                  if(this._underGroundBtnShowEffect)
                  {
                     _loc2_.push(true);
                     UnderGroundBidXmlManager.instance.startCountTime();
                  }
                  else
                  {
                     _loc2_.push(false);
                  }
               }
            }
         }
         return [_loc1_,_loc2_];
      }
      
      private function checkRondomBoxBtn() : Boolean
      {
         var xml:XML = null;
         var d1:Date = null;
         var d2:Date = null;
         var now:Number = NaN;
         var arr:Array = null;
         var openDt:Date = null;
         var needOpentime:Date = null;
         xml = XmlManager.chrismasWelfare.chrismasWelfare.(@type == 4)[0];
         if(!Config.clientDebug)
         {
            if(!Environment.loadingParams.hasOwnProperty("openDateTime"))
            {
               return false;
            }
            arr = Environment.loadingParams.openDateTime.toString().split("-");
            openDt = new Date(arr[0],arr[1] - 1,arr[2],arr[3],arr[4],arr[5]);
            needOpentime = GeneralUtil.parseDate(xml.@showtime);
            if(openDt.getTime() >= needOpentime.getTime())
            {
               return false;
            }
         }
         d1 = GeneralUtil.parseDate(xml.@opentime);
         d2 = GeneralUtil.parseDate(xml.@endtime);
         now = TimeManager.getInstance().getTime();
         return d1.getTime() < now && now < d2.getTime();
      }
      
      private function isShowHorseFireworksBtn() : Boolean
      {
         var xml:XML = null;
         var showTime:Number = NaN;
         var openTime:Number = NaN;
         var isShowTime:Boolean = false;
         var startTime:Number = NaN;
         var endTime:Number = NaN;
         var curTime:Number = NaN;
         xml = XmlManager.getXml("chrismasWelfare").children().(@type == 3)[0];
         showTime = StringToDate.parseTimeStrToDate(xml.@showtime).time;
         openTime = StringToDate.transferOpenTimeToDate().time;
         isShowTime = openTime <= showTime;
         if(isShowTime)
         {
            startTime = StringToDate.parseTimeStrToDate(xml.@opentime).time;
            endTime = StringToDate.parseTimeStrToDate(xml.@endtime).time;
            curTime = TimeManager.getInstance().getTime();
            if(startTime < curTime && curTime < endTime)
            {
               return true;
            }
         }
         return false;
      }
      
      private function _redPaperSendAcitivityShow() : Boolean
      {
         var _loc2_:XML = null;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc9_:* = 0;
         var _loc10_:int = 0;
         var _loc1_:XMLList = XmlManager.redpaperXml.children();
         var _loc3_:Number = ModelUtilities.timeArrayToNumber(String(Environment.loadingParams.openDateTime).split("-"));
         var _loc7_:Number = TimeManager.getInstance().getTime();
         var _loc8_:Date = new Date();
         _loc9_ = int(_loc1_.length() - 1);
         while(_loc9_ > -1)
         {
            _loc2_ = _loc1_[_loc9_];
            _loc4_ = ModelUtilities.timeStringToNumber(String(_loc2_.@show_time));
            if(_loc3_ <= _loc4_)
            {
               _loc5_ = ModelUtilities.timeStringToNumber(String(_loc2_.@start_time));
               _loc6_ = ModelUtilities.timeStringToNumber(String(_loc2_.@end_time));
               if(_loc7_ > _loc5_ && _loc7_ < _loc6_)
               {
                  if(MainData.getInstance().userData.available)
                  {
                     MainData.getInstance().userData.redPaperOpenEndTimeStr = String(_loc2_.@redpaper_time);
                  }
                  return true;
               }
            }
            _loc9_--;
         }
         return false;
      }
      
      private function isShowObtActicityBtn() : Array
      {
         var _loc5_:XML = null;
         var _loc6_:Number = NaN;
         var _loc7_:Array = null;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc1_:XML = XmlManager.getXml("obtActivity");
         var _loc2_:Number = TimeManager.getInstance().getTime();
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = false;
         for each(_loc5_ in _loc1_.children())
         {
            if(_loc3_ && _loc4_)
            {
               break;
            }
            _loc6_ = StringToDate.parseTimeStrToDate(String(_loc5_.@disappearTime)).time;
            if(!_loc3_ && _loc2_ < _loc6_)
            {
               _loc3_ = true;
            }
            _loc7_ = String(_loc5_.@starEnd).split(",");
            _loc8_ = StringToDate.parseTimeStrToDate(_loc7_[0]).time;
            _loc9_ = StringToDate.parseTimeStrToDate(_loc7_[1]).time;
            if(!_loc4_ && _loc8_ < _loc2_ && _loc2_ < _loc9_)
            {
               _loc4_ = true;
            }
         }
         return [_loc3_,_loc4_];
      }
      
      private function isShowCardLuckyBtn() : Boolean
      {
         if(!Environment.loadingParams.hasOwnProperty("openDateTime"))
         {
            return false;
         }
         var _loc1_:XML = ActivityManager.getCurCardLuckyXML();
         if(!_loc1_)
         {
            return false;
         }
         var _loc2_:Array = Environment.loadingParams.openDateTime.toString().split("-");
         var _loc3_:Date = new Date(_loc2_[0],_loc2_[1] - 1,_loc2_[2],_loc2_[3],_loc2_[4],_loc2_[5]);
         var _loc4_:Date = StringToDate.parseTimeStrToDate(String(_loc1_.@openNeedTime));
         return _loc3_ <= _loc4_;
      }
      
      private function showPushCopy() : Boolean
      {
         var _loc1_:Array = null;
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Number = TimeManager.getInstance().getTime();
         var _loc6_:XMLList = XmlManager.getXml("tuitu").children();
         var _loc7_:* = int(_loc6_.length() - 1);
         while(_loc7_ > -1)
         {
            this.node = _loc6_[_loc7_];
            _loc1_ = String(this.node.@time).split(",");
            this.needLevel = this.node.@needLv;
            _loc3_ = ModelUtilities.timeStringToNumber(_loc1_[1]);
            _loc2_ = ModelUtilities.timeStringToNumber(_loc1_[0]);
            _loc4_ = ModelUtilities.timeStringToNumber(_loc1_[2]);
            if(_loc5_ >= _loc2_ && _loc5_ <= _loc4_)
            {
               break;
            }
            _loc7_--;
         }
         if(_loc5_ >= _loc2_ && _loc5_ <= _loc4_)
         {
            return true;
         }
         return false;
      }
      
      private function showGuildWar() : Boolean
      {
         var _loc5_:Boolean = false;
         var _loc1_:XML = XmlManager.getXml("guildConquest").children()[0];
         var _loc2_:GuildChallengeData = MainData.getInstance().guildChallengeData;
         var _loc3_:CommonProxy = CommonProxy(facade.retrieveProxy(CommonProxy.NAME));
         var _loc4_:String = GuildChallengeState.getCurWholeProgressState(_loc2_.id);
         if(_loc4_ != GuildChallengeState.STATE_OVER && _loc4_ != GuildChallengeState.STATE_UNSTART)
         {
            _loc5_ = Boolean(_loc2_.is_player);
            if((_loc5_) && _loc4_ == GuildChallengeState.STATE_SELECT && _loc3_.guildWarData.lose_times < int(_loc1_.@last_loseNum))
            {
               return true;
            }
            _loc4_ = GuildChallengeState.getPromoteProcessState(_loc2_.id);
            if(_loc5_ && _loc3_.guildWarData.final_rank >= int(_loc4_))
            {
               return true;
            }
            return false;
         }
         return false;
      }
      
      private function showGrowPlan() : Array
      {
         var _loc6_:Date = null;
         var _loc8_:Date = null;
         var _loc10_:ReceiveBattlePrizeProxy = null;
         var _loc11_:Array = null;
         var _loc12_:Object = null;
         var _loc1_:XML = XmlManager.getXml("growReward").children()[0];
         if(this._showGrowPlan)
         {
            _loc10_ = ReceiveBattlePrizeProxy(facade.retrieveProxy(ReceiveBattlePrizeProxy.NAME));
            _loc11_ = String(_loc1_.@levelGetDold).split(",");
            _loc12_ = _loc10_.growInfo.prized;
            return [_loc12_.length < _loc11_.length,_loc10_.canRecieveGrowPlaneReward(_loc11_)];
         }
         if(!Environment.loadingParams.hasOwnProperty("openDateTime"))
         {
            return [false,false];
         }
         if(!MainData.getInstance().groupData.roleModle)
         {
            return [false,false];
         }
         var _loc2_:Array = Environment.loadingParams.openDateTime.toString().split("-");
         var _loc3_:int = int(Config.SERVERIDS.length);
         var _loc4_:Boolean = false;
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_)
         {
            if(Environment.loadingParams.serverID.toString() == Config.SERVERIDS[_loc5_])
            {
               _loc4_ = true;
               break;
            }
            _loc5_++;
         }
         if(_loc4_)
         {
            _loc6_ = StringToDate.parseTimeStrToDate(String(_loc1_.@special_updateTime));
         }
         else
         {
            _loc6_ = StringToDate.parseTimeStrToDate(String(_loc1_.@common_updateTime));
         }
         var _loc7_:Date = new Date(_loc2_[0],_loc2_[1] - 1,_loc2_[2],_loc2_[3],_loc2_[4],_loc2_[5]);
         if(_loc7_.time < _loc6_.time)
         {
            _loc8_ = _loc6_;
         }
         else
         {
            _loc8_ = _loc7_;
         }
         var _loc9_:Boolean = _loc8_.time <= TimeManager.getInstance().getTime();
         _loc8_.date += 30;
         _loc9_ &&= _loc8_.time > TimeManager.getInstance().getTime();
         _loc9_ = (_loc9_) && MainData.getInstance().groupData.roleModle.level <= int(_loc1_.@openLevelSign);
         return [_loc9_,!this.growPlanShowEffected];
      }
      
      private function showPlayerRegressBtn() : Boolean
      {
         if(!Environment.loadingParams.hasOwnProperty("openDateTime"))
         {
            return false;
         }
         var _loc1_:XML = XmlManager.getXml("oldPlayerReturn");
         var _loc2_:Date = StringToDate.parseTimeStrToDate(String(_loc1_.children()[0].@openTime));
         var _loc3_:Date = StringToDate.parseTimeStrToDate(String(_loc1_.children()[0].@overTime));
         var _loc4_:Date = StringToDate.parseTimeStrToDate(String(_loc1_.children()[0].openServiceTime));
         var _loc5_:Array = Environment.loadingParams.openDateTime.toString().split("-");
         var _loc6_:Date = new Date(_loc5_[0],_loc5_[1] - 1,_loc5_[2],_loc5_[3],_loc5_[4],_loc5_[5]);
         var _loc7_:Number = TimeManager.getInstance().getTime();
         var _loc8_:Boolean = _loc2_.time < _loc7_ < _loc3_.time;
         return this._showPlayerRegress && _loc8_ && _loc6_.time >= _loc4_.time;
      }
      
      private function checkActivitySign() : Boolean
      {
         var _loc1_:XML = XmlManager.getXml("festival_reward").children()[0];
         var _loc2_:Number = StringToDate.parseTimeStrToDate(_loc1_.@start_time).time;
         var _loc3_:Number = StringToDate.parseTimeStrToDate(_loc1_.@end_time).time;
         var _loc4_:Number = TimeManager.getInstance().getTime();
         if(_loc4_ >= _loc2_ && _loc4_ < _loc3_)
         {
            return true;
         }
         return false;
      }
      
      private function checkChangeGoods() : Boolean
      {
         if(!Environment.loadingParams.hasOwnProperty("openDateTime"))
         {
            return false;
         }
         var _loc1_:Array = Environment.loadingParams.openDateTime.toString().split("-");
         var _loc2_:Date = new Date(_loc1_[0],_loc1_[1] - 1,_loc1_[2],_loc1_[3],_loc1_[4],_loc1_[5]);
         var _loc3_:Date = GeneralUtil.parseDate(XmlManager.jieri_shop.children()[0].@needOpentime);
         if(_loc2_.getTime() >= _loc3_.getTime())
         {
            return false;
         }
         var _loc4_:Date = GeneralUtil.parseDate(XmlManager.jieri_shop.children()[0].@startTime);
         var _loc5_:Date = GeneralUtil.parseDate(XmlManager.jieri_shop.children()[0].@endTime);
         var _loc6_:Number = TimeManager.getInstance().getTime();
         return _loc4_.getTime() < _loc6_ && _loc6_ < _loc5_.getTime();
      }
      
      private function checkExperiencePlate() : Boolean
      {
         var _loc5_:Array = null;
         var _loc6_:Date = null;
         var _loc7_:Date = null;
         var _loc1_:XML = XmlManager.roulette.children()[0];
         if(!Config.clientDebug)
         {
            if(!Environment.loadingParams.hasOwnProperty("openDateTime"))
            {
               return false;
            }
            _loc5_ = Environment.loadingParams.openDateTime.toString().split("-");
            _loc6_ = new Date(_loc5_[0],_loc5_[1] - 1,_loc5_[2],_loc5_[3],_loc5_[4],_loc5_[5]);
            _loc7_ = GeneralUtil.parseDate(_loc1_.@openNeedTime);
            if(_loc6_.getTime() >= _loc7_.getTime())
            {
               return false;
            }
         }
         var _loc2_:Date = GeneralUtil.parseDate(_loc1_.@startTime);
         var _loc3_:Date = GeneralUtil.parseDate(_loc1_.@closeTime);
         var _loc4_:Number = TimeManager.getInstance().getTime();
         return _loc2_.getTime() < _loc4_ && _loc4_ < _loc3_.getTime();
      }
      
      private function checkPrestigePlate() : Boolean
      {
         var _loc5_:Array = null;
         var _loc6_:Date = null;
         var _loc7_:Date = null;
         var _loc1_:XML = XmlManager.prestigeRoulette.children()[0];
         if(!Config.clientDebug)
         {
            if(!Environment.loadingParams.hasOwnProperty("openDateTime"))
            {
               return false;
            }
            _loc5_ = Environment.loadingParams.openDateTime.toString().split("-");
            _loc6_ = new Date(_loc5_[0],_loc5_[1] - 1,_loc5_[2],_loc5_[3],_loc5_[4],_loc5_[5]);
            _loc7_ = GeneralUtil.parseDate(_loc1_.@openNeedTime);
            if(_loc6_.getTime() >= _loc7_.getTime())
            {
               return false;
            }
         }
         var _loc2_:Date = GeneralUtil.parseDate(_loc1_.@startTime);
         var _loc3_:Date = GeneralUtil.parseDate(_loc1_.@closeTime);
         var _loc4_:Number = TimeManager.getInstance().getTime();
         return _loc2_.getTime() < _loc4_ && _loc4_ < _loc3_.getTime();
      }
      
      private function specialDeal() : Boolean
      {
         if(!Environment.loadingParams.hasOwnProperty("openPrize"))
         {
            return true;
         }
         var _loc1_:Array = Environment.loadingParams.openPrize.toString().split("-");
         var _loc2_:Array = Environment.loadingParams.openDateTime.toString().split("-");
         if(_loc2_[0] != _loc1_[0])
         {
            return true;
         }
         if(_loc2_[1] > _loc1_[1])
         {
            return true;
         }
         var _loc3_:int = TimeManager.getInstance().getDate();
         if(_loc2_[2] < _loc1_[2])
         {
            return false;
         }
         return true;
      }
      
      private function luckyLotteryIsShow() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc3_:Boolean = false;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc2_:XML = XmlManager.ernie.ernie[0];
         var _loc4_:Number = ModelUtilities.timeArrayToNumber(String(Environment.loadingParams.openDateTime).split("-"));
         var _loc5_:Number = ModelUtilities.timeStringToNumber(String(_loc2_.@needOpentime));
         if(_loc4_ <= _loc5_)
         {
            _loc3_ = true;
         }
         if(_loc3_)
         {
            _loc6_ = ModelUtilities.timeStringToNumber(String(_loc2_.@beginTime));
            _loc7_ = ModelUtilities.timeStringToNumber(String(_loc2_.@endTime));
            _loc8_ = TimeManager.getInstance().getTime();
            if(_loc8_ > _loc6_ && _loc8_ < _loc7_)
            {
               _loc1_ = true;
            }
         }
         return _loc1_;
      }
      
      private function _depositPlanIsShow() : Boolean
      {
         var _loc2_:XML = null;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc8_:* = 0;
         var _loc1_:XMLList = XmlManager.layIn.children();
         var _loc3_:Number = ModelUtilities.timeArrayToNumber(String(Environment.loadingParams.openDateTime).split("-"));
         var _loc7_:Number = TimeManager.getInstance().getTime();
         _loc8_ = int(_loc1_.length() - 1);
         while(_loc8_ > -1)
         {
            _loc2_ = _loc1_[_loc8_];
            _loc4_ = ModelUtilities.timeStringToNumber(String(_loc2_.@needOpenTime));
            if(_loc3_ <= _loc4_)
            {
               _loc5_ = ModelUtilities.timeStringToNumber(String(_loc2_.@startTime));
               _loc6_ = ModelUtilities.timeStringToNumber(String(_loc2_.@closeTime));
               if(_loc7_ > _loc5_ && _loc7_ < _loc6_)
               {
                  this._depositPlanNeedLevel = int(_loc2_.@levelLimit);
                  return true;
               }
            }
            _loc8_--;
         }
         return false;
      }
      
      private function _valentinesDay2014IsShow() : Boolean
      {
         var _loc2_:XML = null;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc8_:* = 0;
         var _loc1_:XMLList = XmlManager.chrismasWelfare.children();
         var _loc3_:Number = ModelUtilities.timeArrayToNumber(String(Environment.loadingParams.openDateTime).split("-"));
         var _loc7_:Number = TimeManager.getInstance().getTime();
         _loc8_ = int(_loc1_.length() - 1);
         while(_loc8_ > -1)
         {
            _loc2_ = _loc1_[_loc8_];
            if(int(_loc2_.@type) == 5)
            {
               _loc4_ = ModelUtilities.timeStringToNumber(String(_loc2_.@showtime));
               if(_loc3_ <= _loc4_)
               {
                  _loc5_ = ModelUtilities.timeStringToNumber(String(_loc2_.@opentime));
                  _loc6_ = ModelUtilities.timeStringToNumber(String(_loc2_.@endtime));
                  if(_loc7_ > _loc5_ && _loc7_ < _loc6_)
                  {
                     return true;
                  }
               }
            }
            _loc8_--;
         }
         return false;
      }
      
      private function _christmas2013ModuleIsShow() : Boolean
      {
         var _loc2_:XML = null;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc8_:* = 0;
         var _loc1_:XMLList = XmlManager.chrismasWelfare.children();
         var _loc3_:Number = ModelUtilities.timeArrayToNumber(String(Environment.loadingParams.openDateTime).split("-"));
         var _loc7_:Number = TimeManager.getInstance().getTime();
         _loc8_ = int(_loc1_.length() - 1);
         while(_loc8_ > -1)
         {
            _loc2_ = _loc1_[_loc8_];
            if(int(_loc2_.@type) < 3)
            {
               _loc4_ = ModelUtilities.timeStringToNumber(String(_loc2_.@showtime));
               if(_loc3_ <= _loc4_)
               {
                  _loc5_ = ModelUtilities.timeStringToNumber(String(_loc2_.@opentime));
                  _loc6_ = ModelUtilities.timeStringToNumber(String(_loc2_.@endtime));
                  if(_loc7_ > _loc5_ && _loc7_ < _loc6_)
                  {
                     return true;
                  }
               }
            }
            _loc8_--;
         }
         return false;
      }
      
      private function _discountPromotionsIsShow() : Boolean
      {
         var _loc2_:XML = null;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc8_:* = 0;
         var _loc1_:XMLList = XmlManager.discount_activity.children();
         var _loc3_:Number = ModelUtilities.timeArrayToNumber(String(Environment.loadingParams.openDateTime).split("-"));
         var _loc7_:Number = TimeManager.getInstance().getTime();
         _loc8_ = int(_loc1_.length() - 1);
         while(_loc8_ > -1)
         {
            _loc2_ = _loc1_[_loc8_];
            _loc4_ = ModelUtilities.timeStringToNumber(String(_loc2_.@serverTime));
            if(_loc3_ <= _loc4_)
            {
               _loc5_ = ModelUtilities.timeStringToNumber(String(_loc2_.@startTime));
               _loc6_ = ModelUtilities.timeStringToNumber(String(_loc2_.@closeTime));
               if(_loc7_ > _loc5_ && _loc7_ < _loc6_)
               {
                  return true;
               }
            }
            _loc8_--;
         }
         return false;
      }
      
      private function _summerHolidayOnlineIsShow() : Boolean
      {
         var _loc2_:XML = null;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc10_:Vector.<int> = null;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc13_:* = 0;
         var _loc14_:* = 0;
         var _loc1_:XMLList = XmlManager.summer_online_prize.children();
         var _loc3_:Number = ModelUtilities.timeArrayToNumber(String(Environment.loadingParams.openDateTime).split("-"));
         var _loc7_:Number = TimeManager.getInstance().getTime();
         var _loc8_:Date = new Date();
         var _loc9_:int = int(TimeManager.getInstance().getDay());
         _loc13_ = int(_loc1_.length() - 1);
         while(_loc13_ > -1)
         {
            _loc2_ = _loc1_[_loc13_];
            _loc4_ = ModelUtilities.timeStringToNumber(String(_loc2_.@needOpenTime));
            if(_loc3_ <= _loc4_)
            {
               _loc5_ = ModelUtilities.timeStringToNumber(String(_loc2_.@startTime));
               _loc6_ = ModelUtilities.timeStringToNumber(String(_loc2_.@closeTime));
               if(_loc7_ > _loc5_ && _loc7_ < _loc6_)
               {
                  _loc10_ = Vector.<int>(String(_loc2_.@weekdays).split("|"));
                  _loc14_ = int(_loc10_.length - 1);
                  while(_loc14_ > -1)
                  {
                     _loc11_ = _loc10_[_loc14_];
                     if(_loc11_ == 7)
                     {
                        _loc11_ = 0;
                     }
                     _loc12_ = _loc11_ + 1;
                     if(_loc12_ == 7)
                     {
                        _loc12_ = 0;
                     }
                     _loc8_.setTime(_loc7_);
                     _loc8_.setHours(4,0,0,0);
                     if(_loc9_ == _loc11_ && _loc8_.time < _loc7_ || _loc9_ == _loc12_ && _loc8_.time > _loc7_)
                     {
                        return true;
                     }
                     _loc14_--;
                  }
               }
            }
            _loc13_--;
         }
         return false;
      }
      
      public function isShowGather() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc5_:Boolean = false;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc2_:int = this.getAciTimeId(XmlManager.collectionWordXml);
         var _loc3_:XML = XmlManager.collectionWordXml.collection_words[_loc2_];
         var _loc4_:int = int(_loc3_.@Level);
         if(MainData.getInstance().groupData.available && MainData.getInstance().groupData.roleModle.level >= _loc4_)
         {
            _loc6_ = ModelUtilities.timeArrayToNumber(String(Environment.loadingParams.openDateTime).split(TextStyle.CHAR_HYPHEN));
            _loc7_ = ModelUtilities.timeStringToNumber(String(_loc3_.@showtime));
            if(_loc6_ <= _loc7_)
            {
               _loc5_ = true;
            }
            if(_loc5_)
            {
               _loc8_ = ModelUtilities.timeStringToNumber(String(_loc3_.@opentime));
               _loc9_ = ModelUtilities.timeStringToNumber(String(_loc3_.@endtime));
               _loc10_ = TimeManager.getInstance().getTime();
               if(_loc10_ > _loc8_ && _loc10_ < _loc9_)
               {
                  _loc1_ = true;
               }
            }
         }
         else
         {
            _loc1_ = false;
         }
         return _loc1_;
      }
      
      public function balckJackShow() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc4_:Boolean = false;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc2_:XML = XmlManager.twentyone_lucky.twentyone_lucky[0];
         var _loc3_:int = int(_loc2_.@levelLimit);
         if(MainData.getInstance().groupData.available && MainData.getInstance().groupData.roleModle.level >= _loc3_)
         {
            _loc5_ = ModelUtilities.timeArrayToNumber(String(Environment.loadingParams.openDateTime).split(TextStyle.CHAR_HYPHEN));
            _loc6_ = ModelUtilities.timeStringToNumber(String(_loc2_.@showTime));
            if(_loc5_ <= _loc6_)
            {
               _loc4_ = true;
            }
            if(_loc4_)
            {
               _loc7_ = ModelUtilities.timeStringToNumber(String(_loc2_.@startTime));
               _loc8_ = ModelUtilities.timeStringToNumber(String(_loc2_.@endTime));
               _loc9_ = TimeManager.getInstance().getTime();
               if(_loc9_ > _loc7_ && _loc9_ < _loc8_)
               {
                  _loc1_ = true;
               }
            }
         }
         else
         {
            _loc1_ = false;
         }
         return _loc1_;
      }
      
      public function powerballShow() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc5_:Boolean = false;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc2_:int = this.getAciTimeId(XmlManager.powerballXml);
         var _loc3_:XML = XmlManager.powerballXml.guaguale[_loc2_];
         var _loc4_:int = int(_loc3_.@levelLimit);
         if(MainData.getInstance().groupData.available && MainData.getInstance().groupData.roleModle.level >= _loc4_)
         {
            _loc6_ = ModelUtilities.timeArrayToNumber(String(Environment.loadingParams.openDateTime).split(TextStyle.CHAR_HYPHEN));
            _loc7_ = ModelUtilities.timeStringToNumber(String(_loc3_.@showtime));
            if(_loc6_ <= _loc7_)
            {
               _loc5_ = true;
            }
            if(_loc5_)
            {
               _loc8_ = ModelUtilities.timeStringToNumber(String(_loc3_.@opentime));
               _loc9_ = ModelUtilities.timeStringToNumber(String(_loc3_.@endtime));
               _loc10_ = TimeManager.getInstance().getTime();
               if(_loc10_ > _loc8_ && _loc10_ < _loc9_)
               {
                  _loc1_ = true;
               }
            }
         }
         else
         {
            _loc1_ = false;
         }
         return _loc1_;
      }
      
      private function _scratchCardIsShow() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc5_:Boolean = false;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc2_:int = this.getAciTimeId(XmlManager.ScratchXml);
         var _loc3_:XML = XmlManager.ScratchXml.Scratch[_loc2_];
         var _loc4_:int = int(_loc3_.@levelLimit);
         if(MainData.getInstance().groupData.available && MainData.getInstance().groupData.roleModle.level >= _loc4_)
         {
            _loc6_ = ModelUtilities.timeArrayToNumber(String(Environment.loadingParams.openDateTime).split(TextStyle.CHAR_HYPHEN));
            _loc7_ = ModelUtilities.timeStringToNumber(String(_loc3_.@showtime));
            if(_loc6_ <= _loc7_)
            {
               _loc5_ = true;
            }
            if(_loc5_)
            {
               _loc8_ = ModelUtilities.timeStringToNumber(String(_loc3_.@opentime));
               _loc9_ = ModelUtilities.timeStringToNumber(String(_loc3_.@endtime));
               _loc10_ = TimeManager.getInstance().getTime();
               if(_loc10_ > _loc8_ && _loc10_ < _loc9_)
               {
                  _loc1_ = true;
               }
            }
         }
         else
         {
            _loc1_ = false;
         }
         return _loc1_;
      }
      
      private function _wantedActIsShow() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc4_:Boolean = false;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc2_:int = this.getAciTimeId(XmlManager.wantedActXml);
         var _loc3_:XML = XmlManager.wantedActXml.bounty[_loc2_];
         var _loc5_:Number = ModelUtilities.timeArrayToNumber(String(Environment.loadingParams.openDateTime).split(TextStyle.CHAR_HYPHEN));
         var _loc6_:Number = ModelUtilities.timeStringToNumber(String(_loc3_.@showtime));
         if(_loc5_ <= _loc6_)
         {
            _loc4_ = true;
         }
         if(_loc4_)
         {
            _loc7_ = ModelUtilities.timeStringToNumber(String(_loc3_.@opentime));
            _loc8_ = ModelUtilities.timeStringToNumber(String(_loc3_.@endtime));
            _loc8_ = _loc8_ + Number(_loc3_.@displaytime) * 1000;
            _loc9_ = TimeManager.getInstance().getTime();
            if(_loc9_ > _loc7_ && _loc9_ < _loc8_)
            {
               _loc1_ = true;
            }
         }
         return _loc1_;
      }
      
      private function happyBigWheelActIsShow() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc3_:XMLList = null;
         var _loc4_:XML = null;
         var _loc5_:* = 0;
         var _loc6_:Boolean = false;
         var _loc7_:int = 0;
         var _loc8_:String = null;
         var _loc9_:String = null;
         var _loc10_:String = null;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc15_:Number = NaN;
         var _loc2_:int = int(XmlManager.HappyBigWheel.children()[0].attribute("needlevel"));
         if(MainData.getInstance().groupData.available && MainData.getInstance().groupData.roleModle.level >= _loc2_)
         {
            _loc3_ = XmlManager.HappyBigWheel.children();
            _loc5_ = int(_loc3_.length() - 1);
            while(_loc5_ > -1)
            {
               _loc4_ = _loc3_[_loc5_];
               _loc7_ = int(_loc4_.@id);
               _loc8_ = _loc4_.@showtime;
               _loc9_ = _loc4_.@starttime;
               _loc10_ = _loc4_.@endtime;
               _loc11_ = ModelUtilities.timeArrayToNumber(String(Environment.loadingParams.openDateTime).split(TextStyle.CHAR_HYPHEN));
               _loc12_ = ModelUtilities.timeStringToNumber(_loc8_);
               if(_loc11_ <= _loc12_)
               {
                  _loc6_ = true;
               }
               if(_loc6_)
               {
                  _loc13_ = ModelUtilities.timeStringToNumber(_loc9_);
                  _loc14_ = ModelUtilities.timeStringToNumber(_loc10_);
                  _loc15_ = TimeManager.getInstance().getTime();
                  if(_loc15_ > _loc13_ && _loc15_ <= _loc14_)
                  {
                     _loc1_ = true;
                     break;
                  }
               }
               _loc5_--;
            }
         }
         return _loc1_;
      }
      
      public function getAciTimeId(param1:XML) : int
      {
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc2_:int = param1.children().length();
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc5_ = ModelUtilities.timeStringToNumber(String(param1.children()[_loc4_].@opentime));
            _loc6_ = ModelUtilities.timeStringToNumber(String(param1.children()[_loc4_].@endtime));
            _loc7_ = TimeManager.getInstance().getTime();
            if(_loc7_ > _loc5_ && _loc7_ < _loc6_)
            {
               _loc3_ = _loc4_;
               break;
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      private function _preferenceShopIsShow() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc3_:Boolean = false;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc2_:XML = XmlManager.preferenceShopXML.tehuishop[0];
         var _loc4_:Number = ModelUtilities.timeArrayToNumber(String(Environment.loadingParams.openDateTime).split(TextStyle.CHAR_HYPHEN));
         var _loc5_:Number = ModelUtilities.timeStringToNumber(String(_loc2_.@showtime));
         if(_loc4_ <= _loc5_)
         {
            _loc3_ = true;
         }
         if(_loc3_)
         {
            _loc6_ = ModelUtilities.timeStringToNumber(String(_loc2_.@starttime));
            _loc7_ = ModelUtilities.timeStringToNumber(String(_loc2_.@endtime));
            _loc8_ = TimeManager.getInstance().getTime();
            if(_loc8_ > _loc6_ && _loc8_ < _loc7_)
            {
               _loc1_ = true;
            }
         }
         return _loc1_;
      }
      
      private function _secondRechargeIsShow() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc3_:Boolean = false;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc2_:XML = XmlManager.secondRechargeXML.payAgainreward[0];
         var _loc4_:Number = ModelUtilities.timeArrayToNumber(String(Environment.loadingParams.openDateTime).split(TextStyle.CHAR_HYPHEN));
         var _loc5_:Number = ModelUtilities.timeStringToNumber(String(_loc2_.@showtime));
         if(_loc4_ <= _loc5_)
         {
            _loc3_ = true;
         }
         if(_loc3_)
         {
            _loc6_ = ModelUtilities.timeStringToNumber(String(_loc2_.@starttime));
            _loc7_ = ModelUtilities.timeStringToNumber(String(_loc2_.@endtime));
            _loc8_ = TimeManager.getInstance().getTime();
            if(_loc8_ > _loc6_ && _loc8_ < _loc7_)
            {
               _loc1_ = true;
            }
         }
         return _loc1_;
      }
      
      private function RouletteWheelIsShow() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc3_:Boolean = false;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc2_:XML = XmlManager.LuckyPointer.children()[0];
         var _loc4_:Number = ModelUtilities.timeArrayToNumber(String(Environment.loadingParams.openDateTime).split(TextStyle.CHAR_HYPHEN));
         var _loc5_:Number = ModelUtilities.timeStringToNumber(String(_loc2_.@showtime));
         if(_loc4_ <= _loc5_)
         {
            _loc3_ = true;
         }
         if(_loc3_)
         {
            _loc6_ = ModelUtilities.timeStringToNumber(String(_loc2_.@starttime));
            _loc7_ = ModelUtilities.timeStringToNumber(String(_loc2_.@endtime));
            _loc8_ = TimeManager.getInstance().getTime();
            if(_loc8_ > _loc6_ && _loc8_ < _loc7_)
            {
               _loc1_ = true;
            }
         }
         return _loc1_;
      }
      
      private function digTreasureIsShow() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc3_:Boolean = false;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc2_:XML = XmlManager.dig_active.dig_active[0];
         var _loc4_:Number = ModelUtilities.timeArrayToNumber(String(Environment.loadingParams.openDateTime).split(TextStyle.CHAR_HYPHEN));
         var _loc5_:Number = ModelUtilities.timeArrayToNumber(String(_loc2_.@openSeverTimeMax).split(TextStyle.CHAR_HYPHEN));
         if(_loc4_ <= _loc5_)
         {
            _loc3_ = true;
         }
         if(_loc3_)
         {
            _loc6_ = ModelUtilities.timeArrayToNumber(String(_loc2_.@openTime).split(TextStyle.CHAR_HYPHEN));
            _loc7_ = ModelUtilities.timeArrayToNumber(String(_loc2_.@endTime).split(TextStyle.CHAR_HYPHEN));
            _loc8_ = TimeManager.getInstance().getTime();
            if(_loc8_ > _loc6_ && _loc8_ < _loc7_)
            {
               _loc1_ = true;
            }
         }
         return _loc1_;
      }
      
      private function weekCardOpenServerTime() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc3_:XML = null;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc9_:* = 0;
         var _loc2_:XMLList = XmlManager.weekCardXml.children();
         var _loc4_:Number = ModelUtilities.timeArrayToNumber(String(Environment.loadingParams.openDateTime).split("-"));
         var _loc8_:Number = TimeManager.getInstance().getTime();
         var _loc10_:Boolean = false;
         _loc9_ = int(_loc2_.length() - 1);
         while(_loc9_ > -1)
         {
            _loc3_ = _loc2_[_loc9_];
            _loc5_ = ModelUtilities.timeStringToNumber(String(_loc3_.@showtime));
            _loc6_ = ModelUtilities.timeStringToNumber(String(_loc3_.@starttime));
            _loc7_ = ModelUtilities.timeStringToNumber(String(_loc3_.@endtime));
            if(_loc8_ > _loc6_ && _loc8_ < _loc7_)
            {
               _loc10_ = true;
               if(_loc4_ <= _loc5_)
               {
                  _loc1_ = true;
                  break;
               }
               _loc1_ = false;
               break;
            }
            _loc9_--;
         }
         if(!_loc10_)
         {
            _loc1_ = true;
         }
         return _loc1_;
      }
      
      private function weekCardIsShow() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:XMLList = null;
         var _loc3_:XML = null;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:* = 0;
         if(MainData.getInstance().weekCardData.available && MainData.getInstance().weekCardData.leftDays > 0)
         {
            _loc1_ = true;
         }
         else
         {
            _loc2_ = XmlManager.weekCardXml.children();
            _loc4_ = ModelUtilities.timeArrayToNumber(String(Environment.loadingParams.openDateTime).split("-"));
            _loc8_ = TimeManager.getInstance().getTime();
            _loc9_ = int(_loc2_.length() - 1);
            while(_loc9_ > -1)
            {
               _loc3_ = _loc2_[_loc9_];
               _loc5_ = ModelUtilities.timeStringToNumber(String(_loc3_.@showtime));
               if(_loc4_ <= _loc5_)
               {
                  _loc6_ = ModelUtilities.timeStringToNumber(String(_loc3_.@starttime));
                  _loc7_ = ModelUtilities.timeStringToNumber(String(_loc3_.@endtime));
                  if(_loc8_ > _loc6_ && _loc8_ < _loc7_)
                  {
                     _loc1_ = true;
                     break;
                  }
               }
               _loc9_--;
            }
         }
         return _loc1_;
      }
      
      private function getMergeServerIsShow() : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc5_:Object = null;
         var _loc7_:String = null;
         var _loc8_:Array = null;
         var _loc9_:Date = null;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc1_:XMLList = XmlManager.hefu_activity.children();
         if(this._compensateProxy.mergeServerConfig)
         {
            _loc1_ = this._compensateProxy.mergeServerConfig;
         }
         var _loc3_:int = _loc1_.length();
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         while(_loc6_ < _loc3_)
         {
            _loc5_ = _loc1_[_loc6_];
            if(int(_loc5_.@time) > _loc4_)
            {
               _loc4_ = int(_loc5_.@time);
            }
            _loc6_++;
         }
         if(Environment.loadingParams.mergeServerTime)
         {
            _loc7_ = Environment.loadingParams.mergeServerTime;
            _loc8_ = _loc7_.split("-");
            --_loc8_[1];
            _loc9_ = new Date(Number(_loc8_[0]),Number(_loc8_[1]),Number(_loc8_[2]),Number(_loc8_[3]),Number(_loc8_[4]),Number(_loc8_[5]));
            _loc10_ = _loc9_.getTime();
            _loc11_ = _loc10_ + _loc4_ * 86400000;
         }
         var _loc12_:Number = TimeManager.getInstance().getTime();
         if(_loc12_ > _loc10_ && _loc12_ < _loc11_)
         {
            _loc2_ = true;
         }
         return _loc2_;
      }
      
      private function isOpenActiveOver(param1:int) : Boolean
      {
         if(!Environment.loadingParams.hasOwnProperty("openDateTime"))
         {
            return true;
         }
         var _loc2_:Number = TimeManager.getInstance().getTime();
         var _loc3_:Array = Environment.loadingParams.openDateTime.toString().split("-");
         var _loc4_:Date = new Date(_loc3_[0],_loc3_[1] - 1,_loc3_[2],_loc3_[3],_loc3_[4],_loc3_[5]);
         _loc4_.hours += param1 * 24;
         if(_loc2_ < _loc4_.time)
         {
            return false;
         }
         return true;
      }
      
      private function checkConsumptionShow() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:Array = null;
         var _loc3_:Date = null;
         var _loc4_:Number = NaN;
         var _loc5_:Array = null;
         var _loc6_:Date = null;
         var _loc7_:Number = NaN;
         var _loc10_:Array = null;
         var _loc11_:Date = null;
         var _loc12_:Number = NaN;
         var _loc13_:Array = null;
         var _loc14_:Date = null;
         var _loc15_:Number = NaN;
         var _loc16_:XML = null;
         var _loc17_:int = 0;
         var _loc8_:XMLList = XmlManager.xiaofei_leiji_xml.xiaofei_leiji;
         var _loc9_:int = _loc8_.length();
         var _loc18_:Number = TimeManager.getInstance().getTime();
         _loc17_ = 0;
         while(_loc17_ < _loc9_)
         {
            _loc16_ = _loc8_[_loc17_];
            _loc10_ = String(_loc16_.@beginTime).split("-");
            --_loc10_[1];
            _loc11_ = new Date(Number(_loc10_[0]),Number(_loc10_[1]),Number(_loc10_[2]),Number(_loc10_[3]),Number(_loc10_[4]),Number(_loc10_[5]));
            _loc12_ = _loc11_.getTime();
            _loc13_ = String(_loc16_.@endTime).split("-");
            --_loc13_[1];
            _loc14_ = new Date(Number(_loc13_[0]),Number(_loc13_[1]),Number(_loc13_[2]),Number(_loc13_[3]),Number(_loc13_[4]),Number(_loc13_[5]));
            _loc15_ = _loc14_.getTime();
            if(_loc18_ >= _loc12_ && _loc18_ <= _loc15_)
            {
               _loc2_ = String(_loc16_.@needOpentime).split("-");
               break;
            }
            _loc17_++;
         }
         if(Boolean(_loc2_) && Boolean(Environment.loadingParams.openDateTime))
         {
            --_loc2_[1];
            _loc3_ = new Date(Number(_loc2_[0]),Number(_loc2_[1]),Number(_loc2_[2]),Number(_loc2_[3]),Number(_loc2_[4]),Number(_loc2_[5]));
            _loc4_ = _loc3_.getTime();
            _loc5_ = String(Environment.loadingParams.openDateTime).split("-");
            --_loc5_[1];
            _loc6_ = new Date(Number(_loc5_[0]),Number(_loc5_[1]),Number(_loc5_[2]),Number(_loc5_[3]),Number(_loc5_[4]),Number(_loc5_[5]));
            _loc7_ = _loc6_.getTime();
            if(_loc7_ <= _loc4_)
            {
               _loc1_ = true;
            }
         }
         return _loc1_;
      }
      
      private function isChargeOver(param1:int, param2:String = "openDateTime") : Boolean
      {
         var _loc3_:Date = null;
         var _loc6_:Array = null;
         var _loc7_:Date = null;
         var _loc4_:Number = TimeManager.getInstance().getTime();
         var _loc5_:Array = Environment.loadingParams.hasOwnProperty("openDateTime") ? Environment.loadingParams.openDateTime.toString().split("-") : null;
         switch(param2)
         {
            case "openDateTime":
               if(!Environment.loadingParams.hasOwnProperty("openDateTime"))
               {
                  return true;
               }
               _loc3_ = new Date(_loc5_[0],_loc5_[1] - 1,_loc5_[2],0,0,0);
               break;
            case "userCreateTime":
               _loc3_ = new Date(MainData.getInstance().userData.create_time * 1000);
               TimeManager.setDateTimezoneOffset(_loc3_);
               break;
            case "updateTime":
               if(!Environment.loadingParams.hasOwnProperty("openDateTime"))
               {
                  return true;
               }
               _loc3_ = new Date(_loc5_[0],_loc5_[1] - 1,_loc5_[2],_loc5_[3],_loc5_[4],_loc5_[5]);
               if(Config.serverID == "game002" || Config.serverID == "game003")
               {
                  _loc6_ = String(XmlManager.getXml("charging_reward").children().@special_updateTime).split("|");
               }
               else if(Config.serverID)
               {
                  _loc6_ = String(XmlManager.getXml("charging_reward").children().@common_updateTime).split("|");
               }
               if(_loc6_ != null)
               {
                  _loc7_ = new Date(_loc6_[0],_loc6_[1] - 1,_loc6_[2],_loc6_[3],_loc6_[4],_loc6_[5]);
                  if(_loc7_.time >= _loc3_.time)
                  {
                     _loc3_ = _loc7_;
                  }
               }
               break;
            default:
               throw new Error("不存在该时间状态" + param2);
         }
         _loc3_.time += param1 * 24 * 60 * 60 * 1000;
         if(param2 == "updateTime")
         {
            MainData.getInstance().charityData.leftDay = Math.ceil((_loc3_.time - _loc4_) / (24 * 60 * 60 * 1000));
         }
         if(_loc4_ < _loc3_.time)
         {
            return false;
         }
         return true;
      }
      
      private function reset() : void
      {
         var _loc1_:Array = this.getShowButtons();
         SpecialButtonModule(viewComponent).showButtons(_loc1_[0],_loc1_[1],this.maxW);
      }
      
      public function getFirstChargePoint() : Point
      {
         var _loc1_:DisplayObject = this._specialButton.btn_firstCharge;
         var _loc2_:Point = new Point(_loc1_.x + _loc1_.width / 2,_loc1_.y - _loc1_.height / 2);
         return this._specialButton.localToGlobal(_loc2_);
      }
      
      public function resetGifts() : void
      {
         var _loc2_:GiftData = null;
         var _loc3_:GiftMC = null;
         UISprite(this._specialButton.sp_package).clearAllChild(UISprite(this._specialButton.sp_package));
         var _loc1_:Number = 0;
         for each(_loc2_ in MainData.getInstance().giftData.giftList)
         {
            if(_loc2_.step <= int(XmlManager.gift[_loc2_.id].@max_step))
            {
               _loc3_ = new GiftMC();
               _loc3_.name = _loc2_.id.toString();
               _loc3_.x = _loc1_;
               _loc3_.y = 12;
               _loc1_ += _loc3_.width;
               _loc3_.setData(_loc2_);
               _loc3_.addEventListener(MouseEvent.CLICK,this.showGiftHandler);
               this._specialButton.sp_package.addChild(_loc3_);
            }
         }
         this.countInfoNum();
      }
      
      private function showGiftHandler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:int = int(param1.currentTarget.name);
         this.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.MODULE_GIFTINFO,ModuleParams.act_Open,_loc2_,true));
      }
      
      private function activityHandler(param1:MouseEvent) : void
      {
         if(this.openActCheckModule())
         {
            return;
         }
         this.hideGuide(param1.currentTarget as ImgButton);
         this.openModule(ModuleName.MODULE_ACTIVITY);
      }
      
      private function openActCheckModule() : Boolean
      {
         if(ModuleManager.instance.chkModuleIsOpen(ModuleName.CROSS_SERVER_TEAMCOMP_MODULE))
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("TeamExclusionTips.1"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return true;
         }
         if(ModuleManager.instance.chkModuleIsOpen(ModuleName.CROSS_SERVER_DEPLOYCOMP_MODULE))
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("TeamExclusionTips.1"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return true;
         }
         return false;
      }
      
      private function hideGuide(param1:ImgButton) : void
      {
         if(this.historyBtn == param1)
         {
            sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,viewComponent);
         }
      }
      
      private function obtFastEnterHandler(param1:String) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:Boolean = false;
         switch(param1)
         {
            case "choudajiang":
               if(HolidayActivityManager.getInstance().isActive() > 0)
               {
                  _loc2_ = true;
                  this.openModule(ModuleName.MODULE_HOLIDAYACTIVITY);
               }
               break;
            case "summeronlineprize":
               this._summerHolidayOnlineClickHandler(null);
               return;
            case "layin":
               this._depositPlanClickHandler(null);
               return;
            case "dig":
               this.DigTreasureClickHandler(null);
               return;
            case "oldplayerreturn":
               if(this.showPlayerRegressBtn())
               {
                  _loc2_ = true;
                  this.openModule(ModuleName.MODULE_OLEPLAYERRETURN);
               }
               break;
            case "cardguess":
               this.cardLuckyHandler(null);
               return;
            case "blackpearl":
               if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step27))
               {
                  _loc2_ = true;
                  GameScene.enterScene(GameScene.TREASURE);
               }
               break;
            case "roulette":
               if(this.checkExperiencePlate())
               {
                  _loc2_ = true;
                  this.openModule(ModuleName.EXPERIENCE_PLATE_WINDOW);
               }
               break;
            case "cardactivity":
               if(CardActivityActManager.getInstance().isActive() > 0 && MainData.getInstance().groupData.available)
               {
                  _loc3_ = MainData.getInstance().groupData.roleModle.level;
                  _loc4_ = CardActivityActManager.getInstance().getOpenLevel();
                  if(_loc3_ >= _loc4_)
                  {
                     _loc2_ = true;
                     this.openModule(ModuleName.MODULE_CARD_ACTIVITY);
                  }
               }
               break;
            case "jierishop":
               if(this.checkChangeGoods())
               {
                  _loc2_ = true;
                  this.openModule(ModuleName.ScoreChangeGoodsModule);
               }
               break;
            case "tuitu":
               if(this._specialButton.pushCopyMatch.parent)
               {
                  _loc2_ = true;
                  this.pushCopyHandler(null);
               }
               break;
            case "answer":
               if(LocalShowWinManager.answerActIsTime())
               {
                  _loc2_ = true;
                  this.openModule(ModuleName.MODULE_ANSWER_ACT_MODULE);
               }
               break;
            case "rechargeValue":
               return;
            case "barShop":
               if(this._preferenceShopIsShow())
               {
                  _loc2_ = true;
                  this.openModule(ModuleName.PREFERENCE_SHOP_MODULE);
               }
               break;
            case "prestigeRoulette":
               if(this.checkPrestigePlate())
               {
                  _loc2_ = true;
                  this.openModule(ModuleName.ROLL_PRESTIGE_MODULE);
               }
               break;
            case "niceSail":
               if(HolidayActivityManager.getInstance().isActive() > 0)
               {
                  _loc2_ = true;
                  this.openModule(ModuleName.MODULE_HOLIDAYACTIVITY);
               }
               break;
            case "lotteryPoint":
               this.RouletteWheelClickHandler(null);
               return;
            case "limitCharge":
               if(this._secondRechargeIsShow())
               {
                  if(this.isSecondShow)
                  {
                     return;
                  }
                  _loc2_ = true;
                  this._secondRechargeClickHandler(null);
               }
               return;
            case "limitBuy":
               this._discountPromotionsClickHandler(null);
               return;
         }
         if(!_loc2_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("obtActicity.2"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      private function showButton(param1:int) : void
      {
         switch(param1)
         {
            case OpenSwitchEnum.step28:
               this.historyBtn = this._specialButton.dailyTaskBtn;
               this.arrowDirect = GuideArrow.UP;
               this.tips = Globalization.getString("ui.10");
               SpecialButtonModule(viewComponent).showButton(this._specialButton.dailyTaskBtn,this.tweenOverHandler);
               break;
            case OpenSwitchEnum.step19:
               this.historyBtn = this._specialButton.battleAreaBtn;
               this.arrowDirect = GuideArrow.UP;
               this.tips = Globalization.getString("ui.11");
               SpecialButtonModule(viewComponent).showButton(this._specialButton.battleAreaBtn,this.tweenOverHandler);
               break;
            case OpenSwitchEnum.step26:
               this.historyBtn = this._specialButton.equipmentBtn;
               this.arrowDirect = GuideArrow.UP;
               this.tips = Globalization.getString("ui.12");
               SpecialButtonModule(viewComponent).showButton(this._specialButton.equipmentBtn,this.tweenOverHandler);
               break;
            case OpenSwitchEnum.step27:
               this.historyBtn = this._specialButton.stoneBtn;
               this.arrowDirect = GuideArrow.UP;
               this.tips = Globalization.getString("ui.13");
               SpecialButtonModule(viewComponent).showButton(this._specialButton.stoneBtn,this.tweenOverHandler);
               break;
            case OpenSwitchEnum.step21:
               this.historyBtn = this._specialButton.activityBtn;
               this.arrowDirect = GuideArrow.UP;
               this.tips = Globalization.getString("ui.14");
               SpecialButtonModule(viewComponent).showButton(this._specialButton.activityBtn,this.tweenOverHandler);
               break;
            case OpenSwitchEnum.step43:
               this.historyBtn = this._specialButton.btn_AllBlue;
               this.arrowDirect = GuideArrow.UP;
               this.tips = "AllBlue";
               SpecialButtonModule(viewComponent).showButton(this._specialButton.btn_AllBlue,this.tweenOverHandler);
               break;
            case OpenSwitchEnum.step42:
               this.historyBtn = this._specialButton.btn_soul;
               this.arrowDirect = GuideArrow.UP;
               this.tips = Globalization.getString("ui.51");
               SpecialButtonModule(viewComponent).showButton(this._specialButton.btn_soul,this.tweenOverHandler);
               break;
            case OpenSwitchEnum.step44:
               this.historyBtn = this._specialButton.btn_Push;
               this.arrowDirect = GuideArrow.UP;
               this.tips = Globalization.getString("ui.59");
               SpecialButtonModule(viewComponent).showButton(this._specialButton.btn_Push,this.tweenOverHandler);
               break;
            case OpenSwitchEnum.step48:
               this.historyBtn = this._specialButton.btn_mining;
               this.arrowDirect = GuideArrow.UP;
               this.tips = Globalization.getString("ui.67");
               SpecialButtonModule(viewComponent).showButton(this._specialButton.btn_mining,this.tweenOverHandler);
               break;
            case OpenSwitchEnum.step50:
               this.historyBtn = this._specialButton.bloodyBattleEnterBTN;
               this.arrowDirect = GuideArrow.UP;
               this.tips = Globalization.getString("BloodyBattle.1");
               SpecialButtonModule(viewComponent).showButton(this._specialButton.bloodyBattleEnterBTN,this.tweenOverHandler);
               break;
            case OpenSwitchEnum.step52:
               this.historyBtn = this._specialButton.attackOnGeneralsEnterBTN;
               this.arrowDirect = GuideArrow.UP;
               this.tips = Globalization.getString("AttackOnGenerals.1");
               SpecialButtonModule(viewComponent).showButton(this._specialButton.attackOnGeneralsEnterBTN,this.tweenOverHandler);
               break;
            case OpenSwitchEnum.step53:
               this.historyBtn = this._specialButton.mysterySailingBtn;
               this.arrowDirect = GuideArrow.UP;
               this.tips = Globalization.getString("mystreySail.1");
               SpecialButtonModule(viewComponent).showButton(this._specialButton.mysterySailingBtn,this.tweenOverHandler);
               break;
            case OpenSwitchEnum.step54:
               this.historyBtn = this._specialButton.manlyEnterBTN;
               this.arrowDirect = GuideArrow.UP;
               this.tips = Globalization.getString("ManlyModule.1");
               SpecialButtonModule(viewComponent).showButton(this._specialButton.manlyEnterBTN,this.tweenOverHandler);
               break;
            case OpenSwitchEnum.step56:
               this.historyBtn = this._specialButton.seaSoulBtn;
               this.arrowDirect = GuideArrow.UP;
               this.tips = Globalization.getString("seaSoul.42");
               SpecialButtonModule(viewComponent).showButton(this._specialButton.seaSoulBtn,this.tweenOverHandler);
               break;
            case OpenSwitchEnum.step61:
               this.historyBtn = this._specialButton.btn_elementSysBtn;
               this.arrowDirect = GuideArrow.UP;
               this.tips = Globalization.getString("ui.70");
               SpecialButtonModule(viewComponent).showButton(this._specialButton.btn_elementSysBtn,this.tweenOverHandler);
               break;
            case OpenSwitchEnum.step62:
               this.historyBtn = this._specialButton.btn_TwelveMountainBtn;
               this.arrowDirect = GuideArrow.UP;
               this.tips = Globalization.getString("hireHero.65");
               SpecialButtonModule(viewComponent).showButton(this._specialButton.btn_TwelveMountainBtn,this.tweenOverHandler);
         }
      }
      
      private function tweenOverHandler(param1:SpecialImgButton) : void
      {
         var _loc3_:Number = NaN;
         var _loc2_:Number = param1.x + param1.width / 2;
         if(this.arrowDirect == GuideArrow.RIGHT)
         {
            _loc3_ = param1.y - param1.height / 2;
         }
         else
         {
            _loc3_ = param1.y + param1.height;
         }
         this.isShowArrow && sendNotification(NoticeConst.GUIDE_ARROW,[this.arrowDirect,viewComponent,this.tips,[_loc2_,_loc3_]]);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var alertWin:AlertWindow = null;
         var curshow:Boolean = false;
         var notification:INotification = param1;
         switch(notification.getName())
         {
            case NoticeConst.OPENSTEP_PLAY:
               this.showButton(notification.getBody().stepid);
               this.isShowArrow = notification.getBody().isArrow;
               break;
            case NoticeConst.STAGE_RESIZE:
               this._specialButton.x = Core.stgW - 168;
               this._specialButton.y = 0;
               this.maxW = Core.stgW - 470;
               this.reset();
               break;
            case NoticeConst.SHOW_PACKAGE:
               this.resetGifts();
               break;
            case NoticeConst.SHOW_WORLDSOURCEBATTLE:
               this.showWorldResource = Boolean(notification.getBody());
               this.countInfoNum();
               break;
            case NoticeConst.SHOW_BATTLEAREAPRIZE:
               this.showBattleAreaPrize = Boolean(notification.getBody());
               this.reset();
               break;
            case NoticeConst.SHOW_ACTIVITY_EFFECT:
               this.showActivty = Boolean(notification.getBody());
               this.countInfoNum();
               break;
            case NoticeConst.CHARITY_EFFECT:
               this.showCharity = Boolean(notification.getBody());
               this.reset();
               break;
            case NoticeConst.CHARITY_ISSHOW:
               this.isCharity = Boolean(notification.getBody());
               this.reset();
               break;
            case OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step22):
               this.reset();
               break;
            case NoticeConst.SC_REWARD_GETREWARDGOLD:
               alertWin = new AlertWindow(Globalization.getString("ui.15"),function():void
               {
                  sendNotification(NoticeConst.ONLINE_GIVE_GOLD,true);
               });
               PopUpCenter.addPopUp(Guid.getUID(),alertWin,true,true);
               this.reset();
               break;
            case NoticeConst.DAYTASK_STATECHANGE:
               this.showDailyTask = Boolean(MainData.getInstance().dayTaskData.getTaskInfoForState(TaskState.t_Finish) != null);
               this.reset();
               break;
            case NoticeConst.SC_ISGETPAYREWARD:
               this.isRewardBack = true;
               this.isPay = Boolean(notification.getBody().is_pay == 1);
               this.isReward = Boolean(notification.getBody().reward == 1);
               this.countInfoNum();
               if(!this.isTownIn)
               {
                  break;
               }
               this.openFirstChargeWin();
               break;
            case NoticeConst.SC_RECEIVEPAYREWARD:
               this.isReward = true;
               this.reset();
               break;
            case NoticeConst.TOWN_IN:
               this.isTownIn = true;
               if(this.isRewardBack)
               {
                  this.openFirstChargeWin();
               }
               if(this.canShowNoticeWin())
               {
                  sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.MODULE_NOTICE,ModuleParams.act_Open));
               }
               break;
            case NoticeConst.SC_GIFT_GETVIPSALARY:
               this.reset();
               break;
            case NoticeConst.GET_CLIENT_PRIZE:
               this.reset();
               break;
            case NoticeConst.SC_COMPENSATE_SHOW:
               this.isCompensate = Boolean(notification.getBody());
               this.isCompensate && (this.prizeDic[this._specialButton.btn_compensate] = [notification.getBody()]);
               this.countInfoNum();
               break;
            case NoticeConst.SC_ALLGIFT_SHOW:
               this.isAllGift = Boolean(notification.getBody());
               this.isAllGift && (this.prizeDic[this._specialButton.btn_allGift] = [notification.getBody()]);
               this.countInfoNum();
               break;
            case NoticeConst.SC_BESTALLGIFT_SHOW:
               this.isBestAllGift = Boolean(notification.getBody());
               this.isBestAllGift && (this.prizeDic[this._specialButton.btn_bestAllGift] = [notification.getBody()]);
               this.countInfoNum();
               break;
            case NoticeConst.SC_GUILD_ALLGIFT_SHOW:
               this.isGuildAllGift = Boolean(notification.getBody());
               this.isGuildAllGift && (this.prizeDic1[this._specialButton.btn_guildAllGift] = [notification.getBody()]);
               this.countInfoNum();
               break;
            case NoticeConst.SC_CROSSSERVER_ALLGIFT_SHOW:
               this.isCrossServerGift = Boolean(notification.getBody());
               this.isCrossServerGift && (this.prizeDic1[this._specialButton.btn_crossServerGift] = [notification.getBody()]);
               this.countInfoNum();
               break;
            case NoticeConst.MERGE_SERVER_SHOW_REDRESS:
               this._showMergeServerRedress = Boolean(notification.getBody());
               this.reset();
               break;
            case NoticeConst.MERGE_SERVER_REDRESS:
               PopUpCenter.addPopUp(NAME + NoticeConst.MERGE_SERVER_REDRESS,new MergeServerRedressWin(String(notification.getBody())),true,true);
               break;
            case NoticeConst.SC_SHOW_FISH_MATURE:
               this._specialButton.showFishMature();
               break;
            case NoticeConst.SC_HIDE_FISH_MATURE:
               this._specialButton.hideFishMature();
               break;
            case NoticeConst.SC_SHOW_NPC_BOAT:
               this._specialButton.showNpcTip();
               break;
            case NoticeConst.HIDE_TIP:
               this._specialButton.hideNpcTip();
               break;
            case NoticeConst.SC_REWARD_ISREGRESSPLAYER:
               if(this._showPlayerRegress != notification.getBody())
               {
                  this._showPlayerRegress = Boolean(notification.getBody());
                  this.reset();
               }
               break;
            case NoticeConst.SC_GROWPLAN_GETINFO:
               this._showGrowPlan = Boolean(notification.getBody());
               this.countInfoNum();
               break;
            case NoticeConst.HIDE_SPECIALBUTTON_EFFECT:
               if(notification.getBody().toString() == "growplan")
               {
                  this._specialButton.btn_growPlan.hideEffect();
               }
               break;
            case NoticeConst.SUMMER_HOLIDAY_ONLINE_EFFECT:
               this._summerHolidayOnlineEffect = true;
               this.reset();
               break;
            case NoticeConst.SC_GUILDSERVICEWAR_GETGUILDWARINFO:
            case NoticeConst.SC_GUILDCHALLENGE_APPLY:
               MainData.getInstance().guildChallengeData.bindSetter("is_player",this.changeIsPlayerHandler);
               this._showGuildWar = this.showGuildWar();
               if(!this._specialButton.btn_guildWar.parent && this._showGuildWar || Boolean(this._specialButton.btn_guildWar.parent) && Boolean(!this._showGuildWar))
               {
                  this.reset();
               }
               break;
            case NoticeConst.DEPOSIT_PLAN_RETURN_ENTER_BTN:
               this._depositPlanReturn = Boolean(notification.getBody());
               this.reset();
               break;
            case NoticeConst.DEPOSIT_PLAN_ENTER_BTN_EFFECT:
               this._depositPlanEffect = Boolean(notification.getBody());
               this.reset();
               break;
            case NoticeConst.MERGE_SERVER_CONFIG:
               this.reset();
               break;
            case NoticeConst.ROLE_LEVEL_CHANGE:
               this.reset();
               break;
            case NoticeConst.OBT_ACTIVITY_EFFECT:
               this.reset();
               break;
            case NoticeConst.OBT_FAST_ENTER:
               this.obtFastEnterHandler(String(notification.getBody()));
               break;
            case NoticeConst.SC_IS_SHOW_SECRECHARGE:
               this.isSecondShow = notification.getBody();
               this.reset();
               break;
            case NoticeConst.SC_GET_RECHARGE_AWARD:
               this.isSecondShow = true;
               this.reset();
               break;
            case NoticeConst.BLACKSHOP_SHOW_EFFECT:
               curshow = Boolean(notification.getBody());
               if(curshow && MainData.getInstance().userData.isCloseBlackShopMC != 0)
               {
                  this.showActivty = curshow;
                  this.reset();
               }
               else
               {
                  this.showActivty = curshow;
                  this.reset();
               }
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step22),NoticeConst.STAGE_RESIZE,NoticeConst.SHOW_BATTLEAREAPRIZE,NoticeConst.SHOW_WORLDSOURCEBATTLE,NoticeConst.SHOW_PACKAGE,NoticeConst.SHOW_ACTIVITY_EFFECT,NoticeConst.OPENSTEP_PLAY,NoticeConst.GUIDE_HIDE_BUTTON_NOTICE,NoticeConst.MERGE_SERVER_REDRESS,NoticeConst.GUIDE_SHOWARROW,NoticeConst.SC_REWARD_GETREWARDGOLD,NoticeConst.DAYTASK_STATECHANGE,NoticeConst.SC_ISGETPAYREWARD,NoticeConst.SC_RECEIVEPAYREWARD,NoticeConst.TOWN_IN,NoticeConst.SC_GIFT_GETVIPSALARY,NoticeConst.GET_CLIENT_PRIZE,NoticeConst.SC_COMPENSATE_SHOW,NoticeConst.SC_ALLGIFT_SHOW,NoticeConst.SC_BESTALLGIFT_SHOW,NoticeConst.SC_GUILD_ALLGIFT_SHOW,NoticeConst.MERGE_SERVER_SHOW_REDRESS,NoticeConst.SC_SHOW_FISH_MATURE,NoticeConst.SC_HIDE_FISH_MATURE,NoticeConst.SC_SHOW_NPC_BOAT,NoticeConst.HIDE_TIP,NoticeConst.SC_REWARD_ISREGRESSPLAYER,NoticeConst.SC_GROWPLAN_GETINFO,NoticeConst.HIDE_SPECIALBUTTON_EFFECT,NoticeConst.SUMMER_HOLIDAY_ONLINE_EFFECT,NoticeConst.SC_GUILDSERVICEWAR_GETGUILDWARINFO
         ,NoticeConst.DEPOSIT_PLAN_RETURN_ENTER_BTN,NoticeConst.DEPOSIT_PLAN_ENTER_BTN_EFFECT,NoticeConst.ROLE_LEVEL_CHANGE,NoticeConst.OBT_ACTIVITY_EFFECT,NoticeConst.OBT_FAST_ENTER,NoticeConst.SC_CROSSSERVER_ALLGIFT_SHOW,NoticeConst.SC_IS_SHOW_SECRECHARGE,NoticeConst.SC_GET_RECHARGE_AWARD,NoticeConst.CHARITY_EFFECT,NoticeConst.CHARITY_ISSHOW,NoticeConst.BLACKSHOP_SHOW_EFFECT];
      }
      
      public function countInfoNum() : void
      {
         --this.infoCount;
         if(this.infoCount <= 0)
         {
            this.reset();
         }
      }
      
      private function canShowNoticeWin() : Boolean
      {
         if(this.isShowNotice)
         {
            return false;
         }
         if(!Environment.loadingParams.hasOwnProperty("openDateTime") || !Environment.loadingParams.hasOwnProperty("updateTime"))
         {
            return false;
         }
         var _loc1_:Array = Environment.loadingParams.openDateTime.toString().split("-");
         var _loc2_:Array = Environment.loadingParams.updateTime.toString().split("-");
         var _loc3_:Date = new Date(_loc1_[0],_loc1_[1] - 1,_loc1_[2]);
         var _loc4_:Date = new Date(_loc2_[0],_loc2_[1] - 1,_loc2_[2]);
         var _loc5_:Number = TimeManager.getInstance().getTime() - 24 * 3600 * 1000;
         var _loc6_:int = TimeManager.getInstance().getMonth() + 1;
         var _loc7_:int = TimeManager.getInstance().getDate();
         if(_loc4_.time <= _loc3_.time)
         {
            return false;
         }
         _loc4_.hours = _loc2_[3];
         _loc4_.minutes = _loc2_[4];
         if(_loc4_.time >= _loc5_)
         {
            this.isShowNotice = true;
            return true;
         }
         return false;
      }
      
      private function openFirstChargeWin() : void
      {
         if(Boolean(this._isFirstShow) && Boolean(this._specialButton.btn_firstCharge.parent) && !MainData.getInstance().taskData.hasTaskForState(15,TaskState.t_Complete))
         {
            this._specialButton.btn_firstCharge.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
         }
         this._isFirstShow = false;
      }
      
      override public function onRegister() : void
      {
         AppFacade(facade).registerMultiCommand(ReceiveBattlePrizeCommand,NoticeConst.CS_RECEIVEBATTLE_PRIZE,NoticeConst.CS_GIFT_GETVIPSALARY);
         facade.registerCommand(NoticeConst.CS_HAS_BATTLEPRIZE,HasRewardCommand);
         facade.registerCommand(NoticeConst.CS_REWARD_GETREWARDGOLD,RewardCommand);
         facade.registerCommand(NoticeConst.CS_REWARD_ISREGRESSPLAYER,HasRewardCommand);
         facade.registerCommand(NoticeConst.CS_GROWPLAN_GETINFO,HasRewardCommand);
         facade.registerProxy(new ReceiveBattlePrizeProxy());
         facade.registerCommand(NoticeConst.SC_BOSS_KILL,ActivityCommand);
         facade.registerCommand(NoticeConst.SC_BOSS_CANTERCHECK,ActivityCommand);
         facade.registerCommand(NoticeConst.ACTIVITY_COPY_STATE,ActivityCommand);
         facade.registerCommand(NoticeConst.CS_ISGETPAYREWARD,GetIsGetPayRewardCommand);
         this._compensateProxy = facade.retrieveProxy(CompensateProxy.NAME) as CompensateProxy;
         facade.registerProxy(new WorldResBattleProxy());
         sendNotification(NoticeConst.CS_HAS_BATTLEPRIZE);
      }
      
      override public function onRemove() : void
      {
         AppFacade(facade).removeMultiCommand(NoticeConst.CS_RECEIVEBATTLE_PRIZE,NoticeConst.CS_GIFT_GETVIPSALARY);
         facade.removeCommand(NoticeConst.CS_HAS_BATTLEPRIZE);
         facade.removeProxy(ReceiveBattlePrizeProxy.NAME);
         facade.removeCommand(NoticeConst.SC_BOSS_CANTERCHECK);
         facade.removeCommand(NoticeConst.CS_REWARD_ISREGRESSPLAYER);
         facade.removeCommand(NoticeConst.CS_GROWPLAN_GETINFO);
         facade.removeCommand(NoticeConst.SC_BOSS_KILL);
         facade.removeCommand(NoticeConst.SC_BOSS_CANTERCHECK);
         facade.removeCommand(NoticeConst.CS_REWARD_GETREWARDGOLD);
         facade.removeCommand(NoticeConst.CS_ISGETPAYREWARD);
      }
      
      override protected function dataSource() : Array
      {
         var _loc1_:Array = [MainData.getInstance().groupData,MainData.getInstance().giftData,MainData.getInstance().signData,MainData.getInstance().goldPackData,MainData.getInstance().dayTaskData,MainData.getInstance().charityData,MainData.getInstance().closeGoldNoticeData,MainData.getInstance().serviceChallengeData,MainData.getInstance().guildData];
         if(MainData.getInstance().userData.guild_id != 0)
         {
            _loc1_.push(MainData.getInstance().guildChallengeData);
         }
         if(this.weekCardOpenServerTime())
         {
            _loc1_.push(MainData.getInstance().weekCardData);
         }
         if(TaskActivityManager.getInstance().currentActivity)
         {
            _loc1_.push(MainData.getInstance().taskActivityData);
         }
         var _loc2_:TeamChallengeActi = ActivityManager.getActivityByID(14) as TeamChallengeActi;
         if(_loc2_.isRequestTeamData())
         {
            _loc1_.push(MainData.getInstance().teamChallengeData);
         }
         return _loc1_;
      }
   }
}

