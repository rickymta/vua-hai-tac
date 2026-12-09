package objectInfo.mvc.view
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.TabEvent;
   import objectInfo.mvc.mediator.SeeObjectInfoMediator;
   import util.Globalization;
   
   public class SeeObjectInfoWin extends PopUpWindow
   {
      
      private var _tabPane:TabPane;
      
      public var userPane:SeeUserInfoPanel;
      
      public var heroesPane:SeeHeroesPanel;
      
      private var _tab_bg:UISkin;
      
      public function SeeObjectInfoWin()
      {
         super(605,410);
         this._tab_bg = UIManager.getUISkin("tab_bg");
         this._tab_bg.x = -2;
         this._tab_bg.y = -5;
         pane.addChild(this._tab_bg);
         this._tabPane = new TabPane([Globalization.getString("seeObj.9"),Globalization.getString("copy.3"),Globalization.getString("treasureItem.5"),Globalization.getString("hero.162")],0,60);
         this._tabPane.y = 20;
         pane.addChild(this._tabPane);
         this._tab_bg.setSize(340,this._tabPane.height);
         this.userPane = new SeeUserInfoPanel();
         this.userPane.y = 10;
         this.userPane.x = 5;
         this._tabPane.addToTab(this.userPane,0);
         this.heroesPane = new SeeHeroesPanel();
         this.heroesPane.x = 5;
         this.heroesPane.y = 23;
         this.heroesPane.visible = false;
         pane.addChild(this.heroesPane);
         this._tabPane.setTabVisible(0,true);
         AppFacade.instance.registerMediator(new SeeObjectInfoMediator(this));
         addEventListener(MouseEvent.MOUSE_DOWN,this.clickHandler);
         this._tabPane.addEventListener(TabEvent.Tab_IndexChange,this.changeTabHandler);
      }
      
      private function changeTabHandler(param1:Event) : void
      {
         if(this._tabPane.selectedIndex == 1 || this._tabPane.selectedIndex == 2 || this._tabPane.selectedIndex == 3)
         {
            this.heroesPane.visible = true;
            this.heroesPane.showPanel();
         }
         else
         {
            this.heroesPane.visible = false;
         }
         if(this._tabPane.selectedIndex == 2)
         {
            this.heroesPane.setTreasureVisible(true);
            this.heroesPane.setEquimentVisible(false);
            this.heroesPane.setElementVisible(false);
         }
         else if(this._tabPane.selectedIndex == 1)
         {
            this.heroesPane.setTreasureVisible(false);
            this.heroesPane.setEquimentVisible(true);
            this.heroesPane.setElementVisible(false);
         }
         else if(this._tabPane.selectedIndex == 3)
         {
            this.heroesPane.setTreasureVisible(false);
            this.heroesPane.setEquimentVisible(false);
            this.heroesPane.setElementVisible(true);
         }
      }
      
      private function clickHandler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(SeeObjectInfoMediator.NAME);
         super.dispose();
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         this.title = Globalization.getString("seeObj.10");
         if(!param1)
         {
            return;
         }
         if(param1.hasOwnProperty("hireHero"))
         {
            this.heroesPane.setData(null,param1.userHeros);
            this._tabPane.setTabVisible(0,false);
            this._tabPane.selectedIndex = 1;
         }
         else
         {
            this._tabPane.selectedIndex = 0;
            this.userPane.setData(param1.userBaseData);
            this.heroesPane.setData(param1.userBaseData,param1.userHeros);
            this.userPane.init(true);
         }
      }
      
      public function setTabVisible() : void
      {
         this._tabPane.setTabVisible(1,true);
      }
   }
}

