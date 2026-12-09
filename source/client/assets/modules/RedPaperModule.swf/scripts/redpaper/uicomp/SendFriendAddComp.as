package redpaper.uicomp
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.scrollPane.ScrollPane;
   
   public class SendFriendAddComp extends UISprite
   {
      
      private var comBg:UISkin;
      
      private var scrollPane:ScrollPane;
      
      public var shopBox:UIBox;
      
      private var MAX_NUM_SHOW:int = 2;
      
      public function SendFriendAddComp()
      {
         super();
         this.initComp();
      }
      
      private function initComp() : void
      {
         var _loc1_:UISkin = UIManager.getUISkin("pane_normal");
         _loc1_.setSize(320,40);
         addChild(_loc1_);
         this.scrollPane = new ScrollPane(320,37);
         this.scrollPane.x = 0;
         addChild(this.scrollPane);
         var _loc2_:Sprite = new Sprite();
         _loc2_.x = 10;
         this.scrollPane.addToPane(_loc2_);
         this.shopBox = new UIBox();
         this.shopBox.x = 0;
         this.shopBox.y = 3;
         this.shopBox.rowSpace = 10;
         this.shopBox.lineSpace = 0;
         this.shopBox.lineMaxChildrenNumber = this.MAX_NUM_SHOW;
         _loc2_.addChild(this.shopBox);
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
      
      public function updataFriendCompItem(param1:Array) : void
      {
         var _loc4_:SingleFriendItem = null;
         this.removeItem();
         var _loc2_:Array = param1;
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc4_ = new SingleFriendItem();
            _loc4_.updataLb(_loc2_[_loc3_]);
            this.shopBox.addChild(_loc4_);
            this.shopBox.refresh();
            _loc3_++;
         }
         this.scrollPane.scrollTo(1);
      }
      
      private function removeItemHandler(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.REAMOVE_REDPAPER_FRIEND,param1.currentTarget.parent);
      }
   }
}

