package game.modules.user.view
{
   import mmo.ui.control.UISprite;
   
   public final class RoleFriendsHeroesBoard extends UISprite
   {
      
      public static const NAME:String = "RoleFriendsHeroesBoard";
      
      public var skinLayer:HeroesInfoWindowBackSkin;
      
      public var elementSkinLayer:HeroElementBackSkin;
      
      public var controlUI:HeroInfoWindowControlersUI;
      
      public function RoleFriendsHeroesBoard()
      {
         super();
         this.skinLayer = new HeroesInfoWindowBackSkin();
         this.addChild(this.skinLayer);
         this.skinLayer.y = -60;
         this.skinLayer.x = -12;
         this.elementSkinLayer = new HeroElementBackSkin();
         this.addChild(this.elementSkinLayer);
         this.elementSkinLayer.y = -60;
         this.elementSkinLayer.x = -12;
         this.elementSkinLayer.visible = false;
         this.controlUI = new HeroInfoWindowControlersUI();
         this.controlUI.y = -31;
         this.controlUI.x = -12;
         this.addChild(this.controlUI);
      }
   }
}

