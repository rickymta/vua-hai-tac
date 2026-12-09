package newHappybigwheelmodule.mvc.view
{
   import flash.events.Event;
   import game.manager.UIManager;
   import mmo.Core;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.TabEvent;
   import util.Globalization;
   
   public class DropItemWindows extends PopUpWindow
   {
      
      public static const NAME:String = "DropItemWindows";
      
      private var _container:UISprite;
      
      private var tabs:Array;
      
      private var tabBar:TabPane;
      
      private const ADVANCED:String = "advanced";
      
      private const NORMAL:String = "normal";
      
      private var _scrollArr:Array;
      
      private var _scrollPane:ScrollPane;
      
      public function DropItemWindows()
      {
         super(376,300);
         title = Globalization.getString("HappyBigWheelModule.29");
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
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         this._scrollArr = param1 as Array;
         var _loc2_:UISkin = UIManager.getUISkin("tab_bg");
         pane.addChild(_loc2_);
         this.tabs = [];
         var _loc3_:Array = [];
         _loc3_.push(Globalization.getString("HappyBigWheelModule.30"));
         this.tabs.push(this.ADVANCED);
         _loc3_.push(Globalization.getString("HappyBigWheelModule.31"));
         this.tabs.push(this.NORMAL);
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
         this.x = Core.baseStgW - 376 >> 1;
         this.y = Core.baseStgH - 300 >> 1;
      }
      
      protected function changeData_Handler(param1:Event) : void
      {
         var _loc5_:BellySlot = null;
         var _loc6_:Slot = null;
         var _loc7_:SlotTemplete = null;
         while(this._container.numChildren)
         {
            this._container.removeChildAt(0);
         }
         var _loc2_:Array = this._scrollArr[this.tabBar.selectedIndex];
         var _loc3_:UIBox = new UIBox();
         _loc3_.lineMaxChildrenNumber = 5;
         _loc3_.rowSpace = 20;
         if(this.tabBar.selectedIndex == 0)
         {
            _loc5_ = new BellySlot("beili01");
            _loc5_.setTips(this._scrollArr[2]);
            _loc3_.addChild(_loc5_);
         }
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc6_ = new Slot();
            _loc7_ = new SlotTemplete();
            _loc7_.tempID = _loc2_[_loc4_].id;
            _loc7_.num = 1;
            _loc6_.setItem(_loc7_,false,false,false,false);
            _loc3_.addChild(_loc6_);
            _loc4_++;
         }
         this._container.addChild(_loc3_);
         this._scrollPane.nowUpdateUI();
         this._scrollPane.updateMaxHeight(184);
      }
      
      override public function close() : void
      {
         while(this._container.numChildren)
         {
            this._container.removeChildAt(0);
         }
         super.close();
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
      
      override public function get posHeight() : Number
      {
         return 300;
      }
   }
}

