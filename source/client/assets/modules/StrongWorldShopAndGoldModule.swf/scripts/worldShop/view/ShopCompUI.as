package worldShop.view
{
   import flash.display.Sprite;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.scrollPane.ScrollPane;
   import util.Globalization;
   
   public class ShopCompUI extends UISprite
   {
      
      private var comBg:UISkin;
      
      private var scrollPane:ScrollPane;
      
      public var viewBox:UIBox;
      
      private var MAX_NUM_SHOW:int = 3;
      
      public function ShopCompUI()
      {
         super();
         this.initComp();
      }
      
      private function initComp() : void
      {
         this.scrollPane = new ScrollPane(560,275);
         this.scrollPane.x = 5;
         this.scrollPane.y = 70;
         addChild(this.scrollPane);
         var _loc1_:Sprite = new Sprite();
         _loc1_.x = 20;
         _loc1_.y = 5;
         this.scrollPane.addToPane(_loc1_);
         this.viewBox = new UIBox();
         this.viewBox.x = 0;
         this.viewBox.y = 3;
         this.viewBox.lineMaxChildrenNumber = this.MAX_NUM_SHOW;
         this.viewBox.rowSpace = 5;
         this.viewBox.lineSpace = 5;
         _loc1_.addChild(this.viewBox);
      }
      
      public function removeItem() : void
      {
         if(this.viewBox)
         {
            while(this.viewBox.numChildren)
            {
               this.viewBox.removeChildAt(0);
            }
         }
      }
      
      public function initCompItem(param1:Object) : void
      {
         var _loc2_:ShopLittleItem = new ShopLittleItem();
         if(int(param1.num) == 0)
         {
            _loc2_.buyButton.text = Globalization.getString("activity.105");
            _loc2_.mouseEnabled = false;
            _loc2_.buyButton.enabled = false;
         }
         _loc2_.setInfo(param1);
         this.viewBox.addChild(_loc2_);
      }
   }
}

