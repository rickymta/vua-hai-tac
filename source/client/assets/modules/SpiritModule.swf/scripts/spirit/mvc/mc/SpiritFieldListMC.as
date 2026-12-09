package spirit.mvc.mc
{
   import flash.display.Sprite;
   import game.manager.UIManager;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.page.PageNavigator;
   
   public class SpiritFieldListMC extends Sprite
   {
      
      public var geniusList:UIBox;
      
      public var pageBtn:PageNavigator;
      
      public function SpiritFieldListMC()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc1_.setSize(384,106);
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("text_bg_10");
         _loc1_.setSize(364,62);
         _loc1_.x = 10;
         _loc1_.y = 15;
         addChild(_loc1_);
         this.geniusList = new UIBox();
         this.geniusList.x = 17;
         this.geniusList.y = 22;
         addChild(this.geniusList);
         this.pageBtn = new PageNavigator();
         this.pageBtn.x = (this.width - this.pageBtn.width) * 0.5;
         this.pageBtn.y = 77;
         addChild(this.pageBtn);
      }
   }
}

