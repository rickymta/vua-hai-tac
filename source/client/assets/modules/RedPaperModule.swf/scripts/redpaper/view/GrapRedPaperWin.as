package redpaper.view
{
   import flash.events.Event;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.TabEvent;
   import redpaper.mediator.GrapRedPaperMediator;
   import redpaper.uicomp.CurGrapPaperComp;
   import util.Globalization;
   
   public class GrapRedPaperWin extends PopUpWindow
   {
      
      public var _tabBar:TabPane;
      
      private var curPaperWin:CurGrapPaperComp;
      
      public var selectTabIndex:int;
      
      public function GrapRedPaperWin()
      {
         super(295,475,UIManager.getUISkin("RedGrapBg"));
         this.initUI();
         AppFacade.instance.registerMediator(new GrapRedPaperMediator(this));
      }
      
      private function initUI() : void
      {
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.setSize(275,395);
         _loc1_.x = 10;
         _loc1_.y = 57;
         addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("tab_bg");
         _loc2_.width = 245;
         _loc2_.x = 4;
         _loc2_.y = 34;
         addChild(_loc2_);
         this._tabBar = new TabPane([Globalization.getString("redPaper.29"),Globalization.getString("redPaper.30")],0,70,100,200);
         this._tabBar.y = 50;
         this._tabBar.x = 15;
         addChild(this._tabBar);
         this._tabBar.selectedIndex = 0;
         this._tabBar.addEventListener(TabEvent.Tab_IndexChange,this.changeTabHandler);
         this.curPaperWin = new CurGrapPaperComp();
         this.curPaperWin.x = 90;
         this.curPaperWin.y = 60;
         addChild(this.curPaperWin);
      }
      
      private function changeTabHandler(param1:Event) : void
      {
         if(this.selectTabIndex == int(this._tabBar.selectedIndex + 1))
         {
            return;
         }
         if(this._tabBar.selectedIndex == 0)
         {
            this.selectTabIndex = 1;
            this.curPaperWin.grapComp.y = 115;
            this.curPaperWin.grapComp.scrollPane.updateMaxHeight(228);
            this.curPaperWin.againSendTxt.visible = false;
         }
         else if(this._tabBar.selectedIndex == 1)
         {
            this.selectTabIndex = 2;
            this.curPaperWin.grapComp.y = 155;
            this.curPaperWin.grapComp.scrollPane.updateMaxHeight(185);
            this.curPaperWin.againSendTxt.visible = true;
         }
         AppFacade.instance.sendNotification(NoticeConst.CS_GETMY_REDPAPER_INFO,this.selectTabIndex);
      }
      
      public function setPaperWin(param1:Object, param2:int) : void
      {
         this.selectTabIndex = param2;
         this._tabBar.selectedIndex = param2 - 1;
         this.curPaperWin.setMyWinData(param1,param2);
      }
      
      override public function close() : void
      {
         super.close();
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(GrapRedPaperMediator.NAME);
      }
      
      override public function get posHeight() : Number
      {
         return 475;
      }
   }
}

