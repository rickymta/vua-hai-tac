package copy.ui
{
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import util.Globalization;
   
   public class CopyPassUI extends UISprite
   {
      
      public var bg:UISkin;
      
      public var bg2:UISkin;
      
      public var title:Label;
      
      public var passTips:Label;
      
      public var textBg1:UISkin;
      
      public var textBg2:UISkin;
      
      public var textBg3:UISkin;
      
      public var powerLabel:Label;
      
      public var powerValue:Label;
      
      public var spendBellyLabel:Label;
      
      public var spendBellyValue:Label;
      
      public var getItemLabel:Label;
      
      public var getItem:Slot;
      
      public var confirmBtn:Button;
      
      public function CopyPassUI()
      {
         super();
         this.bg = UIManager.getUISkin("win_blank");
         this.bg.width = 360;
         this.bg.height = 257;
         this.addChild(this.bg);
         this.bg2 = UIManager.getUISkin("pane_bg");
         this.bg2.x = 10;
         this.bg2.y = 5;
         this.bg2.width = 340;
         this.bg2.height = 206;
         this.addChild(this.bg2);
         this.title = new Label("",TextFormatLib.format_0xfff5ce_14px,null,true);
         this.title.x = 10;
         this.title.y = 6;
         this.title.autoSize = "center";
         this.title.width = 340;
         this.addChild(this.title);
         this.passTips = new Label(Globalization.getString("copy.65"),TextFormatLib.format_0xFFF600_12px,null,true);
         this.passTips.x = 10;
         this.passTips.y = 105;
         this.passTips.autoSize = "center";
         this.passTips.width = 340;
         this.addChild(this.passTips);
         this.textBg1 = UIManager.getUISkin("text_bg_2");
         this.textBg1.x = 28;
         this.textBg1.y = 140;
         this.textBg1.width = 147;
         this.textBg1.height = 26;
         this.addChild(this.textBg1);
         this.textBg2 = UIManager.getUISkin("text_bg_2");
         this.textBg2.x = 28;
         this.textBg2.y = 169;
         this.textBg2.width = 147;
         this.textBg2.height = 26;
         this.addChild(this.textBg2);
         this.textBg3 = UIManager.getUISkin("text_bg_2");
         this.textBg3.x = 197;
         this.textBg3.y = 140;
         this.textBg3.width = 147;
         this.textBg3.height = 56;
         this.addChild(this.textBg3);
         this.powerLabel = new Label(Globalization.getString("copy.68"),TextFormatLib.format_0xffb932_12px,null,true);
         this.powerLabel.x = 30;
         this.powerLabel.y = 142;
         this.powerLabel.autoSize = "center";
         this.powerLabel.width = 67;
         this.addChild(this.powerLabel);
         this.powerValue = new Label("5674",TextFormatLib.format_Verdana_0xFFFFFF_12px,null,true);
         this.powerValue.x = 95;
         this.powerValue.y = 142;
         this.powerValue.autoSize = "center";
         this.powerValue.width = 75;
         this.addChild(this.powerValue);
         this.spendBellyLabel = new Label(Globalization.getString("copy.69"),TextFormatLib.format_0xffb932_12px,null,true);
         this.spendBellyLabel.x = 30;
         this.spendBellyLabel.y = 171;
         this.spendBellyLabel.autoSize = "center";
         this.spendBellyLabel.width = 67;
         this.addChild(this.spendBellyLabel);
         this.spendBellyValue = new Label("68464",TextFormatLib.format_Verdana_0xFFFFFF_12px,null,true);
         this.spendBellyValue.x = 95;
         this.spendBellyValue.y = 171;
         this.spendBellyValue.autoSize = "center";
         this.spendBellyValue.width = 75;
         this.addChild(this.spendBellyValue);
         this.getItemLabel = new Label(Globalization.getString("copy.63"),TextFormatLib.format_0xffb932_12px,null,true);
         this.getItemLabel.x = 194;
         this.getItemLabel.y = 160;
         this.getItemLabel.autoSize = "center";
         this.getItemLabel.width = 80;
         this.addChild(this.getItemLabel);
         this.getItem = new Slot();
         this.getItem.x = 274;
         this.getItem.y = 144;
         this.addChild(this.getItem);
         this.confirmBtn = new Button(Globalization.queding,null,75);
         this.confirmBtn.x = 360 - this.confirmBtn.width >> 1;
         this.confirmBtn.y = 219;
         this.addChild(this.confirmBtn);
      }
   }
}

