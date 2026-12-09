package redpaper.uicomp
{
   import flash.display.Sprite;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.scrollPane.ScrollPane;
   
   public class MyPaperUiBox extends UISprite
   {
      
      private var comBg:UISkin;
      
      public var scrollPane:ScrollPane;
      
      public var shopBox:UIBox;
      
      private var MAX_NUM_SHOW:int = 1;
      
      public function MyPaperUiBox()
      {
         super();
         this.initComp();
      }
      
      private function initComp() : void
      {
         this.scrollPane = new ScrollPane(270,185);
         this.scrollPane.y = 10;
         addChild(this.scrollPane);
         var _loc1_:Sprite = new Sprite();
         _loc1_.y = 5;
         _loc1_.x = 25;
         this.scrollPane.addToPane(_loc1_);
         this.shopBox = new UIBox();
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
      
      public function initMyGetPaperItem(param1:Object) : void
      {
         var _loc6_:GrapWinItem = null;
         this.shopBox.rowSpace = 5;
         this.shopBox.lineSpace = 0;
         var _loc2_:Object = param1;
         var _loc3_:Array = this.paraseObj(param1);
         var _loc4_:int = int(_loc3_.length);
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            _loc6_ = new GrapWinItem();
            _loc6_.updataGrapWinLb(_loc2_[_loc3_[_loc5_]]);
            this.shopBox.addChild(_loc6_);
            this.shopBox.refresh();
            _loc5_++;
         }
      }
      
      private function paraseObj(param1:Object) : Array
      {
         var _loc3_:String = null;
         var _loc2_:Array = [];
         for(_loc3_ in param1)
         {
            if(_loc3_ != "totalCount")
            {
               _loc2_.push(int(_loc3_));
            }
         }
         _loc2_.sort(Array.NUMERIC);
         _loc2_.reverse();
         return _loc2_;
      }
      
      public function initMySendItem(param1:Object) : void
      {
         var _loc6_:SendPaperItem = null;
         this.shopBox.rowSpace = 5;
         this.shopBox.lineSpace = 10;
         var _loc2_:Object = param1;
         var _loc3_:Array = this.paraseObj(param1);
         var _loc4_:int = int(_loc3_.length);
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            _loc6_ = new SendPaperItem();
            _loc6_.updataLb(_loc2_[_loc3_[_loc5_]],int(_loc3_[_loc5_]));
            this.shopBox.addChild(_loc6_);
            this.shopBox.refresh();
            _loc5_++;
         }
      }
   }
}

