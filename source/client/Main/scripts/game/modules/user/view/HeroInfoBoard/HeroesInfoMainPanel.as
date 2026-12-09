package game.modules.user.view.HeroInfoBoard
{
   import flash.events.Event;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.group.HeroDetailData;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.manager.UIManager;
   import game.modules.guide.manager.GuideManager;
   import game.modules.guide.step.Step;
   import game.modules.user.mediator.HeroBagEquipmentsOfFrendsPanelMediator;
   import game.modules.user.mediator.HeroListOFriendsPanelMediator;
   import game.modules.user.mediator.HeroPreciousPannelMediator;
   import game.modules.user.mediator.HeroPropertyOfFriendsPanelMediator;
   import game.modules.user.mediator.HeroesInfoMediator;
   import game.modules.user.model.PageInfoADT;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.precious.HeroPreciousePage;
   import game.modules.user.view.RoleFriendsHeroesBoard;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.customTooltip.CustomToolTipManager;
   import mmo.ui.control.infoMC.IconInfoMC;
   import mmo.ui.control.menu.Menu;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.TabEvent;
   import util.DisplayHelper;
   import util.Globalization;
   
   public class HeroesInfoMainPanel extends PopUpWindow
   {
      
      public static const NAME:String = "module_role_heroesPannel";
      
      public var tabBar:TabPane;
      
      private var _heroInfoPage:RoleFriendsHeroesBoard;
      
      private var _tabBarButtonSkin:UISkin;
      
      private var _showAt:int = 0;
      
      private var _refreshMax:uint;
      
      private var _refreshCurrent:uint;
      
      private var _refreshList:Array;
      
      private var _selectedIndex:int = -1;
      
      public function HeroesInfoMainPanel()
      {
         super(757,488);
         if(!AppFacade.instance.hasMediator(HeroesInfoMediator.NAME))
         {
            AppFacade.instance.registerMediator(new HeroesInfoMediator(this));
         }
         setTitleImageData(UIManager.getUISkin("title_friends").bitmapData);
         this._tabBarButtonSkin = UIManager.getUISkin("tab_bg");
         this._tabBarButtonSkin.width = 326;
         this._tabBarButtonSkin.x = -1;
         this._tabBarButtonSkin.y = 3;
         pane.addChild(this._tabBarButtonSkin);
         this.isLive = true;
         this.allowDrag = true;
      }
      
      override public function show(param1:Object) : void
      {
         if(!this.tabBar)
         {
            this._heroInfoPage = new RoleFriendsHeroesBoard();
            this._heroInfoPage.y = 20;
            this._heroInfoPage.x = 5;
            pane.addChild(this._heroInfoPage);
            this.tabBar = new TabPane([Globalization.getString("button.2"),Globalization.getString("treasureItem.5"),Globalization.getString("hero.72"),Globalization.getString("hero.162")],0,66);
            this.tabBar.addEventListener(TabEvent.Tab_IndexChange,this.onTabBarChange);
            this.tabBar.addToTab(new HeroPreciousePage(),2);
         }
         this.tabBar.y = 20;
         this.tabBar.x = 5;
         pane.addChild(this.tabBar);
         super.show(param1);
         var _loc2_:HeroesInfoMediator = AppFacade.instance.retrieveMediator(HeroesInfoMediator.NAME) as HeroesInfoMediator;
         if(int(param1) >= 0 || int(param1) <= 2)
         {
            this._showAt = int(param1);
         }
         else
         {
            this._showAt = 0;
         }
         _loc2_.checkData(this.onDataComplete);
      }
      
      public function showTreasure() : void
      {
         this.tabBar.setTabVisible(1,true);
      }
      
      public function showElement() : void
      {
         this.tabBar.setTabVisible(3,true);
      }
      
      private function onDataComplete() : void
      {
         (AppFacade.instance.retrieveMediator(HeroListOFriendsPanelMediator.NAME) as HeroListOFriendsPanelMediator).setViewComponent(this._heroInfoPage.controlUI);
         (AppFacade.instance.retrieveMediator(HeroBagEquipmentsOfFrendsPanelMediator.NAME) as HeroBagEquipmentsOfFrendsPanelMediator).setViewComponent(this._heroInfoPage.controlUI);
         (AppFacade.instance.retrieveMediator(HeroPropertyOfFriendsPanelMediator.NAME) as HeroPropertyOfFriendsPanelMediator).setViewComponent(this._heroInfoPage);
         this.sendRefreshHeroListNotifacation();
         AppFacade.instance.sendNotification(HeroesInfoMediator.REFRESH_HERO_BAG);
         if(this.tabBar.selectedIndex != this._showAt)
         {
            this.tabBar.selectedIndex = this._showAt;
            this.sendRefreshHeroListNotifacation();
            AppFacade.instance.sendNotification(HeroesInfoMediator.REFRESH_HERO_BAG);
         }
         if(this._showAt == 0)
         {
            GuideManager.getInstance().getRunningGuide(Step.FRIEND,this);
         }
         var _loc1_:HeroesInfoMediator = AppFacade.instance.retrieveMediator(HeroesInfoMediator.NAME) as HeroesInfoMediator;
         if(_loc1_.refresh)
         {
            _loc1_.refresh = false;
            this.refreshAllHeroesData();
         }
         this.tabBar.setTabVisible(1,MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step45));
         this.tabBar.setTabVisible(3,MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step61));
      }
      
      private function refreshAllHeroesData() : void
      {
         this._refreshCurrent = 0;
         this._refreshList = MainData.getInstance().groupData.list;
         this._refreshMax = this._refreshList.length;
         this.stage.addEventListener(Event.ENTER_FRAME,this.onRefresh);
      }
      
      private function sendRefreshHeroListNotifacation(param1:PageInfoADT = null) : void
      {
         if(param1 as PageInfoADT == null)
         {
            param1 = new PageInfoADT();
         }
         AppFacade.instance.sendNotification(HeroesInfoMediator.REFRESH_HERO_FRIENDS_LIST,param1);
      }
      
      private function onRefresh(param1:*) : void
      {
         var _loc2_:HeroDetailData = null;
         var _loc3_:HeroListOFriendsPanelMediator = null;
         if(this._refreshCurrent < this._refreshMax)
         {
            _loc2_ = this._refreshList[this._refreshCurrent] as HeroDetailData;
            if(_loc2_)
            {
               _loc2_.refreshData();
            }
         }
         else if(this.stage)
         {
            this.stage.removeEventListener(Event.ENTER_FRAME,this.onRefresh);
            _loc3_ = AppFacade.instance.retrieveMediator(HeroListOFriendsPanelMediator.NAME) as HeroListOFriendsPanelMediator;
            if(_loc3_ != null)
            {
               this.sendRefreshHeroListNotifacation(_loc3_.pageInfoADT);
            }
         }
         ++this._refreshCurrent;
      }
      
      protected function onTabBarChange(param1:Event) : void
      {
         var _loc2_:HeroPreciousPannelMediator = null;
         var _loc4_:HeroListOFriendsPanelMediator = null;
         var _loc5_:PageInfoADT = null;
         param1.stopImmediatePropagation();
         this._heroInfoPage.controlUI.showBtns(this.tabBar.selectedIndex);
         switch(this.tabBar.selectedIndex)
         {
            case 0:
               this._heroInfoPage.visible = true;
               this._heroInfoPage.skinLayer.visible = true;
               this._heroInfoPage.elementSkinLayer.visible = false;
               this._heroInfoPage.skinLayer.bagEquipmentBackSkin.tileString = Globalization.getString("hero.10");
               GuideManager.getInstance().getRunningGuide(Step.FRIEND,this);
               if(this._selectedIndex == 2)
               {
                  _loc2_ = AppFacade.instance.retrieveMediator(HeroPreciousPannelMediator.NAME) as HeroPreciousPannelMediator;
                  this.sendRefreshHeroListNotifacation(_loc2_.pageInfoADT);
               }
               if(this._selectedIndex != 0)
               {
                  AppFacade.instance.sendNotification(HeroesInfoMediator.REFRESH_HERO_BAG);
               }
               break;
            case 1:
               this._heroInfoPage.visible = true;
               this._heroInfoPage.skinLayer.visible = true;
               this._heroInfoPage.elementSkinLayer.visible = false;
               this._heroInfoPage.skinLayer.bagEquipmentBackSkin.tileString = Globalization.getString("treasureItem.6");
               if(this._selectedIndex == 2)
               {
                  _loc2_ = AppFacade.instance.retrieveMediator(HeroPreciousPannelMediator.NAME) as HeroPreciousPannelMediator;
                  this.sendRefreshHeroListNotifacation(_loc2_.pageInfoADT);
               }
               if(this._selectedIndex != 1)
               {
                  AppFacade.instance.sendNotification(HeroesInfoMediator.REFRESH_HERO_BAG);
               }
               break;
            case 2:
               this._heroInfoPage.visible = false;
               _loc4_ = AppFacade.instance.retrieveMediator(HeroListOFriendsPanelMediator.NAME) as HeroListOFriendsPanelMediator;
               if(_loc4_)
               {
                  _loc5_ = _loc4_.pageInfoADT;
                  AppFacade.instance.sendNotification(HeroPreciousPannelMediator.HeroPreciousPannelHeroListRefresh,_loc5_);
               }
               AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this);
               break;
            case 3:
               this._heroInfoPage.visible = true;
               this._heroInfoPage.skinLayer.visible = false;
               this._heroInfoPage.elementSkinLayer.visible = true;
               this._heroInfoPage.elementSkinLayer.bagEquipmentBackSkin.tileString = Globalization.getString("hero.163");
               if(this._selectedIndex == 2)
               {
                  _loc2_ = AppFacade.instance.retrieveMediator(HeroPreciousPannelMediator.NAME) as HeroPreciousPannelMediator;
                  this.sendRefreshHeroListNotifacation(_loc2_.pageInfoADT);
               }
               if(this._selectedIndex != 3)
               {
                  AppFacade.instance.sendNotification(HeroesInfoMediator.REFRESH_HERO_BAG);
               }
         }
         this._selectedIndex = this.tabBar.selectedIndex;
         var _loc3_:HeroesInfoMediator = AppFacade.instance.retrieveMediator(HeroesInfoMediator.NAME) as HeroesInfoMediator;
         if(_loc3_.refresh)
         {
            _loc3_.refresh = false;
            this.refreshAllHeroesData();
         }
      }
      
      override public function close() : void
      {
         var _loc1_:int = GameScene.getCurrentScene();
         if(_loc1_ == GameScene.PIRATE_ARENA_BATTLE)
         {
            AppFacade.instance.sendNotification(NoticeConst.SEND_BULLFIGHTARENACHANGEFORMATION);
         }
         GuideManager.getInstance().nextStep(Step.FRIEND);
         AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this);
         super.close();
         Menu.hide();
         IconInfoMC.hide();
      }
      
      override public function dispose() : void
      {
         super.dispose();
         if(this.tabBar)
         {
            this.tabBar.removeEventListener(TabEvent.Tab_IndexChange,this.onTabBarChange);
            DisplayHelper.removeFromStage(this.tabBar);
            this.tabBar.dispose();
            this.tabBar = null;
         }
         if(this._heroInfoPage)
         {
            DisplayHelper.removeFromStage(this._heroInfoPage);
            this._heroInfoPage.dispose();
            this._heroInfoPage = null;
         }
         CustomToolTipManager.instance.releaseTipData();
      }
      
      override public function get posHeight() : Number
      {
         return 488;
      }
   }
}

