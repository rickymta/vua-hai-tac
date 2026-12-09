package collections.view.preview
{
   import game.manager.UIManager;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.equipList.HeroStandAnimationWithToolTip;
   import mmo.ui.control.UISprite;
   
   public class HeroPreview extends UISprite
   {
      
      public function HeroPreview(id:uint)
      {
         super();
         addChild(UIManager.getUISkin("collection.previewHeroBg"));
         var heroStand:HeroStandAnimationWithToolTip = new HeroStandAnimationWithToolTip();
         addChild(heroStand);
         heroStand.refresh(id);
         heroStand.x = 330 / 2 - 122 / 2 - 17;
         heroStand.y = 379 / 2 - 200 / 2;
      }
   }
}

