package game.modules.user.view.HeroInfoBoard.heroInfoPanel.precious
{
   import game.modules.user.mediator.HeroPreciousPannelMediator;
   import game.mvc.AppFacade;
   import mmo.ui.control.UISprite;
   
   public final class HeroPreciousePage extends UISprite
   {
      
      public var backSkin:HeroPreciousBackSkin;
      
      public var ui:HeroPreciouseControlUI;
      
      public function HeroPreciousePage()
      {
         var _loc1_:HeroPreciousPannelMediator = null;
         super();
         this.backSkin = new HeroPreciousBackSkin();
         this.addChild(this.backSkin);
         this.backSkin.x = -12;
         this.backSkin.y = -60;
         this.ui = new HeroPreciouseControlUI();
         this.addChild(this.ui);
         this.ui.x = -12;
         this.ui.y = -31;
         if(!AppFacade.instance.hasMediator(HeroPreciousPannelMediator.NAME))
         {
            _loc1_ = new HeroPreciousPannelMediator();
            AppFacade.instance.registerMediator(_loc1_);
         }
         else
         {
            _loc1_ = AppFacade.instance.retrieveMediator(HeroPreciousPannelMediator.NAME) as HeroPreciousPannelMediator;
         }
         _loc1_.setViewComponent(this);
      }
   }
}

