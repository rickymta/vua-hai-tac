package mmo.ui.control.pane
{
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class TitlePane extends UISprite
   {
      
      private var bg:UISkin;
      
      private var lbl:Label;
      
      public function TitlePane(param1:String, param2:TextFormat = null)
      {
         super();
         this.mouseEnabled = false;
         this.bg = UIManager.getUISkin("pane_bg");
         addChild(this.bg);
         this.lbl = new Label(param1,param2 || TextFormatLib.format_0xebce82_12px);
         addChild(this.lbl);
         this.lbl.y = 2;
         this.updatePos();
      }
      
      override public function setSize(param1:int, param2:int) : void
      {
         this.bg.setSize(param1,param2);
         this.updatePos();
      }
      
      private function updatePos() : void
      {
         this.lbl.x = this.bg.width - this.lbl.width >> 1;
      }
   }
}

