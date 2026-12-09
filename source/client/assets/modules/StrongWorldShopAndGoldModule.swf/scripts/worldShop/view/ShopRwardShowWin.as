package worldShop.view
{
   import flash.display.Sprite;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import mmo.ui.control.window.PopUpWindow;
   
   public class ShopRwardShowWin extends PopUpWindow
   {
      
      public static const NAME:String = "ShopRwardShowWin";
      
      private var comBg:UISkin;
      
      private var scrollPane:ScrollPane;
      
      private var viewBox:UIBox;
      
      private var MAX_NUM_SHOW:int = 7;
      
      private var itemArr:Array = [];
      
      private var gbg:UISkin;
      
      public function ShopRwardShowWin()
      {
         super(450,315);
         this.initComp();
      }
      
      private function initComp() : void
      {
         this.gbg = UIManager.getUISkin("group_bg");
         this.gbg.width = 425;
         this.gbg.height = 260;
         addChild(this.gbg);
         this.gbg.x = 10;
         this.gbg.y = 33;
         this.scrollPane = new ScrollPane(420,230);
         this.scrollPane.x = 5;
         this.scrollPane.y = 40;
         addChild(this.scrollPane);
         var _loc1_:Sprite = new Sprite();
         _loc1_.x = 28;
         _loc1_.y = 5;
         this.scrollPane.addToPane(_loc1_);
         this.viewBox = new UIBox();
         this.viewBox.x = 0;
         this.viewBox.y = 3;
         this.viewBox.lineMaxChildrenNumber = this.MAX_NUM_SHOW;
         this.viewBox.rowSpace = 7;
         this.viewBox.lineSpace = 10;
         _loc1_.addChild(this.viewBox);
         this.initXml();
      }
      
      private function initXml() : void
      {
         var _loc1_:XML = XmlManager.strongWorldShopXml.children()[0];
         var _loc2_:String = _loc1_.@preview;
         this.itemArr = _loc2_.split(",");
         this.initItemIcon(this.itemArr);
      }
      
      private function initItemIcon(param1:Array) : void
      {
         var _loc3_:Slot = null;
         var _loc4_:int = 0;
         var _loc5_:SlotTemplete = null;
         var _loc2_:int = 0;
         while(_loc2_ < param1.length)
         {
            _loc3_ = new Slot();
            _loc4_ = int(param1[_loc2_]);
            _loc5_ = new SlotTemplete();
            _loc5_.tempID = _loc4_;
            _loc3_.setItem(_loc5_,false,false,false,false);
            this.viewBox.addChild(_loc3_);
            this.viewBox.refresh();
            _loc2_++;
         }
      }
   }
}

