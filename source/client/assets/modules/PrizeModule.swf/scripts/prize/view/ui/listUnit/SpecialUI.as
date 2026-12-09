package prize.view.ui.listUnit
{
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class SpecialUI extends UISprite
   {
      
      public var score:Label;
      
      public var specialStar:UISkin;
      
      public var specialName:Label;
      
      public var id:int;
      
      public function SpecialUI()
      {
         super();
         this.score = new Label("",TextFormatLib.format_0xffb932_12px_verdana);
         this.score.y = 2;
         this.addChild(this.score);
         this.specialStar = UIManager.getUISkin("star");
         this.specialStar.x = this.score.x + 18;
         this.addChild(this.specialStar);
         this.specialName = new Label("",TextFormatLib.format_0xFFB932_12px);
         this.specialName.x = 42;
         this.specialName.y = 2;
         this.addChild(this.specialName);
      }
   }
}

