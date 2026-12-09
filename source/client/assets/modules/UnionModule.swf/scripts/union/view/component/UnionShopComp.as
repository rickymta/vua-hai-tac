package union.view.component
{
   import flash.display.Sprite;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.scrollPane.ScrollPane;
   import util.Globalization;
   
   public class UnionShopComp extends UISprite
   {
      
      private var comBg:UISkin;
      
      private var scrollPane:ScrollPane;
      
      public var shopBox:UIBox;
      
      private var MAX_NUM_SHOW:int = 3;
      
      public function UnionShopComp()
      {
         super();
         this.initComp();
      }
      
      private function initComp() : void
      {
         this.scrollPane = new ScrollPane(625,255);
         this.scrollPane.x = 5;
         this.scrollPane.y = 70;
         addChild(this.scrollPane);
         var _loc1_:Sprite = new Sprite();
         _loc1_.x = 20;
         _loc1_.y = 5;
         this.scrollPane.addToPane(_loc1_);
         this.shopBox = new UIBox();
         this.shopBox.x = 0;
         this.shopBox.y = 3;
         this.shopBox.rowSpace = 5;
         this.shopBox.lineSpace = 0;
         this.shopBox.lineMaxChildrenNumber = this.MAX_NUM_SHOW;
         _loc1_.addChild(this.shopBox);
      }
      
      public function removeItem() : void
      {
         if(this.shopBox)
         {
            while(this.shopBox.numChildren)
            {
               this.shopBox.removeChildAt(0);
            }
         }
      }
      
      public function initCompItem(param1:Object) : void
      {
         var _loc2_:UnionShopItem = new UnionShopItem();
         if(param1.buy != 1)
         {
            _loc2_.nextBuyIcon.visible = true;
            _loc2_.buyButton.enabled = false;
         }
         if(int(param1.num) == 0)
         {
            _loc2_.buyButton.text = Globalization.getString("unionShop.28");
            _loc2_.buyButton.enabled = false;
         }
         _loc2_.setInfo(param1,true);
         this.shopBox.addChild(_loc2_);
      }
   }
}

