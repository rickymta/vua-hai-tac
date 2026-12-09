package union.view.component
{
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class InfoBG extends UISprite
   {
      
      private var infoBG:UISkin;
      
      private var tile:Label;
      
      public function InfoBG()
      {
         super();
         this.infoBG = UIManager.getUISkin("pane_bg");
         this.addChild(this.infoBG);
         var _loc1_:TextFormat = new TextFormat();
         _loc1_.align = "center";
         this.tile = new Label("",TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727],false);
         this.tile.defaultTextFormat = _loc1_;
         this.tile.y = 2;
         this.tile.height = 20;
         addChild(this.tile);
      }
      
      public function setBGSize(param1:int, param2:int) : void
      {
         this.infoBG.width = param1;
         this.infoBG.height = param2;
         this.tile.width = param1;
      }
      
      public function setTitle(param1:String) : void
      {
         this.tile.text = param1;
      }
   }
}

