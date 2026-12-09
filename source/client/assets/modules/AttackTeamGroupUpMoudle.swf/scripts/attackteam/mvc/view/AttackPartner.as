package attackteam.mvc.view
{
   import game.manager.UIManager;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.page.PageNavigatorEnhance;
   
   public class AttackPartner extends UISprite
   {
      
      public var heroList:UIBox;
      
      public var pageNavigator_btn:PageNavigatorEnhance;
      
      public function AttackPartner()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("bottomTeamUI");
         _loc1_.setSize(353,214);
         addChild(_loc1_);
         this.heroList = new UIBox();
         this.heroList.x = 12;
         this.heroList.y = 5;
         this.heroList.topSpace = 10;
         this.heroList.leftSpace = 0;
         this.heroList.lineMaxChildrenNumber = 5;
         this.heroList.rowMaxChildrenNumber = 2;
         this.heroList.lineSpace = 30;
         this.heroList.rowSpace = 10;
         addChild(this.heroList);
         this.pageNavigator_btn = new PageNavigatorEnhance();
         this.pageNavigator_btn.init(1,1);
         this.pageNavigator_btn.x = 130;
         this.pageNavigator_btn.y = 186;
         addChild(this.pageNavigator_btn);
      }
   }
}

