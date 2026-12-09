package fire.view
{
   import fire.manager.*;
   import flash.events.Event;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.bag.ui.BagStateLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.TabEvent;
   import util.Globalization;
   
   public class FireworksDropWin extends PopUpWindow
   {
      
      public static const NAME:String = "fire.view.FireworksDropWin";
      
      private var _scrollPane:ScrollPane;
      
      private var _container:UISprite;
      
      private var _tabBar:TabPane;
      
      private var _tabItems:Array = [];
      
      private var _selectIndex:int = -1;
      
      public function FireworksDropWin()
      {
         super(376,300);
         this.isLive = false;
         this.title = Globalization.getString("horseFireworks.20");
         pane.y -= 10;
         this.initUI();
      }
      
      private function initUI() : void
      {
         var xml:XML = null;
         var dropItems:Array = null;
         var itemsInfo:String = null;
         var slotBg:UISkin = null;
         var tab_bg:UISkin = null;
         var tabNames:Array = null;
         xml = XmlManager.getXml("chrismasWelfare").children().(@type == FireworkManager.ACTIVITY_TYPE)[0];
         dropItems = String(xml.@dropitems).split(",");
         for each(itemsInfo in dropItems)
         {
            this._tabItems.push(itemsInfo);
         }
         slotBg = UIManager.getUISkin("group_bg");
         slotBg.setSize(356,210);
         slotBg.y = 38;
         slotBg.x = 5;
         pane.addChild(slotBg);
         tab_bg = UIManager.getUISkin("tab_bg");
         pane.addChild(tab_bg);
         tabNames = [];
         tabNames.push(Globalization.getString("horseFireworks.17"));
         tabNames.push(Globalization.getString("horseFireworks.18"));
         tabNames.push(Globalization.getString("horseFireworks.19"));
         this._tabBar = new TabPane(tabNames,0,68,20);
         this._tabBar.Gap = 0;
         this._tabBar.x = 9;
         this._tabBar.y = 30;
         pane.addChild(this._tabBar);
         tab_bg.setSize(this.width - 8,this._tabBar.height);
         tab_bg.x = 0;
         tab_bg.y = 5;
         this._tabBar.addEventListener(TabEvent.Tab_IndexChange,this.changeData_Handler);
         this._scrollPane = new ScrollPane(346,184);
         this._scrollPane.x = 10;
         this._scrollPane.y = 50;
         pane.addChild(this._scrollPane);
         this._container = new UISprite();
         this._container.x = 6;
         this._scrollPane.addToPane(this._container);
         this.changeData_Handler(null);
      }
      
      private function changeData_Handler(param1:Event) : void
      {
         if(this._selectIndex == this._tabBar.selectedIndex)
         {
            return;
         }
         this._scrollPane.scrollTo(0);
         switch(this._tabBar.selectedIndex)
         {
            case 0:
               this.setInfo(this._tabItems[this._tabBar.selectedIndex].split("|"));
               break;
            case 1:
               this.setInfo(this._tabItems[this._tabBar.selectedIndex].split("|"));
               break;
            case 2:
               this.setInfo(this._tabItems[this._tabBar.selectedIndex].split("|"));
         }
         this._selectIndex = this._tabBar.selectedIndex;
      }
      
      private function setInfo(param1:Array) : void
      {
         var _loc3_:Slot = null;
         var _loc4_:SlotTemplete = null;
         var _loc5_:UISkin = null;
         this._container.clearAllChild(this._container);
         var _loc2_:int = int(param1.length);
         var _loc6_:int = 0;
         while(_loc6_ < _loc2_)
         {
            if(int(_loc6_ % 5) == 0)
            {
               _loc5_ = UIManager.getUISkin("train_bg");
               _loc5_.setSize(315,59);
               _loc5_.y = int(_loc6_ / 5) * 62;
               this._container.addChild(_loc5_);
            }
            _loc3_ = new Slot();
            _loc4_ = new SlotTemplete();
            _loc4_.tempID = param1[_loc6_];
            _loc3_.setItem(_loc4_,false,false,false,false);
            this._container.addChild(_loc3_);
            _loc3_.width = BagStateLib.SlotW;
            _loc3_.height = BagStateLib.SlotH;
            _loc3_.x = _loc6_ % 5 * (BagStateLib.SlotW + 15) + 8;
            _loc3_.y = int(_loc6_ / 5) * (BagStateLib.SlotH + 14) + 5;
            _loc6_++;
         }
      }
      
      override public function get posHeight() : Number
      {
         return 300;
      }
   }
}

