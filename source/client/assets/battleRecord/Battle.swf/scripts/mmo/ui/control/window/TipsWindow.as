package mmo.ui.control.window
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.ui.Keyboard;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class TipsWindow extends PopUpWindow
   {
      
      public var label:Label = new Label("",TextFormatLib.format_0xFFB932_12px);
      
      public var textContent:Label = new Label("",TextFormatLib.format_0x00FF00_12px);
      
      private var okBtn:Button = new Button(Globalization.queding,null,70,UIManager.getMultiUISkin("button_big"));
      
      private var fn:Function;
      
      public var btn1:Button = new Button("",null,80,UIManager.getMultiUISkin("button_big"));
      
      public var btn2:Button = new Button("",null,80,UIManager.getMultiUISkin("button_big"));
      
      private var textBg:UISkin = UIManager.getUISkin("pane_bg_light");
      
      public function TipsWindow(param1:String, param2:String, param3:Function = null)
      {
         this.allowDrag = true;
         this.fn = param3;
         this.textBg.x = 8;
         this.textBg.y = 35;
         this.textBg.width = 250;
         this.label.htmlText = param1;
         this.label.autoSize = "left";
         this.label.x = (this.textBg.width - this.label.width) / 2 + this.textBg.x >> 0;
         this.label.y = this.textBg.y + 10;
         this.textContent.htmlText = param2;
         this.textContent.autoSize = "left";
         this.textContent.multiline = true;
         this.textContent.wordWrap = true;
         this.textContent.x = this.textBg.x + 10;
         this.textContent.width = 230;
         this.textContent.y = this.label.y + this.label.height + 5;
         this.btn1.y = this.btn2.y = this.textContent.y + this.textContent.height + 5;
         this.btn1.x = 25;
         this.btn2.x = 163;
         this.textBg.height = this.btn1.y + 50 - this.label.y;
         this.okBtn.y = this.textBg.height + this.textBg.y + 7;
         this.okBtn.addEventListener(MouseEvent.CLICK,this.doOk);
         super(266,this.okBtn.y + 40);
         this.okBtn.x = (this.width - this.okBtn.width) / 2 >> 0;
         this.addChild(this.textBg);
         this.addChild(this.label);
         this.addChild(this.btn1);
         this.addChild(this.btn2);
         this.addChild(this.textContent);
         this.addChild(this.okBtn);
         this.setTitleImageData(UIManager.getUISkin("titleTip").bitmapData);
      }
      
      override public function handlerKeyboard(param1:Object) : void
      {
         if(param1 == Keyboard.ENTER)
         {
            this.doOk(null);
         }
      }
      
      private function doOk(param1:Event) : void
      {
         this.fn && this.fn();
         this.close();
      }
   }
}

