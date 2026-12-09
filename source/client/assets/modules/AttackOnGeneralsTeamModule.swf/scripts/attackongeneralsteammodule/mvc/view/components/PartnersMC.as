package attackongeneralsteammodule.mvc.view.components
{
   import game.manager.UIManager;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.page.PageNavigatorEnhance;
   import util.Globalization;
   
   public class PartnersMC extends UISprite
   {
      
      public var pageNavigator_btn:PageNavigatorEnhance;
      
      public var active_btn:Button;
      
      public var heroList:UIBox;
      
      public var bg1:UISkin;
      
      public var bg2:UISkin;
      
      public var bg3:UISkin;
      
      public function PartnersMC()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("personBg");
         _loc1_.setSize(320,420);
         addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("canActiveTitle");
         _loc2_.x = 66;
         _loc2_.y = 10;
         this.addChild(_loc2_);
         this.bg1 = UIManager.getUISkin("text_bg");
         this.bg1.x = 10;
         this.bg1.y = 54;
         this.bg1.setSize(282,105);
         addChild(this.bg1);
         this.bg2 = UIManager.getUISkin("text_bg");
         this.bg2.x = 10;
         this.bg2.y = 162;
         this.bg2.setSize(282,105);
         addChild(this.bg2);
         this.bg3 = UIManager.getUISkin("text_bg");
         this.bg3.x = 10;
         this.bg3.y = 270;
         this.bg3.setSize(282,105);
         addChild(this.bg3);
         this.heroList = new UIBox();
         this.heroList.x = 25;
         this.heroList.y = 60;
         this.heroList.topSpace = 0;
         this.heroList.leftSpace = 0;
         this.heroList.lineMaxChildrenNumber = 3;
         this.heroList.rowMaxChildrenNumber = 3;
         this.heroList.lineSpace = 18;
         this.heroList.rowSpace = 10;
         addChild(this.heroList);
         this.pageNavigator_btn = new PageNavigatorEnhance();
         this.pageNavigator_btn.init(1,1);
         this.pageNavigator_btn.x = 100;
         this.pageNavigator_btn.y = 388;
         this.pageNavigator_btn.firstPage_btn.setToolTip(Globalization.getString("tavern.22"));
         this.pageNavigator_btn.endPage_btn.setToolTip(Globalization.getString("tavern.23"));
         addChild(this.pageNavigator_btn);
      }
   }
}

