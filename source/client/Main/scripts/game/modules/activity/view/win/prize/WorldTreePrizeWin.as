package game.modules.activity.view.win.prize
{
   import flash.events.Event;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.activity.mediator.WorldTreePrizeMediator;
   import game.modules.activity.view.mc.ActivityRankPrizeUI;
   import game.mvc.AppFacade;
   import game.xmlParsers.activity.prize.ActivityPrizeXmlManager;
   import game.xmlParsers.activity.prize.WorldTreePrizeData;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.TabEvent;
   import util.Globalization;
   
   public class WorldTreePrizeWin extends PopUpWindow
   {
      
      public static const WIDTH:int = 640;
      
      public static const HEIGHT:int = 552;
      
      private var _prizeTab:TabPane;
      
      private var _prizeLevelTab:TabPane;
      
      private var _prizeUI:ActivityRankPrizeUI;
      
      private var _treeLevel:uint;
      
      private var _mySelfRank:uint;
      
      private var _myUnionRank:uint;
      
      private var _isGetSelfPrize:Boolean;
      
      private var _isGetUnionPrize:Boolean;
      
      private var _prizeTypeIndex:int;
      
      public function WorldTreePrizeWin()
      {
         super(WIDTH,HEIGHT);
         this.isLive = false;
         this.setTitleImageData(UIManager.getUISkin("stridePrizeTitle").bitmapData,-30);
         var _loc1_:UISkin = UIManager.getUISkin("tab_bg");
         _loc1_.width = 320;
         _loc1_.y = 6;
         pane.addChild(_loc1_);
         this._prizeTab = new TabPane([Globalization.getString("activity.83"),Globalization.getString("activity.84")],0,100);
         this._prizeTab.x = 3;
         this._prizeTab.y = 23;
         pane.addChild(this._prizeTab);
         this._prizeTab.addEventListener(TabEvent.Tab_IndexChange,this.onPrizeTabChange);
         this._prizeLevelTab = new TabPane([Globalization.getString("activity.94"),Globalization.getString("activity.95")],0,80,100,100,UIManager.getMultiUISkin("button2"),0);
         this._prizeLevelTab.x = 180;
         this._prizeLevelTab.y = 56;
         this._prizeLevelTab.Gap = 20;
         pane.addChild(this._prizeLevelTab);
         this._prizeLevelTab.addEventListener(TabEvent.Tab_IndexChange,this.onPrizeTabChange);
         this._prizeUI = new ActivityRankPrizeUI("intro_small_bg");
         this._prizeUI.x = 3;
         this._prizeUI.y = 60;
         pane.addChild(this._prizeUI);
         AppFacade.instance.registerMediator(new WorldTreePrizeMediator(this));
      }
      
      private function onPrizeTabChange(param1:Event) : void
      {
         var myRank:int = 0;
         var worldTreeLv:XML = null;
         var myPrizeId:uint = 0;
         var worldTreeXml:XML = null;
         var unionPrizeId:uint = 0;
         var event:Event = param1;
         var maxLevel:int = ActivityPrizeXmlManager.getTreeMaxLevel();
         if(this._prizeTab.selectedIndex == 0)
         {
            this._prizeTypeIndex = 0;
            myRank = int(this._mySelfRank);
            worldTreeLv = XmlManager.getXml("daimonapple_lv").children().(@level == _treeLevel)[0];
            if(this._prizeLevelTab.selectedIndex == 1 && this._treeLevel < maxLevel)
            {
               worldTreeLv = XmlManager.getXml("daimonapple_lv").children().(@level == _treeLevel + 1)[0];
               myRank = 0;
            }
            myPrizeId = uint(worldTreeLv.@rewardId);
            this.updatePrizeData(myPrizeId,myRank);
         }
         else if(this._prizeTab.selectedIndex == 1)
         {
            if(this._prizeTypeIndex == 1)
            {
               return;
            }
            this._prizeTypeIndex = 1;
            worldTreeXml = XmlManager.getXml("daimonapple").children().(@id == 1)[0];
            unionPrizeId = uint(worldTreeXml.@sociatyReward);
            this.updatePrizeData(unionPrizeId,this._myUnionRank);
         }
      }
      
      private function updatePrizeData(param1:int, param2:int) : void
      {
         var _loc3_:Array = ActivityPrizeXmlManager.getWorldPrizeInfoByLevle(param1);
         var _loc4_:WorldTreePrizeData = ActivityPrizeXmlManager.getMyWorldTreePrize(param1,param2);
         var _loc5_:int = _loc4_ ? _loc4_.index : 0;
         this._prizeUI.setPrizeData(_loc3_);
         this._prizeUI.setRankHighBg(_loc5_);
      }
      
      public function setWorldPrizeData(param1:Number, param2:int, param3:int, param4:Boolean, param5:Boolean) : void
      {
         this._treeLevel = ActivityPrizeXmlManager.getWorldTreeLevelByGrown(param1);
         this._mySelfRank = param2;
         this._myUnionRank = param3;
         this._isGetSelfPrize = param4;
         this._isGetUnionPrize = param5;
         this._prizeTab.selectedIndex = 0;
         var _loc6_:int = ActivityPrizeXmlManager.getTreeMaxLevel();
         if(this._treeLevel >= _loc6_)
         {
            this._prizeLevelTab.setTabActive(1,false);
         }
         this._prizeUI.setRankText(Globalization.getString("activity.85"));
      }
      
      override public function get posHeight() : Number
      {
         return HEIGHT;
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(WorldTreePrizeMediator.NAME);
         super.dispose();
      }
   }
}

