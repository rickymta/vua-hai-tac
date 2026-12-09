package petRoomModule.view.ui
{
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   
   public class PetBgUI extends UISprite
   {
      
      private var bg:UISkin;
      
      public function PetBgUI()
      {
         super();
         this.createUI();
      }
      
      private function createUI() : void
      {
         this.bg = UIManager.getUISkin("petmodule_petrolebg");
         this.bg.setSize(162,183);
         this.bg.scaleX = 0.9;
         this.bg.scaleY = 0.9;
         this.bg.x = 1;
         this.bg.y = 1;
         addChild(this.bg);
      }
      
      override public function get height() : Number
      {
         return 165;
      }
      
      override public function get width() : Number
      {
         return 152;
      }
   }
}

