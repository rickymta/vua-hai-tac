package ordeal.mvc.view
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import ordeal.mvc.data.LevelInfo;
   import util.Globalization;
   
   public class PartnerOrdealHelpView extends PopUpWindow
   {
      
      public static const NAME:String = "ordeal.mvc.view.PartnerOrdealHelpView";
      
      public function PartnerOrdealHelpView()
      {
         super(460,357,UIManager.getUISkin("expeditionWin"));
         this.closeBtn.alpha = 0;
         this.initUI();
      }
      
      private function initUI() : void
      {
         var scroll:ScrollPane;
         var label:Label;
         var btn:Button;
         var skin:UISkin = UIManager.getUISkin("text_bg_19");
         skin.setSize(445,280);
         this.addChild(skin);
         skin.x = 7;
         skin.y = 30;
         scroll = new ScrollPane(445,280);
         this.addChild(scroll);
         scroll.x = 7;
         scroll.y = 30;
         setTitleImageData(UIManager.getUISkin("tf_help_title").bitmapData);
         label = new Label("",TextFormatLib.format_0xFFB932_12px);
         label.x = 10;
         label.y = 10;
         label.wordWrap = true;
         label.width = 420;
         label.text = LevelInfo.getInstance().helpInfo().replace(/\\n/g,"\n\n");
         scroll.addToPane(label);
         btn = new Button(Globalization.getString("Gl.161"),null,60,UIManager.getMultiUISkin("btn_topMenu"));
         this.addChild(btn);
         btn.x = (this.width - btn.width) / 2;
         btn.y = skin.y + skin.height + 10;
         btn.addEventListener(MouseEvent.CLICK,function(param1:MouseEvent):void
         {
            close();
         });
      }
   }
}

