package blacksmith.ui.refresh
{
   import flash.display.Sprite;
   import game.items.framework.items.Item;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class RefreshViewPropertyBase extends PopUpWindow
   {
      
      private static const WIDTH:int = 650;
      
      private static const HEIGHT:int = 456;
      
      protected var itemSlot:Slot;
      
      protected var itemName:Label;
      
      private var _properyScroll:ScrollPane;
      
      protected var propertyLayer:Sprite;
      
      public function RefreshViewPropertyBase()
      {
         super(WIDTH,HEIGHT);
         this.isLive = false;
         this.title = Globalization.getString("treasureSmith.61");
         this.initUI();
      }
      
      public function initUI() : void
      {
         var _loc1_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc1_.setSize(628,54);
         _loc1_.x = 5;
         pane.addChild(_loc1_);
         this.itemSlot = new Slot(UIManager.getUISkin("treasure1Slot"));
         this.itemSlot.x = 235;
         this.itemSlot.y = 3;
         pane.addChild(this.itemSlot);
         this.itemName = new Label("",TextFormatLib.format_0xffb932_12px);
         this.itemName.x = 296;
         this.itemName.y = 18;
         pane.addChild(this.itemName);
         var _loc2_:UISkin = UIManager.getUISkin("group_bg");
         _loc2_.x = 5;
         _loc2_.y = 60;
         _loc2_.setSize(630,340);
         pane.addChild(_loc2_);
         this._properyScroll = new ScrollPane(610,320);
         this._properyScroll.x = 14;
         this._properyScroll.y = 65;
         pane.addChild(this._properyScroll);
         this.propertyLayer = new Sprite();
         this._properyScroll.addToPane(this.propertyLayer);
      }
      
      public function setSmithProperty(param1:Item) : void
      {
      }
      
      override public function get posHeight() : Number
      {
         return HEIGHT;
      }
   }
}

