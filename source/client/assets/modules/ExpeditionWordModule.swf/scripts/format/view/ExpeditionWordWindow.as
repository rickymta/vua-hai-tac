package format.view
{
   import flash.text.TextFieldAutoSize;
   import format.mediator.ExpeditionWordMediator;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class ExpeditionWordWindow extends PopUpWindow
   {
      
      public var heroList:HeroListSprite;
      
      public var deployBox:UISprite;
      
      public var formationComp:FormationComp;
      
      public var readyHeroComp:ReadyHeroComp;
      
      public function ExpeditionWordWindow()
      {
         super(630,450);
         setTitleImageData(UIManager.getUISkin("title_formation").bitmapData);
         this.heroList = new HeroListSprite();
         this.heroList.x = 15;
         this.heroList.y = 46;
         addChild(this.heroList);
         this.deployBox = new UISprite();
         this.deployBox.x = 160;
         this.deployBox.y = 46;
         addChild(this.deployBox);
         var _loc1_:UISkin = this.deployBox.addChild(UIManager.getUISkin("pane_bg")) as UISkin;
         _loc1_.setSize(454,378);
         var _loc2_:Label = this.deployBox.addChild(new Label(Globalization.getString("expeditionWorld.52"),TextFormatLib.format_0xebce82_12px)) as Label;
         _loc2_.x = 25;
         _loc2_.y = 2;
         _loc2_.autoSize = TextFieldAutoSize.CENTER;
         _loc2_.width = 400;
         _loc2_.height = 18;
         this.readyHeroComp = new ReadyHeroComp();
         this.readyHeroComp.x = 12;
         this.readyHeroComp.y = 27;
         this.deployBox.addChild(this.readyHeroComp);
         this.formationComp = new FormationComp();
         this.formationComp.x = 179;
         this.formationComp.y = 26;
         this.deployBox.addChild(this.formationComp);
         var _loc3_:Label = this.deployBox.addChild(new Label("",TextFormatLib.format_0x00a8ff_14px_song)) as Label;
         _loc3_.x = 210;
         _loc3_.y = 270;
         _loc3_.width = 263;
         _loc3_.wordWrap = true;
         _loc3_.htmlText = Globalization.getString("expeditionWorld.53");
         AppFacade.instance.registerMediator(new ExpeditionWordMediator(this));
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(ExpeditionWordMediator.NAME);
      }
   }
}

