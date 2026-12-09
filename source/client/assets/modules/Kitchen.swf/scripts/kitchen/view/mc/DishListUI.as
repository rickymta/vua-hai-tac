package kitchen.view.mc
{
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.page.PageNavigator;
   
   public class DishListUI extends UISprite
   {
      
      public static const MAX_PAGE_NUM:int = 9;
      
      private var _paneBg:UISkin;
      
      public var dishSprite:UISprite;
      
      public var pageBtn:PageNavigator;
      
      public function DishListUI()
      {
         super();
         this._paneBg = UIManager.getUISkin("group_bg");
         this._paneBg.setSize(700,390);
         this.addChild(this._paneBg);
         this.dishSprite = new UISprite();
         this.dishSprite.x = 10;
         this.dishSprite.y = 9;
         this.addChild(this.dishSprite);
         this.pageBtn = new PageNavigator();
         this.pageBtn.x = 310;
         this.pageBtn.y = 360;
         this.addChild(this.pageBtn);
      }
   }
}

