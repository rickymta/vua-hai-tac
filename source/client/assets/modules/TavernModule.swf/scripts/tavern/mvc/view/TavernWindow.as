package tavern.mvc.view
{
   import flash.events.DataEvent;
   import game.data.MainData;
   import game.data.group.HeroData;
   import game.data.group.HeroDetailData;
   import game.manager.UIManager;
   import game.modules.guide.manager.GuideManager;
   import game.modules.guide.step.Step;
   import game.mvc.AppFacade;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import tavern.mvc.events.SelectedHeroEvent;
   import tavern.mvc.mediator.TavernMediator;
   import util.Globalization;
   
   public class TavernWindow extends PopUpWindow
   {
      
      public var tab:TabPane;
      
      private var heroList:HeroPanel;
      
      private var contentPane:HerosGroupPanel;
      
      private var heroInfoPane:HeroInfoPanel;
      
      private var _lineSpace:int = 5;
      
      private var _rowSpace:int = 3;
      
      public function TavernWindow()
      {
         super(734,464);
         this.isLive = false;
         setTitleImageData(UIManager.getUISkin("title_tavern").bitmapData);
         pane.y += 28;
         pane.x = 10;
         var _loc1_:UISkin = UIManager.getUISkin("tab_bg");
         pane.addChild(_loc1_);
         this.tab = new TabPane([Globalization.getString("tavern.9"),Globalization.getString("tavern.10")],0,80);
         this.tab.y = -8;
         this.tab.setTabVisible(1,false);
         pane.addChild(this.tab);
         _loc1_.setSize(320,this.tab.height);
         _loc1_.x = -6;
         _loc1_.y = -33;
         this.heroList = new HeroPanel();
         pane.addChild(this.heroList);
         this.heroList.addEventListener("leaveTeam",this.leaveTeamHandler);
         this.heroList.addEventListener(SelectedHeroEvent.SELECTED_HERO_CHANGE,this.selectedHeroChange_Handler);
         this.heroInfoPane = new HeroInfoPanel();
         this.heroInfoPane.x = 536;
         pane.addChild(this.heroInfoPane);
         this.contentPane = new HerosGroupPanel();
         this.contentPane.x = 142;
         pane.addChild(this.contentPane);
         this.contentPane.addEventListener(SelectedHeroEvent.SELECTED_HERO_CHANGE,this.selectedHeroChange_Handler);
         this.contentPane.addEventListener("EVENT_ACTIVE",this.activeHero_Handler);
         this.contentPane.addEventListener("EVENT_INVITE",this.inviteHero_Handler);
         this.initMediator();
      }
      
      private function initMediator() : void
      {
         AppFacade.instance.registerMediator(new TavernMediator(this));
      }
      
      private function leaveTeamHandler(param1:DataEvent) : void
      {
         dispatchEvent(param1);
      }
      
      private function inviteHero_Handler(param1:DataEvent) : void
      {
         dispatchEvent(param1);
      }
      
      private function activeHero_Handler(param1:DataEvent) : void
      {
         dispatchEvent(param1);
      }
      
      private function selectedHeroChange_Handler(param1:SelectedHeroEvent) : void
      {
         param1.stopImmediatePropagation();
         dispatchEvent(param1);
         if(param1.currentTarget == this.heroList)
         {
            this.contentPane.resetGlowFilter();
         }
         else
         {
            this.heroList.resetGlowFilter();
            if(this.tab.selectedIndex == HerosGroupPanel.invitePane)
            {
               GuideManager.getInstance().nextStep(Step.PUB,1);
            }
            else
            {
               GuideManager.getInstance().nextStep(Step.PUB,4);
            }
         }
      }
      
      public function setDefaultHeroInfo() : void
      {
         this.heroList.setDefaultHero(MainData.getInstance().groupData.roleModle.hid);
      }
      
      public function setHerosGroupData(param1:Array, param2:int, param3:Boolean = false) : void
      {
         this.contentPane.setData(param1,param2,param3);
      }
      
      public function updateActiveHeroStatus(param1:int) : void
      {
         this.contentPane.updateActiveHeroStatus(param1);
      }
      
      public function setHerosListData(param1:Array, param2:int) : void
      {
         this.heroList.setData(param1,param2);
         this.setDefaultHeroInfo();
      }
      
      public function setHeroInfo(param1:HeroData) : void
      {
         this.heroInfoPane.setInfo(param1 as HeroDetailData);
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         this.heroList.resetUIboxSpace();
      }
      
      override public function close() : void
      {
         this.tab.selectedIndex = 0;
         super.close();
      }
      
      override public function dispose() : void
      {
         this.contentPane.time.stop();
         this.contentPane.time = null;
         super.dispose();
         AppFacade.instance.removeMediator(TavernMediator.NAME);
      }
   }
}

