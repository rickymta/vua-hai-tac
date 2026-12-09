package mvc.view
{
   import flash.events.Event;
   import game.manager.UIManager;
   import game.modules.bag.ui.BagStateLib;
   import game.xmlParsers.holiday.HolidayActivity;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.TabEvent;
   import util.Globalization;
   
   public class HolidayDropWin extends PopUpWindow
   {
      
      public static const NAME:String = "mvc.view.HolidayDropWin";
      
      private var tabBar:TabPane;
      
      private var _container:UISprite;
      
      private var _selectIndex:int = -1;
      
      private var _activity:HolidayActivity;
      
      private var _scrollPane:ScrollPane;
      
      private var tabs:Array;
      
      private const COPY:String = "copy";
      
      private const AREA:String = "area";
      
      private const XUNBAO:String = "xunbao";
      
      public function HolidayDropWin()
      {
         super(376,300);
         title = Globalization.getString("Holiday.24");
         pane.y -= 10;
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.setSize(356,210);
         _loc1_.y = 38;
         _loc1_.x = 5;
         pane.addChild(_loc1_);
         this._scrollPane = new ScrollPane(346,184);
         this._scrollPane.x = 10;
         this._scrollPane.y = 50;
         pane.addChild(this._scrollPane);
         this._container = new UISprite();
         this._container.x = 6;
         this._scrollPane.addToPane(this._container);
      }
      
      private function changeData_Handler(param1:Event) : void
      {
         if(this._selectIndex == this.tabBar.selectedIndex)
         {
            return;
         }
         switch(this.tabs[this.tabBar.selectedIndex])
         {
            case this.XUNBAO:
               this.setInfo(this._activity.xunbao_drop.split("|"));
               break;
            case this.COPY:
               this.setInfo(this._activity.copy_drop.split("|"));
               break;
            case this.AREA:
               this.setInfo(this._activity.area_drop.split("|"));
         }
         this._selectIndex = this.tabBar.selectedIndex;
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
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         this._activity = param1 as HolidayActivity;
         var _loc2_:UISkin = UIManager.getUISkin("tab_bg");
         pane.addChild(_loc2_);
         this.tabs = [];
         var _loc3_:Array = [];
         if(this._activity.xunbao_drop != "")
         {
            _loc3_.push(Globalization.getString("Holiday.21"));
            this.tabs.push(this.XUNBAO);
         }
         if(this._activity.copy_drop != "")
         {
            _loc3_.push(Globalization.getString("Holiday.22"));
            this.tabs.push(this.COPY);
         }
         if(this._activity.area_drop != "")
         {
            _loc3_.push(Globalization.getString("Holiday.23"));
            this.tabs.push(this.AREA);
         }
         this.tabBar = new TabPane(_loc3_,0,68,20);
         this.tabBar.Gap = 0;
         this.tabBar.x = 9;
         this.tabBar.y = 30;
         pane.addChild(this.tabBar);
         _loc2_.setSize(this.width - 8,this.tabBar.height);
         _loc2_.x = 0;
         _loc2_.y = 5;
         this.tabBar.addEventListener(TabEvent.Tab_IndexChange,this.changeData_Handler);
         this.changeData_Handler(null);
      }
   }
}

