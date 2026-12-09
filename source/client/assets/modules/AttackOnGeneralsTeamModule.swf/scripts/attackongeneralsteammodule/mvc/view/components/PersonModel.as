package attackongeneralsteammodule.mvc.view.components
{
   import game.events.BaseEvent;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.propertyInfo.HeroStandAnimation;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.BigPageNavigator;
   
   public class PersonModel extends UISprite
   {
      
      public var needIntegral:Label;
      
      public var personModel:HeroStandAnimation;
      
      private var _horPage:BigPageNavigator;
      
      private var heroData:Array = [];
      
      public function PersonModel()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("personStage");
         _loc1_.x = 20;
         _loc1_.y = 20;
         addChild(_loc1_);
         this.personModel = new HeroStandAnimation();
         this.personModel.x = 100;
         this.personModel.y = -127;
         addChild(this.personModel);
         var _loc2_:UISkin = UIManager.getUISkin("needGradeTitle");
         _loc2_.x = -50;
         _loc2_.y = 150;
         addChild(_loc2_);
         this.needIntegral = new Label("",TextFormatLib.format_0xFFB932_22px_bold,[FilterLib.glow_0x272727]);
         this.needIntegral.x = 105;
         this.needIntegral.y = 149;
         addChild(this.needIntegral);
      }
      
      public function setHeroData(param1:Array, param2:int = 0) : void
      {
         this.heroData = param1;
         var _loc3_:int = int(param1.length);
         if(!this._horPage)
         {
            this._horPage = new BigPageNavigator(301,55,UIManager.getMultiUISkin("leftHeroBabel"),UIManager.getMultiUISkin("rightHeroBabel"));
            this._horPage.x = -10;
            this.addChild(this._horPage);
            this._horPage.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChange);
            this._horPage.totalPage = Math.ceil(_loc3_ / 1);
         }
         if(this._horPage)
         {
            this._horPage.visible = true;
         }
         this._horPage.currentPage = param2 == 0 ? uint(this._horPage.currentPage) : uint(param2);
      }
      
      private function onPageChange(param1:PageNavigatorEvent) : void
      {
         dispatchEvent(new BaseEvent("show_hero_data",this.heroData[param1.currentPage - 1]));
      }
   }
}

