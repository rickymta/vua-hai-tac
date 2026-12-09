package view
{
   import flash.display.MovieClip;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   
   public class AwardWin extends UISprite
   {
      
      public var progress_frame:MovieClip;
      
      public var pro_green:UISkin;
      
      public function AwardWin()
      {
         super();
         this.progress_frame = AssetManager.getMc("towerfight_progress");
         addChild(this.progress_frame);
         this.pro_green = UIManager.getUISkin("tower_green");
         this.pro_green.x = 43;
         this.pro_green.y = 12;
         this.pro_green.visible = false;
         addChild(this.pro_green);
      }
   }
}

