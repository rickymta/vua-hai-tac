package underGround.view.ui
{
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class GoldComp extends UISprite
   {
      
      private var goldNumlb:Label;
      
      private var goldIcon:UISkin;
      
      public function GoldComp()
      {
         super();
         this.goldIcon = UIManager.getUISkin("gold");
         addChild(this.goldIcon);
         this.goldNumlb = new Label("11",TextFormatLib.format_0xffed89_12px);
         this.goldNumlb.x = this.goldIcon.x + 15;
         this.goldNumlb.y = -1;
         addChild(this.goldNumlb);
      }
      
      public function refreshGoldNum(param1:int) : void
      {
         this.goldNumlb.text = param1.toString();
      }
   }
}

