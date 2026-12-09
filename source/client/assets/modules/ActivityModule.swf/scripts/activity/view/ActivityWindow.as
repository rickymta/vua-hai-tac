package activity.view
{
   import activity.data.PeakFightGLData;
   import activity.manager.ActivityConfigs;
   import activity.mediators.ActivityMediator;
   import activity.proxy.ActivityStrideBattleProxy;
   import activity.view.activityItem.BaseActicityItem;
   import activity.view.activityItem.BattleFieldActivityItem;
   import activity.view.activityItem.BlackShopActItem;
   import activity.view.activityItem.BoatActivityItem;
   import activity.view.activityItem.BossActivityItem;
   import activity.view.activityItem.CardActivityItem;
   import activity.view.activityItem.GuildActivityItem;
   import activity.view.activityItem.GuildDefendItem;
   import activity.view.activityItem.KingActivityItem;
   import activity.view.activityItem.PeakFightActivityItem;
   import activity.view.activityItem.PirateArenaItem;
   import activity.view.activityItem.StrongWorldFightActivityItem;
   import activity.view.activityItem.TeamActivityItem;
   import activity.view.mc.ActivityIcon;
   import activity.view.mc.ActivityUI;
   import activity.view.win.pirateBattle.HonourShopWin;
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.data.MainData;
   import game.events.PageNavigatorEvent;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.modules.activity.proxy.ActivityGuildProxy;
   import game.modules.pointExchange.view.ShopExchangeWin;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.xmlParsers.activity.ActivityManager;
   import game.xmlParsers.activity.ActivityType;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class ActivityWindow extends PopUpWindow
   {
      
      public static const NAME:String = "ActivityWindow";
      
      private var _dailyIcon:ActivityIcon;
      
      private var _selectIcon:ActivityIcon;
      
      private var _selectActivityItem:BaseActicityItem;
      
      private var _activityUI:ActivityUI;
      
      private var _dataNum:int = 0;
      
      public var isSaveFormationb:Boolean = true;
      
      private var _closeSelIcon:ActivityIcon;
      
      public function ActivityWindow()
      {
         super(680,480);
         this.isLive = true;
         this._activityUI = new ActivityUI();
         this._activityUI.x = 10;
         pane.addChild(this._activityUI);
         this._activityUI.clickIconHandler = this.onIconMouseClick;
         this._activityUI.pageBtn.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChangeHandler);
         AppFacade.instance.registerMediator(new ActivityMediator(this));
         this.closeHander = this.closeWinHandler;
      }
      
      public function clearItemBtns() : void
      {
         this._activityUI.clearActivityItem();
      }
      
      public function showWinHandler(param1:Object = null) : void
      {
         var _loc2_:int = 0;
         if(param1 == "liveness")
         {
            _loc2_ = 10;
         }
         else if(param1 == "guildwar")
         {
            _loc2_ = 12;
         }
         else if(param1 == "serverChallenge")
         {
            _loc2_ = 9;
         }
         else if(param1 == "worldTree")
         {
            _loc2_ = 11;
         }
         else if(param1 == "boat")
         {
            _loc2_ = 15;
         }
         else if(param1 == "pirateFight")
         {
            _loc2_ = 14;
         }
         else if(param1 == "pirateArena")
         {
            _loc2_ = 16;
         }
         else if(param1 == "blackShop")
         {
            _loc2_ = 20;
         }
         else if(param1 == "peakFight_applyWin" || param1 == "peakFight")
         {
            _loc2_ = 21;
         }
         this._activityUI.initActicityList(_loc2_);
         this._activityUI.setActivityData();
         this.updateIconStatus(String(param1));
         if(Boolean(this._closeSelIcon) && this._closeSelIcon != this._selectIcon)
         {
            this._closeSelIcon.selected = false;
         }
         if(param1 == "peakFight_applyWin")
         {
            this.showPeakFightApplyWin();
         }
      }
      
      public function showPeakFightApplyWin() : void
      {
         if(!this._selectActivityItem)
         {
            return;
         }
         var _loc1_:PeakFightActivityItem = this._selectActivityItem as PeakFightActivityItem;
         _loc1_.initBtnUI();
         _loc1_.openPeakFightApplyWin();
      }
      
      private function showAssignActi(param1:int) : void
      {
         this._selectIcon = this._activityUI.getIconById(param1);
         if(this._selectIcon == null)
         {
            this._selectIcon = this._activityUI.getIconById(1);
            return;
         }
         var _loc2_:Boolean = this._activityUI.getPage(param1);
         if(!_loc2_)
         {
            this._activityUI.pageBtn.dispatchEvent(new PageNavigatorEvent(PageNavigatorEvent.PAGE_CHANGE,this._activityUI.pageBtn.currentPage));
         }
      }
      
      private function updateIconStatus(param1:String = "") : void
      {
         var _loc2_:BaseActicityItem = null;
         var _loc3_:ActivityIcon = null;
         var _loc4_:Boolean = false;
         var _loc16_:ActivityStrideBattleProxy = null;
         var _loc5_:Vector.<BaseActicityItem> = this._activityUI.activityList;
         var _loc6_:int = int(_loc5_.length);
         var _loc7_:Array = this._activityUI.iconList;
         var _loc8_:int = int(this._activityUI.pageBtn.currentPage);
         var _loc9_:int = 10;
         var _loc10_:int = 40;
         var _loc11_:int = 0;
         var _loc12_:int = (_loc8_ - 1) * ActivityConfigs.ACTIVITY_LIST_MAX;
         var _loc13_:int = _loc8_ * ActivityConfigs.ACTIVITY_LIST_MAX;
         var _loc14_:Array = ActivityManager.NEED_EFFECT_ACTI;
         this._selectIcon = _loc7_[0];
         var _loc15_:int = _loc12_;
         while(_loc15_ < _loc13_)
         {
            if(_loc15_ < _loc6_)
            {
               _loc3_ = _loc7_[_loc15_ % ActivityConfigs.ACTIVITY_LIST_MAX];
               _loc2_ = _loc5_[_loc15_];
               if(_loc2_)
               {
                  _loc4_ = Boolean(_loc2_.activityData.isActive());
                  if(_loc2_.activityData.id == 20 && Boolean(MainData.getInstance().blackShopData.IsShopExist()))
                  {
                     this._dailyIcon = _loc3_;
                     this._selectIcon = this._dailyIcon;
                     this.blackShopBtnUpdata();
                  }
                  if(_loc4_ && _loc2_.activityData.type == 0)
                  {
                     if(int(_loc2_.activityData.action) == 1)
                     {
                        this._dailyIcon = _loc3_;
                        this._selectIcon = this._dailyIcon;
                        AppFacade.instance.sendNotification(NoticeConst.CS_BOSS_CANTERCHECK,_loc2_.activityData.actionID);
                     }
                  }
                  else if(_loc4_ && _loc14_.indexOf(_loc2_.activityData.type) != -1)
                  {
                     _loc16_ = AppFacade.instance.retrieveProxy(ActivityStrideBattleProxy.NAME) as ActivityStrideBattleProxy;
                     if(_loc2_.activityData.type == ActivityType.STRIDE_BOAT_BATTLE)
                     {
                        if(_loc16_.boatServerId > 0)
                        {
                           this._selectIcon = _loc3_;
                           _loc3_.activeEffect = true;
                        }
                     }
                     else if(_loc2_.activityData.type == ActivityType.PIRATE_ARENA_BATTLE)
                     {
                        if(_loc16_.pirateArenaServerId > 0)
                        {
                           this._selectIcon = _loc3_;
                           _loc3_.activeEffect = true;
                        }
                     }
                     else
                     {
                        this._selectIcon = _loc3_;
                        _loc3_.activeEffect = true;
                     }
                  }
                  if(_loc3_.visible)
                  {
                     _loc3_.x = _loc9_ + _loc11_ % 2 * 60;
                     _loc3_.y = _loc10_ + int(_loc11_ / 2) * 60;
                     _loc11_++;
                  }
               }
            }
            _loc15_ += 1;
         }
         if(param1 == "liveness")
         {
            this.showAssignActi(10);
         }
         else if(param1 == "guildwar")
         {
            this.showAssignActi(12);
         }
         else if(param1 == "serverChallenge")
         {
            this.showAssignActi(9);
         }
         else if(param1 == "worldTree")
         {
            this.showAssignActi(11);
         }
         else if(param1 == "boat")
         {
            this.showAssignActi(15);
         }
         else if(param1 == "pirateFight")
         {
            this.showAssignActi(14);
         }
         else if(param1 == "pirateArena")
         {
            this.showAssignActi(16);
         }
         else if(param1 == "blackShop")
         {
            this.showAssignActi(20);
         }
         else if(param1 == "peakFight_applyWin" || param1 == "peakFight")
         {
            this.showAssignActi(21);
         }
         if(this._selectIcon != null)
         {
            this._selectIcon.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
         }
      }
      
      private function onIconMouseClick(param1:ActivityIcon) : void
      {
         if(this._selectIcon != null)
         {
            this._selectIcon.selected = false;
            this._selectIcon.activityItem.removeBtns();
         }
         this._selectIcon = param1;
         this._selectIcon.selected = true;
         this._selectActivityItem = this._activityUI.getActivityItemById(this._selectIcon.id);
         if(this._selectActivityItem)
         {
            this._activityUI.setActicityInfo(this._selectActivityItem);
            this._selectActivityItem.showBtns();
            this._activityUI.addBtns(this._selectActivityItem);
         }
         if(this._selectActivityItem is BattleFieldActivityItem)
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_TOGET_BATTLEFIGHT_INFO,{"openWin":false});
         }
         if(this._selectActivityItem is GuildDefendItem)
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_GUILD_DEFEND_INIT,{"openWin":false});
         }
         if(this._selectActivityItem is StrongWorldFightActivityItem)
         {
            this.strongWorldSaveFormation(this.isSaveFormationb);
         }
         if(this._selectActivityItem is PeakFightActivityItem)
         {
            this.peakFightRefreshBtn();
         }
      }
      
      private function onPageChangeHandler(param1:PageNavigatorEvent) : void
      {
         if(this._selectIcon != null)
         {
            this._selectIcon.selected = false;
            this._selectIcon.activityItem.removeBtns();
         }
         this._activityUI.setActivityData();
         this.updateIconStatus();
      }
      
      public function setBtnEnabled(param1:Array) : void
      {
         if(this._selectIcon.type != 0)
         {
            return;
         }
         if(this._dailyIcon != null)
         {
            this._dailyIcon.activeEffect = param1[0];
         }
         if(this._selectIcon == this._dailyIcon)
         {
            this._selectIcon.activityItem.updateJoinBtnStatus(param1[0]);
         }
      }
      
      public function setGuildDefendObj(param1:Object) : void
      {
         if(!this._selectActivityItem)
         {
            return;
         }
         if(this._selectActivityItem is GuildDefendItem)
         {
            (this._selectActivityItem as GuildDefendItem).autoJoin = param1;
         }
      }
      
      public function setBattleFightObj(param1:Object) : void
      {
         if(!this._selectActivityItem)
         {
            return;
         }
         if(this._selectActivityItem is BattleFieldActivityItem)
         {
            (this._selectActivityItem as BattleFieldActivityItem).currentBossSetting = param1;
         }
      }
      
      public function openBattleFightSet() : void
      {
         if(!this._selectActivityItem)
         {
            return;
         }
         if(this._selectActivityItem is BattleFieldActivityItem)
         {
            (this._selectActivityItem as BattleFieldActivityItem).openSetWin();
         }
      }
      
      public function setBossBot(param1:Object) : void
      {
         if(!this._selectActivityItem)
         {
            return;
         }
         if(this._selectActivityItem is BossActivityItem)
         {
            (this._selectActivityItem as BossActivityItem).currentBossSetting = param1;
         }
      }
      
      public function bossLineSaveSuccess() : void
      {
         if(!this._selectActivityItem)
         {
            return;
         }
         if(this._selectActivityItem is BossActivityItem)
         {
            (this._selectActivityItem as BossActivityItem).autoJoinWin.isCanClick = true;
         }
      }
      
      public function strongWorldSaveFormation(param1:Boolean) : void
      {
         if(!this._selectActivityItem)
         {
            return;
         }
         if(this._selectActivityItem is StrongWorldFightActivityItem)
         {
            if(param1)
            {
               (this._selectActivityItem as StrongWorldFightActivityItem).saveFightBtn.text = Globalization.getString("peeknessFight.12");
               (this._selectActivityItem as StrongWorldFightActivityItem).saveFightBtn.enabled = false;
               if(this._selectActivityItem.activityData.isActive())
               {
                  (this._selectActivityItem as StrongWorldFightActivityItem).saveFightBtn.enabled = true;
                  (this._selectActivityItem as StrongWorldFightActivityItem).saveFightBtn.filters = [FilterLib.enbaleFilter];
                  (this._selectActivityItem as StrongWorldFightActivityItem).saveFightBtn.setToolTip(Globalization.getString("peeknessFight.24"));
                  (this._selectActivityItem as StrongWorldFightActivityItem).removeSaveHandler(true);
               }
            }
            else
            {
               (this._selectActivityItem as StrongWorldFightActivityItem).saveFightBtn.text = Globalization.getString("peeknessFight.10");
               (this._selectActivityItem as StrongWorldFightActivityItem).saveFightBtn.enabled = true;
            }
            if(!this._selectActivityItem.activityData.isActive())
            {
               (this._selectActivityItem as StrongWorldFightActivityItem).saveFightBtn.text = Globalization.getString("peeknessFight.10");
               (this._selectActivityItem as StrongWorldFightActivityItem).saveFightBtn.enabled = true;
            }
         }
      }
      
      public function peakFightRefreshBtn() : void
      {
         var _loc1_:PeakFightActivityItem = null;
         if(!this._selectActivityItem)
         {
            return;
         }
         if(this._selectActivityItem is PeakFightActivityItem)
         {
            _loc1_ = this._selectActivityItem as PeakFightActivityItem;
            _loc1_.initBtnUI();
         }
      }
      
      public function peakFightShowUpdateBattleInfo(param1:Object) : void
      {
         var _loc2_:String = null;
         var _loc3_:TextFormat = null;
         if(param1 == null)
         {
            return;
         }
         if(param1)
         {
            _loc2_ = PeakFightGLData.battle_update_ok;
            _loc3_ = TextFormatLib.greenbig_14px;
         }
         else
         {
            _loc2_ = PeakFightGLData.battle_update_fail;
            _loc3_ = TextFormatLib.format_0xFF0000_14px;
         }
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":_loc2_,
            "textFormat":_loc3_
         });
      }
      
      public function peakFIghtHandleApplySuccess(param1:String, param2:Object) : void
      {
         var _loc3_:String = null;
         if(param2 == null)
         {
            return;
         }
         if(param2 == "noplace")
         {
            _loc3_ = PeakFightGLData.not_sign_personOver;
            this.closeApplyWin(_loc3_,false);
            return;
         }
         if(param2 == "signfailed")
         {
            _loc3_ = PeakFightGLData.sign_fail_again;
            this.closeApplyWin(_loc3_,false);
            return;
         }
         this.handleItem(param2);
         this.getPeakFightActItem().peakFightApplyBtn(true);
         this.getPeakFightActItem().isFirstApplyOk = true;
         switch(param1)
         {
            case NoticeConst.SC_GET_WORLDFIGHT_SIGNUP_ADANCE:
               _loc3_ = PeakFightGLData.sign_special_ok;
               break;
            case NoticeConst.SC_GET_WORLDFIGHT_SIGNUP_NORMAL:
               _loc3_ = PeakFightGLData.sign_special_ok;
         }
         this.closeApplyWin(_loc3_);
      }
      
      private function closeApplyWin(param1:String, param2:Boolean = true) : void
      {
         var _loc3_:TextFormat = null;
         this.closePeakFightApplyWin();
         if(param2)
         {
            _loc3_ = TextFormatLib.format_verdana_0x00FF00_14px;
         }
         else
         {
            _loc3_ = TextFormatLib.format_0xFF0000_14px;
         }
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":param1,
            "textFormat":_loc3_
         });
      }
      
      private function handleItem(param1:Object) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:Item = null;
         for(_loc2_ in param1)
         {
            if(param1[_loc2_])
            {
               _loc3_ = ItemFactory.creatItem(param1[_loc2_]);
               MainData.getInstance().bagData.setGridItem(_loc2_,_loc3_);
            }
         }
      }
      
      public function enterHonourShop(param1:Number) : void
      {
         if(!this._selectActivityItem)
         {
            return;
         }
         var _loc2_:BattleFieldActivityItem = this._selectActivityItem as BattleFieldActivityItem;
         if(!_loc2_)
         {
            return;
         }
         _loc2_.honourShopWin.updateIntegral(param1);
         _loc2_.honourShopWin.setExchangeItemData();
      }
      
      public function exchangeHonourShop(param1:Number, param2:int, param3:int) : void
      {
         if(!this._selectActivityItem)
         {
            return;
         }
         var _loc4_:BattleFieldActivityItem = this._selectActivityItem as BattleFieldActivityItem;
         if(!_loc4_)
         {
            return;
         }
         _loc4_.honourShopWin.updateIntegral(param1);
         _loc4_.honourShopWin.updateExchangeTimes(param2,param3);
      }
      
      public function kingApplyUpdate() : void
      {
         if(!this._selectActivityItem)
         {
            return;
         }
         var _loc1_:KingActivityItem = this._selectActivityItem as KingActivityItem;
         if(!_loc1_)
         {
            return;
         }
         _loc1_.showBtns();
      }
      
      public function kingGetPrizeUpdate() : void
      {
         if(!this._selectActivityItem)
         {
            return;
         }
         var _loc1_:KingActivityItem = this._selectActivityItem as KingActivityItem;
         if(!_loc1_)
         {
            return;
         }
         _loc1_.stridePrizeWin.updateWin();
      }
      
      public function setCardPrizeBtn(param1:Boolean) : void
      {
         var _loc2_:CardActivityItem = this._activityUI.getActivityItemById(10) as CardActivityItem;
         if(!_loc2_)
         {
            return;
         }
         _loc2_.updateCardPrizeBtn(param1);
      }
      
      public function guildApplyUpdate() : void
      {
         if(!this._selectActivityItem)
         {
            return;
         }
         var _loc1_:GuildActivityItem = this._selectActivityItem as GuildActivityItem;
         if(!_loc1_)
         {
            return;
         }
         _loc1_.showBtns();
         _loc1_.x = 490 - _loc1_.diffX;
      }
      
      public function guildGetPrizeUpdate() : void
      {
         if(!this._selectActivityItem)
         {
            return;
         }
         var _loc1_:GuildActivityItem = this._selectActivityItem as GuildActivityItem;
         if(!_loc1_)
         {
            return;
         }
         _loc1_.guildPrizeWin.updatePrizeBtn();
      }
      
      public function guildMemberUpdate() : void
      {
         if(!this._selectActivityItem)
         {
            return;
         }
         var _loc1_:GuildActivityItem = this._selectActivityItem as GuildActivityItem;
         if(!_loc1_)
         {
            return;
         }
         _loc1_.guildBtns.updateBattleMemberBtn();
      }
      
      public function updateTeamBattleBtn() : void
      {
         if(!this._selectActivityItem)
         {
            return;
         }
         var _loc1_:TeamActivityItem = this._selectActivityItem as TeamActivityItem;
         if(!_loc1_)
         {
            return;
         }
         _loc1_.showBtns();
      }
      
      public function updateBoatBattleBtn() : void
      {
         var _loc1_:BoatActivityItem = this._activityUI.getActivityItemById(15) as BoatActivityItem;
         if(!_loc1_)
         {
            return;
         }
         var _loc2_:ActivityStrideBattleProxy = AppFacade.instance.retrieveProxy(ActivityStrideBattleProxy.NAME) as ActivityStrideBattleProxy;
         _loc1_.updateApplyBtnStatus(_loc2_.boatIsApply);
      }
      
      public function updatePirateArenaBtn() : void
      {
         var _loc1_:PirateArenaItem = this._activityUI.getActivityItemById(16) as PirateArenaItem;
         if(!_loc1_)
         {
            return;
         }
         var _loc2_:ActivityStrideBattleProxy = AppFacade.instance.retrieveProxy(ActivityStrideBattleProxy.NAME) as ActivityStrideBattleProxy;
         _loc1_.updateApplyBtnStatus(_loc2_.pirateArenaIsApply);
      }
      
      public function blackShopBtnUpdata() : void
      {
         if(this._selectActivityItem is BossActivityItem)
         {
            this._selectActivityItem.removeBtns();
         }
         var _loc1_:BlackShopActItem = this._activityUI.getActivityItemById(20) as BlackShopActItem;
         if(!_loc1_)
         {
            return;
         }
         if(this._selectIcon.type == 17)
         {
            if(this._dailyIcon != null)
            {
               if(MainData.getInstance().blackShopData.IsShopExist())
               {
                  this._dailyIcon.activeEffect = true;
               }
            }
            if(this._selectIcon == this._dailyIcon)
            {
               _loc1_.showBtns();
            }
         }
      }
      
      public function closePeakFightApplyWin() : void
      {
         if(!this.getPeakFightActItem())
         {
            return;
         }
         this.getPeakFightActItem().closePeakFIghtApplyWin();
      }
      
      public function showWinnerWin(param1:Object) : void
      {
         if(!this.getPeakFightActItem())
         {
            return;
         }
         if(!param1)
         {
            return;
         }
         this.getPeakFightActItem().showWinnerWin(param1);
      }
      
      public function getPeakFightActItem() : PeakFightActivityItem
      {
         var _loc1_:PeakFightActivityItem = this._activityUI.getActivityItemById(21) as PeakFightActivityItem;
         if(!_loc1_)
         {
            return null;
         }
         return _loc1_;
      }
      
      private function closeWinHandler() : void
      {
         this._activityUI.activityList.length = 0;
         if(this._selectIcon)
         {
            this._closeSelIcon = this._selectIcon;
         }
         if(PopUpCenter.containsWin(HonourShopWin.NAME))
         {
            PopUpCenter.removePopUp(HonourShopWin.NAME);
         }
         if(PopUpCenter.containsWin(ShopExchangeWin.EXCHANGE_WIN_NAME))
         {
            PopUpCenter.removePopUp(ShopExchangeWin.EXCHANGE_WIN_NAME);
         }
         var _loc1_:ActivityGuildProxy = AppFacade.instance.retrieveProxy(ActivityGuildProxy.NAME) as ActivityGuildProxy;
         if(_loc1_)
         {
            _loc1_.guildInfoIsBack = false;
         }
         this._dataNum = 0;
      }
      
      override public function get posHeight() : Number
      {
         return 470;
      }
      
      public function get dataNum() : int
      {
         return this._dataNum;
      }
      
      public function set dataNum(param1:int) : void
      {
         this._dataNum = param1;
      }
   }
}

