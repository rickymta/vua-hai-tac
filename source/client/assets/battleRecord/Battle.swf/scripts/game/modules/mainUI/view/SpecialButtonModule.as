package game.modules.mainUI.view
{
   import com.greensock.TweenLite;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.data.MainData;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.modules.mainUI.component.SpecialImgButton;
   import game.modules.mainUI.mediator.SpecialButtonMediator;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModulePart;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import util.Globalization;
   
   public class SpecialButtonModule extends UISprite implements IModulePart
   {
      
      public var battleAreaBtn:SpecialImgButton;
      
      public var activityBtn:SpecialImgButton;
      
      public var stoneBtn:SpecialImgButton;
      
      public var equipmentBtn:SpecialImgButton;
      
      public var btn_receiveBattlePrize:SpecialImgButton;
      
      public var btn_worldSourcebattle:SpecialImgButton;
      
      public var btn_consumption:SpecialImgButton;
      
      public var btn_allGift:SpecialImgButton;
      
      public var btn_bestAllGift:SpecialImgButton;
      
      public var btn_guildAllGift:SpecialImgButton;
      
      public var btn_crossServerGift:SpecialImgButton;
      
      public var btn_daySign:SpecialImgButton;
      
      public var btn_activitySign:SpecialImgButton;
      
      public var sp_package:PackageSprite;
      
      public var btn_gold_pack:SpecialImgButton;
      
      public var btn_openActive:SpecialImgButton;
      
      public var btn_chargeReturn:SpecialImgButton;
      
      public var dailyTaskBtn:SpecialImgButton;
      
      public var btn_firstCharge:SpecialImgButton;
      
      public var btn_festival:SpecialImgButton;
      
      public var btn_compensate:SpecialImgButton;
      
      public var btn_launchPrize:SpecialImgButton;
      
      public var btn_changeGoods:SpecialImgButton;
      
      public var showHandler:Function;
      
      private var buttons:Array;
      
      private var curY:Number = 75;
      
      private var _menuShowOver:Function;
      
      public var btn_VipSalary:SpecialImgButton;
      
      public var btn_Charity:SpecialImgButton;
      
      public var btn_merge:SpecialImgButton;
      
      public var btn_mergeServerRedress:SpecialImgButton;
      
      public var btn_AllBlue:SpecialImgButton;
      
      public var btn_Push:SpecialImgButton;
      
      public var btn_soul:SpecialImgButton;
      
      public var btn_dig_treasure:SpecialImgButton;
      
      public var btn_lucky_lottery:SpecialImgButton;
      
      public var btn_discount_promotions:SpecialImgButton;
      
      public var btn_summer_holiday_online:SpecialImgButton;
      
      public var btn_deposit_plan:SpecialImgButton;
      
      public var btn_playerRegress:SpecialImgButton;
      
      public var btn_playingPrize:SpecialImgButton;
      
      public var btn_growPlan:SpecialImgButton;
      
      public var btn_mining:SpecialImgButton;
      
      public var btn_guildWar:SpecialImgButton;
      
      public var btn_cardActivity:SpecialImgButton;
      
      public var npcTip:UISkin;
      
      public var idNpcTip:Boolean = false;
      
      public var bloodyBattleEnterBTN:SpecialImgButton;
      
      public var cardLuckyBtn:SpecialImgButton;
      
      public var obtActivityBtn:SpecialImgButton;
      
      public var pushCopyMatch:SpecialImgButton;
      
      public var attackOnGeneralsEnterBTN:SpecialImgButton;
      
      public var mysterySailingBtn:SpecialImgButton;
      
      public var experiencePlateBTN:SpecialImgButton;
      
      public var prestigePlateBTN:SpecialImgButton;
      
      public var pirateTeamFightBtn:SpecialImgButton;
      
      public var christmas2013EnterBTN:SpecialImgButton;
      
      public var newYearFireworksBtn:SpecialImgButton;
      
      public var randomBoxBtn:SpecialImgButton;
      
      public var manlyEnterBTN:SpecialImgButton;
      
      public var valentinesDay2014EnterBTN:SpecialImgButton;
      
      public var secondRechargeBtn:SpecialImgButton;
      
      public var seaSoulBtn:SpecialImgButton;
      
      public var preferenceShopBtn:SpecialImgButton;
      
      public var rechargeBtn:SpecialImgButton;
      
      public var btn_roulette_wheel:SpecialImgButton;
      
      public var btn_wantedActBtn:SpecialImgButton;
      
      public var btn_happyBigWheelBtn:SpecialImgButton;
      
      public var btn_scratchCardBtn:SpecialImgButton;
      
      public var btn_powerballBtn:SpecialImgButton;
      
      public var btn_elementSysBtn:SpecialImgButton;
      
      public var btn_gatherWord:SpecialImgButton;
      
      public var btn_weekCard:SpecialImgButton;
      
      public var btn_TaskActivity:SpecialImgButton;
      
      public var btn_UnderGroundActivity:SpecialImgButton;
      
      public var btn_NewhappyBigWheelBtn:SpecialImgButton;
      
      public var btn_TwelveMountainBtn:SpecialImgButton;
      
      public var btn_TwelvePuke:SpecialImgButton;
      
      public var btn_ChunPulaunchPrize:SpecialImgButton;
      
      public var btn_RedPaperBtn:SpecialImgButton;
      
      private var s:UISprite;
      
      private var btn_hide:Button;
      
      private var btn_open:Button;
      
      private var showArrBtn:Array = [];
      
      private var isShow:Boolean = true;
      
      private var _fishMatureImg:UISkin;
      
      public var isShowFishImg:Boolean = false;
      
      public function SpecialButtonModule()
      {
         super();
         this.s = new UISprite();
         this.addChild(this.s);
         this.btn_hide = new Button("",null,26,UIManager.getMultiUISkin("hideBtnUI"));
         this.btn_hide.y = 12;
         this.btn_hide.x = -770;
         this.btn_hide.buttonMode = true;
         addChild(this.btn_hide);
         this.btn_open = new Button("",null,26,UIManager.getMultiUISkin("openBtnUI"));
         this.btn_open.y = 12;
         this.btn_open.x = -770;
         this.btn_open.visible = false;
         this.btn_open.buttonMode = true;
         addChild(this.btn_open);
         this.btn_hide.addEventListener(MouseEvent.CLICK,this.hidePanel_Handler);
         this.btn_open.addEventListener(MouseEvent.CLICK,this.showPanel_Handler);
         this.activityBtn = new SpecialImgButton(UIManager.getMultiUISkin("activity"));
         this.activityBtn.setToolTip(Globalization.getString("ui.31"));
         this.dailyTaskBtn = new SpecialImgButton(UIManager.getMultiUISkin("dailyTask"));
         this.dailyTaskBtn.setToolTip(Globalization.getString("ui.32"));
         this.stoneBtn = new SpecialImgButton(UIManager.getMultiUISkin("treasure"));
         this.stoneBtn.setToolTip(Globalization.getString("ui.33"));
         this.equipmentBtn = new SpecialImgButton(UIManager.getMultiUISkin("equipment"));
         this.equipmentBtn.setToolTip(Globalization.getString("ui.34"));
         this.battleAreaBtn = new SpecialImgButton(UIManager.getMultiUISkin("battleArea"));
         this.battleAreaBtn.setToolTip(Globalization.getString("ui.35"));
         this.btn_receiveBattlePrize = new SpecialImgButton(UIManager.getMultiUISkin("areaPrize"));
         this.btn_receiveBattlePrize.setToolTip(Globalization.getString("ui.36"));
         this.btn_worldSourcebattle = new SpecialImgButton(UIManager.getMultiUISkin("resources"));
         this.btn_worldSourcebattle.setToolTip(Globalization.getString("ui.37"));
         this.btn_daySign = new SpecialImgButton(UIManager.getMultiUISkin("daySign"));
         this.btn_daySign.setToolTip(Globalization.getString("ui.38"));
         this.btn_activitySign = new SpecialImgButton(UIManager.getMultiUISkin("activitySign"));
         this.btn_activitySign.setToolTip(Globalization.getString("ui.58"));
         this.btn_allGift = new SpecialImgButton(UIManager.getMultiUISkin("allGift"));
         this.btn_allGift.setToolTip(Globalization.getString("ui.57"));
         this.btn_bestAllGift = new SpecialImgButton(UIManager.getMultiUISkin("allGift"));
         this.btn_bestAllGift.setToolTip(Globalization.getString("ui.57"));
         this.btn_guildAllGift = new SpecialImgButton(UIManager.getMultiUISkin("btn_GuildAllGift"));
         this.btn_guildAllGift.setToolTip(Globalization.getString("ui.57"));
         this.btn_crossServerGift = new SpecialImgButton(UIManager.getMultiUISkin("crossTeamAllGift"));
         this.btn_crossServerGift.setToolTip(Globalization.getString("ui.57"));
         this.btn_gold_pack = new SpecialImgButton(UIManager.getMultiUISkin("sendGold"));
         this.btn_gold_pack.setToolTip(Globalization.getString("ui.39"));
         this.btn_openActive = new SpecialImgButton(UIManager.getMultiUISkin("openActive"));
         this.btn_openActive.setToolTip(Globalization.getString("ui.40"));
         this.btn_chargeReturn = new SpecialImgButton(UIManager.getMultiUISkin("chargeReturn"));
         this.btn_chargeReturn.setToolTip(Globalization.getString("ui.41"));
         this.btn_firstCharge = new SpecialImgButton(UIManager.getMultiUISkin("firstCharge"));
         this.btn_firstCharge.setToolTip(Globalization.getString("ui.42"));
         this.btn_launchPrize = new SpecialImgButton(UIManager.getMultiUISkin("client_prize"));
         this.btn_ChunPulaunchPrize = new SpecialImgButton(UIManager.getMultiUISkin("client_prize"));
         this.btn_consumption = new SpecialImgButton(UIManager.getMultiUISkin("consumption"));
         this.btn_consumption.setToolTip(Globalization.getString("ui.43"));
         this.btn_festival = new SpecialImgButton(UIManager.getMultiUISkin("festivalActivty"));
         this.btn_festival.setToolTip(Globalization.getString("ui.45"));
         this.btn_VipSalary = new SpecialImgButton(UIManager.getMultiUISkin("vip_salary"));
         this.btn_VipSalary.setToolTip(Globalization.getString("ui.47"));
         this.btn_Charity = new SpecialImgButton(UIManager.getMultiUISkin("charge_charity"));
         this.btn_Charity.setToolTip(Globalization.getString("ui.48"));
         this.btn_compensate = new SpecialImgButton(UIManager.getMultiUISkin("btn_compensate"));
         this.btn_compensate.setToolTip(Globalization.getString("ui.49"));
         this.btn_merge = new SpecialImgButton(UIManager.getMultiUISkin("mergeActive"));
         this.btn_merge.setToolTip(Globalization.getString("ui.50"));
         this.btn_mergeServerRedress = new SpecialImgButton(UIManager.getMultiUISkin("MergeServerRedress"));
         this.btn_mergeServerRedress.setToolTip(Globalization.getString("ui.54"));
         this.btn_AllBlue = new SpecialImgButton(UIManager.getMultiUISkin("mainbtn_allbule"));
         this.btn_AllBlue.setToolTip("AllBlue");
         this.btn_Push = new SpecialImgButton(UIManager.getMultiUISkin("pushCity"));
         this.btn_Push.setToolTip(Globalization.getString("ui.59"));
         this.btn_soul = new SpecialImgButton(UIManager.getMultiUISkin("mainbtn_soul"));
         this.btn_soul.setToolTip(Globalization.getString("ui.51"));
         this.btn_changeGoods = new SpecialImgButton(UIManager.getMultiUISkin("ScoreChangeGoodsButton"));
         this.btn_changeGoods.setToolTip(Globalization.getString("ui.56"));
         this.btn_dig_treasure = new SpecialImgButton(UIManager.getMultiUISkin("MainMenuBTNDigTreasure"));
         this.btn_dig_treasure.setToolTip(Globalization.getString("DigTreasure.18"));
         this.btn_lucky_lottery = new SpecialImgButton(UIManager.getMultiUISkin("MainMenuBTNLuckyLottery"));
         this.btn_lucky_lottery.setToolTip(Globalization.getString("LuckyLottery.0"));
         this.btn_playerRegress = new SpecialImgButton(UIManager.getMultiUISkin("playerReturnPrize"));
         this.btn_playerRegress.setToolTip(Globalization.getString("ui.62"));
         this.btn_playingPrize = new SpecialImgButton(UIManager.getMultiUISkin("playingPrize"));
         this.btn_playingPrize.setToolTip(Globalization.getString("ui.63"));
         this.btn_growPlan = new SpecialImgButton(UIManager.getMultiUISkin("btn_growPlane"));
         this.btn_growPlan.setToolTip(Globalization.getString("ui.64"));
         this.btn_mining = new SpecialImgButton(UIManager.getMultiUISkin("btn_mining"));
         this.btn_mining.setToolTip(Globalization.getString("ui.67"));
         this.btn_discount_promotions = new SpecialImgButton(UIManager.getMultiUISkin("DiscountPromotionsEnterBTN"));
         this.btn_discount_promotions.setToolTip(Globalization.getString("DiscountPromotions.1"));
         this.btn_summer_holiday_online = new SpecialImgButton(UIManager.getMultiUISkin("SummerHolidayOnlineEnterBTN"));
         this.btn_summer_holiday_online.setToolTip(Globalization.getString("SummerHolidayOnline.1"));
         this.btn_guildWar = new SpecialImgButton(UIManager.getMultiUISkin("btn_guildWar"));
         this.btn_guildWar.setToolTip(Globalization.getString("ui.68"));
         this.btn_deposit_plan = new SpecialImgButton(UIManager.getMultiUISkin("DepositPlanEnterBTN"));
         this.btn_deposit_plan.setToolTip(Globalization.getString("DepositPlan.1"));
         this.btn_cardActivity = new SpecialImgButton(UIManager.getMultiUISkin("cardActivity"));
         this.btn_cardActivity.setToolTip(Globalization.getString("cardActivityAct.1"));
         this.bloodyBattleEnterBTN = new SpecialImgButton(UIManager.getMultiUISkin("BloodyBattleEnterBTN"));
         this.bloodyBattleEnterBTN.setToolTip(Globalization.getString("BloodyBattle.1"));
         this.pushCopyMatch = new SpecialImgButton(UIManager.getMultiUISkin("pushCopyTower"));
         this.pushCopyMatch.setToolTip(Globalization.getString("PushTowerFightTuituPan.55"));
         this.cardLuckyBtn = new SpecialImgButton(UIManager.getMultiUISkin("card_guess"));
         this.cardLuckyBtn.setToolTip(Globalization.getString("cardLucky.1"));
         this.obtActivityBtn = new SpecialImgButton(UIManager.getMultiUISkin("obtActivity"));
         this.obtActivityBtn.setToolTip(Globalization.getString("obtActicity.1"));
         this.attackOnGeneralsEnterBTN = new SpecialImgButton(UIManager.getMultiUISkin("AttackOnGeneralsEnterBTN"));
         this.attackOnGeneralsEnterBTN.setToolTip(Globalization.getString("AttackOnGenerals.1"));
         this.mysterySailingBtn = new SpecialImgButton(UIManager.getMultiUISkin("cruise"));
         this.mysterySailingBtn.setToolTip(Globalization.getString("mystreySail.1"));
         this.experiencePlateBTN = new SpecialImgButton(UIManager.getMultiUISkin("btn_experienceplate"));
         this.experiencePlateBTN.setToolTip(Globalization.getString("experienceplate.15"));
         this.prestigePlateBTN = new SpecialImgButton(UIManager.getMultiUISkin("btn_prestigeplate"));
         this.prestigePlateBTN.setToolTip(Globalization.getString("rollprestige.15"));
         this.pirateTeamFightBtn = new SpecialImgButton(UIManager.getMultiUISkin("pirateTeamFight"));
         this.pirateTeamFightBtn.setToolTip(Globalization.getString("ui.69"));
         this.christmas2013EnterBTN = new SpecialImgButton(UIManager.getMultiUISkin("Christmas2013EnterBTN"));
         this.christmas2013EnterBTN.setToolTip(Globalization.getString("Christmas2013Module.1"));
         this.manlyEnterBTN = new SpecialImgButton(UIManager.getMultiUISkin("ManlyEnterBTN"));
         this.manlyEnterBTN.setToolTip(Globalization.getString("ManlyModule.1"));
         this.newYearFireworksBtn = new SpecialImgButton(UIManager.getMultiUISkin("fireworksHorse"));
         this.newYearFireworksBtn.setToolTip(Globalization.getString("horseFireworks.1"));
         this.randomBoxBtn = new SpecialImgButton(UIManager.getMultiUISkin("RandomBoxTopBtn"));
         this.randomBoxBtn.setToolTip(Globalization.getString("rondombox.0"));
         this.valentinesDay2014EnterBTN = new SpecialImgButton(UIManager.getMultiUISkin("ValentinesDay2014EnterBTN"));
         this.valentinesDay2014EnterBTN.setToolTip(Globalization.getString("ValentinesDay2014Module.1"));
         this.secondRechargeBtn = new SpecialImgButton(UIManager.getMultiUISkin("rechargeBtn"));
         this.secondRechargeBtn.setToolTip(Globalization.getString("secondRecharge.1"));
         this.seaSoulBtn = new SpecialImgButton(UIManager.getMultiUISkin("seaSoul"));
         this.seaSoulBtn.setToolTip(Globalization.getString("seaSoul.1"));
         this.preferenceShopBtn = new SpecialImgButton(UIManager.getMultiUISkin("preferenceshopBtn"));
         this.preferenceShopBtn.setToolTip(Globalization.getString("preferenceshop.1"));
         this.rechargeBtn = new SpecialImgButton(UIManager.getMultiUISkin("topUpfeedback"));
         this.rechargeBtn.setToolTip(Globalization.getString("charging.9"));
         this.btn_roulette_wheel = new SpecialImgButton(UIManager.getMultiUISkin("RouletteWheelEnterBTN"));
         this.btn_roulette_wheel.setToolTip(Globalization.getString("RouletteWheel.1"));
         this.btn_wantedActBtn = new SpecialImgButton(UIManager.getMultiUISkin("wantedActBtn"));
         this.btn_wantedActBtn.setToolTip(Globalization.getString("wantedModule.3"));
         this.btn_happyBigWheelBtn = new SpecialImgButton(UIManager.getMultiUISkin("happyBigWheelBTN"));
         this.btn_happyBigWheelBtn.setToolTip(Globalization.getString("HappyBigWheelModule.1"));
         this.btn_scratchCardBtn = new SpecialImgButton(UIManager.getMultiUISkin("scratchCardBtn"));
         this.btn_scratchCardBtn.setToolTip(Globalization.getString("scratchModule.3"));
         this.btn_powerballBtn = new SpecialImgButton(UIManager.getMultiUISkin("scratchCardBtn"));
         this.btn_powerballBtn.setToolTip(Globalization.getString("sweepStakes.6"));
         this.btn_elementSysBtn = new SpecialImgButton(UIManager.getMultiUISkin("elementSysBtn"));
         this.btn_elementSysBtn.setToolTip(Globalization.getString("ui.70"));
         this.btn_gatherWord = new SpecialImgButton(UIManager.getMultiUISkin("zhouNianActivityUI"));
         this.btn_gatherWord.setToolTip(Globalization.getString("expeditionWorld.72"));
         this.btn_weekCard = new SpecialImgButton(UIManager.getMultiUISkin("week_card_btn"));
         this.btn_weekCard.setToolTip(Globalization.getString("weekCard.23"));
         this.btn_TaskActivity = new SpecialImgButton(UIManager.getMultiUISkin("taskActivityBtn"));
         this.btn_TaskActivity.setToolTip(Globalization.getString("taskactivity.38"));
         this.btn_UnderGroundActivity = new SpecialImgButton(UIManager.getMultiUISkin("underGroundActBtn"));
         this.btn_UnderGroundActivity.setToolTip(Globalization.getString("underGroundShop.9"));
         this.btn_NewhappyBigWheelBtn = new SpecialImgButton(UIManager.getMultiUISkin("newhappyBigWheelBtn"));
         this.btn_NewhappyBigWheelBtn.setToolTip(Globalization.getString("useLuckShop.3"));
         this.btn_TwelveMountainBtn = new SpecialImgButton(UIManager.getMultiUISkin("twelveFightBtn"));
         this.btn_TwelveMountainBtn.setToolTip(Globalization.getString("hireHero.65"));
         this.btn_TwelvePuke = new SpecialImgButton(UIManager.getMultiUISkin("pukeModuleBtn"));
         this.btn_TwelvePuke.setToolTip(Globalization.getString("peakednessModule.70"));
         this.btn_RedPaperBtn = new SpecialImgButton(UIManager.getMultiUISkin("redPaperBtn"));
         this.btn_RedPaperBtn.setToolTip(Globalization.getString("redPaper.1"));
         this.sp_package = new PackageSprite();
         this.buttons = [this.battleAreaBtn,this.equipmentBtn,this.stoneBtn,this.dailyTaskBtn,this.btn_soul,this.btn_AllBlue,this.btn_Push,this.activityBtn,this.btn_receiveBattlePrize,this.btn_worldSourcebattle,this.btn_changeGoods,this.btn_consumption,this.btn_allGift,this.btn_guildAllGift,this.btn_crossServerGift,this.btn_daySign,this.btn_activitySign,this.sp_package,this.btn_gold_pack,this.btn_VipSalary,this.btn_openActive,this.btn_chargeReturn,this.btn_firstCharge,this.btn_festival,this.btn_Charity,this.btn_launchPrize,this.btn_compensate,this.btn_merge,this.btn_mergeServerRedress,this.btn_dig_treasure,this.btn_lucky_lottery,this.btn_playerRegress,this.btn_playingPrize,this.btn_growPlan,this.btn_discount_promotions,this.btn_summer_holiday_online,this.btn_deposit_plan,this.btn_mining,this.btn_guildWar,this.btn_cardActivity,this.bloodyBattleEnterBTN,this.pushCopyMatch,this.cardLuckyBtn,this.obtActivityBtn,this.attackOnGeneralsEnterBTN,this.experiencePlateBTN,this.prestigePlateBTN,this.mysterySailingBtn
         ,this.pirateTeamFightBtn,this.christmas2013EnterBTN,this.newYearFireworksBtn,this.randomBoxBtn,this.manlyEnterBTN,this.valentinesDay2014EnterBTN,this.secondRechargeBtn,this.seaSoulBtn,this.rechargeBtn,this.preferenceShopBtn,this.btn_roulette_wheel,this.btn_wantedActBtn,this.btn_happyBigWheelBtn,this.btn_scratchCardBtn,this.btn_powerballBtn,this.btn_elementSysBtn,this.btn_gatherWord,this.btn_TaskActivity,this.btn_weekCard,this.btn_NewhappyBigWheelBtn,this.btn_TwelveMountainBtn,this.btn_TwelvePuke,this.btn_bestAllGift,this.btn_ChunPulaunchPrize,this.btn_RedPaperBtn];
         AppFacade.instance.registerMediator(new SpecialButtonMediator(this));
         addEventListener(Event.ADDED_TO_STAGE,this.addToStageHandler);
      }
      
      private function addToStageHandler(param1:Event) : void
      {
         removeEventListener(Event.ADDED_TO_STAGE,this.addToStageHandler);
         this.x = stage.stageWidth - 168;
         this.y = 0;
      }
      
      private function hidePanel_Handler(param1:MouseEvent) : void
      {
         var _loc3_:DisplayObject = null;
         this.btn_hide.removeEventListener(MouseEvent.CLICK,this.hidePanel_Handler);
         if(Boolean(this._fishMatureImg) && Boolean(this._fishMatureImg.parent))
         {
            this._fishMatureImg.visible = false;
         }
         if(Boolean(this.npcTip) && Boolean(this.npcTip.parent))
         {
            this.npcTip.visible = false;
         }
         var _loc2_:int = 0;
         while(_loc2_ < this.showArrBtn.length)
         {
            _loc3_ = this.showArrBtn[_loc2_] as DisplayObject;
            TweenLite.to(_loc3_,0.8,{
               "x":-770,
               "y":12,
               "visible":false,
               "onComplete":this.tweenHidePanel
            });
            _loc2_++;
         }
      }
      
      private function showPanel_Handler(param1:MouseEvent) : void
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:DisplayObject = null;
         this.btn_open.removeEventListener(MouseEvent.CLICK,this.showPanel_Handler);
         var _loc2_:Number = 0;
         var _loc3_:uint = 0;
         var _loc4_:int = 0;
         while(_loc4_ < this.showArrBtn.length)
         {
            _loc5_ = 0;
            _loc6_ = 0;
            _loc7_ = this.showArrBtn[_loc4_] as DisplayObject;
            if(Math.abs(_loc2_) + _loc7_.width > Core.stgW - 470)
            {
               _loc3_++;
               _loc2_ = 0;
            }
            _loc2_ -= _loc7_.width;
            _loc5_ = _loc2_;
            _loc6_ = this.curY + 70 * _loc3_ - _loc7_.height;
            _loc7_.visible = true;
            TweenLite.to(_loc7_,0.8,{
               "x":_loc5_,
               "y":_loc6_,
               "onComplete":this.tweenShowPanel
            });
            _loc4_++;
         }
      }
      
      private function tweenHidePanel() : void
      {
         this.btn_hide.visible = false;
         this.isShow = false;
         this.btn_open.visible = true;
         this.btn_open.addEventListener(MouseEvent.CLICK,this.showPanel_Handler);
      }
      
      private function tweenShowPanel() : void
      {
         this.btn_open.visible = false;
         this.btn_hide.visible = true;
         this.isShow = true;
         this.btn_hide.addEventListener(MouseEvent.CLICK,this.hidePanel_Handler);
         if(Boolean(this._fishMatureImg) && Boolean(this._fishMatureImg.parent))
         {
            this._fishMatureImg.visible = true;
         }
         if(Boolean(this.npcTip) && Boolean(this.npcTip.parent))
         {
            this.npcTip.visible = true;
         }
      }
      
      public function showButtons(param1:Array, param2:Array, param3:Number) : void
      {
         var _loc6_:Number = NaN;
         var _loc8_:DisplayObject = null;
         var _loc9_:int = 0;
         this.showArrBtn = param1;
         var _loc4_:Number = 0;
         var _loc5_:uint = 0;
         while(this.s.numChildren)
         {
            this.s.removeChildAt(0);
         }
         var _loc7_:int = 0;
         while(_loc7_ < param1.length)
         {
            _loc8_ = param1[_loc7_] as DisplayObject;
            if(Math.abs(_loc4_) + _loc8_.width > param3)
            {
               _loc5_++;
               _loc4_ = 0;
            }
            if(param2[_loc7_])
            {
               this.showRuningEffect(_loc8_ as SpecialImgButton);
            }
            else
            {
               this.hideEffect(_loc8_ as SpecialImgButton);
            }
            _loc4_ -= _loc8_.width;
            _loc8_.x = _loc4_;
            _loc8_.y = this.curY + 70 * _loc5_ - _loc8_.height;
            this.s.addChild(_loc8_);
            _loc7_++;
         }
         if(this.isShowFishImg)
         {
            this.showFishMature();
         }
         else
         {
            this.hideFishMature();
         }
         if(this.idNpcTip)
         {
            this.showNpcTip();
         }
         else
         {
            this.hideNpcTip();
         }
         if(MainData.getInstance().groupData.available)
         {
            _loc9_ = MainData.getInstance().groupData.roleModle.level;
            if(_loc9_ < 80)
            {
               this.btn_hide.visible = false;
               this.btn_open.visible = false;
            }
            else
            {
               this.btn_hide.visible = this.isShow;
               this.btn_open.visible = !this.isShow;
               if(_loc9_ < 100)
               {
                  this.btn_hide.filters = [FilterLib.enbaleFilter];
                  this.btn_open.filters = [FilterLib.enbaleFilter];
                  this.btn_hide.removeEventListener(MouseEvent.CLICK,this.hidePanel_Handler);
                  this.btn_open.removeEventListener(MouseEvent.CLICK,this.showPanel_Handler);
                  this.btn_open.setToolTip(Globalization.getString("hireHero.64"));
                  this.btn_hide.setToolTip(Globalization.getString("hireHero.64"));
               }
               else
               {
                  this.btn_hide.filters = [];
                  this.btn_open.filters = [];
                  this.btn_hide.addEventListener(MouseEvent.CLICK,this.hidePanel_Handler);
                  this.btn_open.addEventListener(MouseEvent.CLICK,this.showPanel_Handler);
                  this.btn_open.unSetToolTip();
                  this.btn_hide.unSetToolTip();
               }
            }
         }
      }
      
      private function showRuningEffect(param1:SpecialImgButton) : void
      {
         var _loc2_:MovieClip = AssetManager.getMc("RightLight50");
         _loc2_.x = 33;
         _loc2_.y = 33;
         param1 && param1.showEffect(_loc2_);
      }
      
      private function hideEffect(param1:SpecialImgButton) : void
      {
         param1 && param1.hideEffect();
      }
      
      public function showButton(param1:SpecialImgButton, param2:Function) : void
      {
         var _loc3_:int = this.buttons.indexOf(param1);
         if(_loc3_ == -1)
         {
            return;
         }
         if(param1.parent)
         {
            this.tweenComplete(_loc3_);
            return;
         }
         this._menuShowOver = param2;
         var _loc4_:Point = globalToLocal(new Point(Core.stgW / 2,Core.stgH / 2));
         param1.x = _loc4_.x;
         param1.y = _loc4_.y;
         Core.mainView.mouseChildren = false;
         Core.mainView.mouseEnabled = false;
         var _loc5_:MovieClip = AssetManager.getMc("MenuShowPlay_MC");
         _loc5_.x = _loc4_.x + param1.width / 2;
         _loc5_.y = _loc4_.y + param1.height / 2;
         this.s.addChild(_loc5_);
         this.playButtonMC(_loc5_,this.buttonShowPlayMC,_loc3_);
      }
      
      private function playButtonMC(param1:MovieClip, param2:Function = null, param3:Object = null) : void
      {
         var over:Function = null;
         var addPlay:Function = null;
         var mc:MovieClip = param1;
         var overFunc:Function = param2;
         var param:Object = param3;
         over = function():void
         {
            mc.addFrameScript(mc.totalFrames - 1,null);
            mc.stop();
            mc.parent && mc.parent.removeChild(mc);
         };
         addPlay = function():void
         {
            overFunc && overFunc(param);
         };
         mc.addFrameScript(mc.totalFrames - 1,over);
         mc.addFrameScript(mc.totalFrames - 10,addPlay);
      }
      
      private function buttonShowPlayMC(param1:int) : void
      {
         var _loc2_:DisplayObject = this.buttons[param1] as DisplayObject;
         this.s.addChild(_loc2_);
         var _loc3_:Point = this.getBtnCurPoint(param1);
         var _loc4_:Number = _loc3_.x;
         var _loc5_:Number = _loc3_.y;
         TweenLite.to(_loc2_,2,{
            "x":_loc4_,
            "y":_loc5_ - _loc2_.height,
            "delay":0.33,
            "onComplete":this.tweenComplete,
            "onCompleteParams":[param1]
         });
         var _loc6_:Number = 0;
         var _loc7_:int = int(this.buttons.length);
         var _loc8_:uint = 0;
         var _loc9_:Number = 0;
         var _loc10_:uint = param1 + 1;
         while(_loc10_ < _loc7_)
         {
            if(this.buttons[_loc10_].parent)
            {
               _loc6_ = this.buttons[_loc10_].x - _loc2_.width;
               if(Math.abs(_loc4_) > Core.stgW - 478)
               {
                  _loc8_++;
                  _loc6_ = 0 - _loc2_.width;
               }
               _loc9_ = this.curY + 70 * _loc8_ - this.buttons[_loc10_].height;
               _loc9_ = _loc9_ > this.buttons[_loc10_].y ? _loc9_ : Number(this.buttons[_loc10_].y);
               TweenLite.to(this.buttons[_loc10_],1,{
                  "x":_loc6_,
                  "y":_loc9_,
                  "delay":1
               });
            }
            _loc10_++;
         }
      }
      
      private function tweenComplete(param1:int) : void
      {
         var index:int = param1;
         var btn:SpecialImgButton = this.buttons[index] as SpecialImgButton;
         var mc:MovieClip = AssetManager.getMc("SpecialMenuAddMC");
         mc.x = btn.x + btn.width / 2 + 5;
         mc.y = btn.y + btn.height / 2 + 5;
         this.s.addChild(mc);
         this.playButtonMC(mc,function(param1:Object):void
         {
            param1.alpha = 1;
            _menuShowOver && _menuShowOver(param1);
         },btn);
         Core.mainView.mouseChildren = true;
         Core.mainView.mouseEnabled = true;
      }
      
      private function getBtnCurPoint(param1:int) : Point
      {
         if(param1 == 0)
         {
            return new Point(-this.buttons[param1].width,this.curY);
         }
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = int(this.buttons.length);
         var _loc5_:* = int(param1 - 1);
         while(_loc5_ >= 0)
         {
            if(Boolean(this.buttons[_loc5_]) && Boolean(this.buttons[_loc5_].parent))
            {
               _loc2_ = this.buttons[_loc5_].x - this.buttons[param1].width;
               _loc3_ = this.buttons[_loc5_].y + this.buttons[param1].height;
               if(Math.abs(_loc2_) > Core.stgW - 478)
               {
                  _loc2_ = -this.buttons[param1].width;
                  _loc3_ += 70;
               }
               break;
            }
            _loc5_--;
         }
         return new Point(_loc2_,_loc3_);
      }
      
      public function showFishMature() : void
      {
         if(Boolean(this._fishMatureImg) && Boolean(this._fishMatureImg.parent))
         {
            return;
         }
         this._fishMatureImg = UIManager.getUISkin("fishMature");
         this._fishMatureImg.x = this.btn_AllBlue.x + 20;
         this._fishMatureImg.y = this.btn_AllBlue.y + this.btn_AllBlue.height;
         this._fishMatureImg.visible = this.isShow;
         this.s.addChild(this._fishMatureImg);
         this.isShowFishImg = true;
      }
      
      public function hideFishMature() : void
      {
         if(this._fishMatureImg)
         {
            this._fishMatureImg.parent && this._fishMatureImg.parent.removeChild(this._fishMatureImg);
            this._fishMatureImg.dispose();
         }
         this.isShowFishImg = false;
      }
      
      public function showNpcTip() : void
      {
         if(Boolean(this.npcTip) && Boolean(this.npcTip.parent))
         {
            return;
         }
         this.npcTip = UIManager.getUISkin("npcTreasure");
         this.npcTip.x = this.stoneBtn.x + 25;
         this.npcTip.y = this.stoneBtn.y + this.stoneBtn.height;
         this.npcTip.visible = this.isShow;
         this.s.addChild(this.npcTip);
         this.idNpcTip = true;
      }
      
      public function hideNpcTip() : void
      {
         if(this.npcTip)
         {
            this.npcTip.parent && this.npcTip.parent.removeChild(this.npcTip);
            this.npcTip.dispose();
         }
         this.idNpcTip = false;
      }
      
      public function show(param1:Object) : void
      {
         this.showHandler && this.showHandler();
      }
      
      public function close() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(SpecialButtonMediator.NAME);
      }
   }
}

import flash.display.DisplayObject;
import mmo.ui.control.UISprite;

class PackageSprite extends UISprite
{
   
   private var num:int;
   
   public function PackageSprite()
   {
      super();
      this.num = 0;
   }
   
   override public function addChild(param1:DisplayObject) : DisplayObject
   {
      ++this.num;
      return super.addChild(param1);
   }
   
   override public function removeChild(param1:DisplayObject) : DisplayObject
   {
      --this.num;
      return super.removeChild(param1);
   }
   
   override public function get width() : Number
   {
      var _loc1_:Number = 0;
      if(this.num)
      {
         _loc1_ = getChildAt(0).width * this.num;
      }
      return _loc1_;
   }
   
   override public function get height() : Number
   {
      var _loc1_:Number = 0;
      if(this.num)
      {
         _loc1_ = 78;
      }
      return _loc1_;
   }
}
