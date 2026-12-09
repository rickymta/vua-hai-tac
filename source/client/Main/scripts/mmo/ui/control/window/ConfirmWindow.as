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
   import mmo.ui.enum.ConfirmWindowType;
   import mmo.ui.enum.TextLib;
   
   public class ConfirmWindow extends PopUpWindow
   {
      
      protected var label:Label = new Label("",TextFormatLib.format_0xFFB932_12px);
      
      protected var okBtn:Button;
      
      protected var noBtn:Button;
      
      private var okFn:Function;
      
      private var noFn:Function;
      
      private var textBg:UISkin = UIManager.getUISkin("pane_bg_light");
      
      public function ConfirmWindow(param1:String, param2:Function = null, param3:Function = null, param4:int = 0)
      {
         this.allowDrag = true;
         this.okFn = param2;
         this.noFn = param3;
         this.textBg.x = 8;
         this.textBg.y = 35;
         this.label.htmlText = param1;
         this.label.multiline = true;
         this.label.wordWrap = true;
         this.label.x = this.textBg.x + 10;
         this.label.y = this.textBg.y + 10;
         this.label.width = 235;
         this.textBg.width = this.label.width + 20;
         this.textBg.height = this.label.textHeight + 20;
         this.okBtn = new Button(param4 == ConfirmWindowType.YesOrNo ? TextLib.text3 : TextLib.text1,null,70,UIManager.getMultiUISkin("button_big"));
         this.okBtn.y = this.label.height + this.label.y + 15;
         this.noBtn = new Button(param4 == ConfirmWindowType.YesOrNo ? TextLib.text4 : TextLib.text2,null,70,UIManager.getMultiUISkin("button_big"));
         this.noBtn.y = this.okBtn.y;
         super(266,this.noBtn.y + 40);
         this.okBtn.x = (this.width - this.okBtn.width) / 2 - 53;
         this.noBtn.x = (this.width - this.noBtn.width) / 2 + 53;
         this.addChild(this.textBg);
         this.addChild(this.label);
         this.addChild(this.okBtn);
         this.addChild(this.noBtn);
         this.okBtn.addEventListener(MouseEvent.CLICK,this.doOk);
         this.noBtn.addEventListener(MouseEvent.CLICK,this.doNo);
         this.setTitleImageData(UIManager.getUISkin("titleTip").bitmapData);
      }
      
      override public function handlerKeyboard(param1:Object) : void
      {
         if(param1 == Keyboard.ENTER)
         {
            this.doOk(null);
         }
      }
      
      override protected function onExitBtnClick(param1:Event) : void
      {
         this.doNo(null);
      }
      
      private function doOk(param1:Event) : void
      {
         this.okFn && this.okFn();
         this.close();
      }
      
      private function doNo(param1:Event) : void
      {
         this.noFn && this.noFn();
         this.close();
      }
   }
}

