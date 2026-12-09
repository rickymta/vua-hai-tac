package peakedness.mvc.view
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class PeakednessHelpWindow extends PopUpWindow
   {
      
      public function PeakednessHelpWindow()
      {
         super(700,410);
         this.initUI();
      }
      
      private function initUI() : void
      {
         var skin:UISkin;
         var label:Label;
         var btn:Button;
         setTitleImageData(UIManager.getUISkin("tf_help_title").bitmapData);
         skin = UIManager.getUISkin("text_bg_19");
         skin.setSize(685,330);
         this.addChild(skin);
         skin.x = 7;
         skin.y = 30;
         label = new Label(Globalization.getString("peakedness.3"),TextFormatLib.format_0xFFB932_12px);
         label.x = 20;
         label.y = 48;
         this.addChild(label);
         btn = new Button(Globalization.getString("Gl.161"),null,60,UIManager.getMultiUISkin("btn_topMenu"));
         this.addChild(btn);
         btn.x = (this.width - btn.width) / 2;
         btn.y = 375;
         btn.addEventListener(MouseEvent.CLICK,function(param1:MouseEvent):void
         {
            close();
         });
      }
   }
}

