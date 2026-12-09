package Sweepstakes.view
{
   import flash.display.Sprite;
   import game.manager.XmlManager;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   
   public class MysteryViewSp extends UISprite
   {
      
      private var comBg:UISkin;
      
      private var scrollPane:ScrollPane;
      
      private var viewBox:UIBox;
      
      private var MAX_NUM_SHOW:int = 5;
      
      private var itemArr:Array = [];
      
      public function MysteryViewSp()
      {
         super();
         this.initComp();
      }
      
      private function initComp() : void
      {
         this.scrollPane = new ScrollPane(305,175);
         this.scrollPane.x = 5;
         this.scrollPane.y = 77;
         addChild(this.scrollPane);
         var _loc1_:Sprite = new Sprite();
         _loc1_.x = 20;
         _loc1_.y = 5;
         this.scrollPane.addToPane(_loc1_);
         this.viewBox = new UIBox();
         this.viewBox.x = 0;
         this.viewBox.y = 3;
         this.viewBox.lineMaxChildrenNumber = this.MAX_NUM_SHOW;
         this.viewBox.rowSpace = 7;
         this.viewBox.lineSpace = 10;
         _loc1_.addChild(this.viewBox);
      }
      
      public function initXml(param1:int) : void
      {
         var config:XML = null;
         var itemStr:String = null;
         var index:int = param1;
         config = XmlManager.getXml("guaguale").elements().(@id == index)[0];
         itemStr = config.@item_preview;
         this.itemArr = itemStr.split("|");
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

