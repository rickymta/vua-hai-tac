package union.view.component
{
   import flash.display.Sprite;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.scrollPane.ScrollPane;
   
   public class UnionShopShowView extends UISprite
   {
      
      private var comBg:UISkin;
      
      private var scrollPane:ScrollPane;
      
      public var viewBox:UIBox;
      
      private var MAX_NUM_SHOW:int = 4;
      
      public function UnionShopShowView()
      {
         super();
         this.initComp();
      }
      
      private function initComp() : void
      {
         this.scrollPane = new ScrollPane(430,235);
         this.scrollPane.x = 0;
         this.scrollPane.y = 65;
         addChild(this.scrollPane);
         var _loc1_:Sprite = new Sprite();
         _loc1_.x = 20;
         _loc1_.y = 5;
         this.scrollPane.addToPane(_loc1_);
         this.viewBox = new UIBox();
         this.viewBox.x = 0;
         this.viewBox.y = 3;
         this.viewBox.lineMaxChildrenNumber = this.MAX_NUM_SHOW;
         this.viewBox.rowSpace = 4;
         _loc1_.addChild(this.viewBox);
      }
      
      public function initShowItem(param1:Array) : void
      {
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:UnionShopShowItem = null;
         while(this.viewBox.numChildren)
         {
            this.viewBox.removeChildAt(0);
         }
         var _loc2_:int = 0;
         while(_loc2_ < param1.length)
         {
            _loc3_ = param1[_loc2_];
            _loc4_ = 0;
            while(_loc4_ < _loc3_.length)
            {
               _loc5_ = new UnionShopShowItem();
               _loc5_.setInfo(_loc2_,_loc3_[_loc4_]);
               this.viewBox.addChild(_loc5_);
               _loc4_++;
            }
            _loc2_++;
         }
      }
   }
}

