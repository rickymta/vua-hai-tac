package rollprestige.view
{
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   import game.data.*;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class RollPrestigeHelpWindow extends PopUpWindow
   {
      
      public static const NAME:String = "rollprestige.view.RollPrestigeHelpWindow";
      
      public function RollPrestigeHelpWindow()
      {
         var vip:XML = null;
         var roll:XML = null;
         var count:int = 0;
         var bg:UISkin = null;
         var title1:Label = null;
         var info1:Label = null;
         var splitH:UISkin = null;
         var confirm:Button = null;
         super();
         setTitleImageData(UIManager.getUISkin("TitlePrompt").bitmapData,-10);
         isLive = false;
         vip = XmlManager.vipConfing.elements().(@level == MainData.getInstance().userData.vip)[0];
         roll = XmlManager.prestigeRoulette.elements()[0];
         count = int(vip.@prestigeTimes.toString().split("|")[0]);
         bg = addChild(UIManager.getUISkin("pane_bg_light")) as UISkin;
         bg.x = 14;
         bg.y = 32;
         title1 = addChild(new Label(Globalization.getString("rollprestige.31"),TextFormatLib.format_0x00FF00_12px_center)) as Label;
         title1.x = 27;
         title1.y = 46;
         title1.autoSize = TextFieldAutoSize.CENTER;
         title1.width = 400;
         info1 = addChild(new Label(StringUtil.substitute(Globalization.getString("rollprestige.32"),int(roll.@gold),count),TextFormatLib.format_0xFFB932_12px)) as Label;
         info1.x = 27;
         info1.y = title1.y + title1.textHeight + 6;
         info1.wordWrap = true;
         info1.width = 400;
         splitH = addChild(UIManager.getUISkin("line2")) as UISkin;
         splitH.x = 27;
         splitH.y = info1.y + info1.textHeight + 10;
         splitH.setSize(400,2);
         bg.setSize(432,info1.y + info1.textHeight);
         confirm = addChild(new Button(Globalization.getString("Globalization.37"),null,80,UIManager.getMultiUISkin("btn_normal"))) as Button;
         confirm.x = 180;
         confirm.y = bg.y + bg.height + 5;
         setSize(454,confirm.y + confirm.height + 10);
         confirm.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         close();
      }
   }
}

