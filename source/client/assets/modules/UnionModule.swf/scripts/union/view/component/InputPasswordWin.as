package union.view.component
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.input.TextInput;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.enum.ConfirmWindowType;
   import mmo.ui.enum.TextLib;
   import util.Globalization;
   
   public class InputPasswordWin extends PopUpWindow
   {
      
      public static const NAME:String = "InputPasswordWin";
      
      protected var label:Label;
      
      protected var okBtn:Button;
      
      protected var noBtn:Button;
      
      protected var okFn:Function;
      
      protected var noFn:Function;
      
      protected var txtinput:TextInput;
      
      private var textBg:UISkin;
      
      public function InputPasswordWin(param1:Function = null, param2:int = 1)
      {
         super();
         this.setTitleImageData(UIManager.getUISkin("titleTip").bitmapData);
         this.allowDrag = true;
         this.textBg = UIManager.getUISkin("pane_bg_light");
         this.textBg.x = 0;
         this.textBg.y = 0;
         this.textBg.width = 280;
         this.textBg.height = 83;
         this.pane.addChild(this.textBg);
         this.okFn = param1;
         this.noFn = this.noFn;
         this.label = new Label(Globalization.getString("union.143"),TextFormatLib.format_0xFFB932_12px);
         this.label.multiline = true;
         this.label.wordWrap = true;
         this.label.x = 37;
         this.label.y = 42;
         this.label.width = 230;
         this.label.autoSize = "left";
         this.label.mouseEnabled = false;
         this.addChild(this.label);
         this.txtinput = new TextInput("",130);
         this.txtinput.isPassword = true;
         addChild(this.txtinput);
         this.txtinput.y = this.label.height + this.label.y + 15;
         this.txtinput.x = 75;
         this.okBtn = new Button(param2 == ConfirmWindowType.YesOrNo ? TextLib.text3 : TextLib.text1,null,70,UIManager.getMultiUISkin("button_big"));
         this.okBtn.x = (this.width - this.okBtn.width) / 2 - 33;
         this.okBtn.y = this.txtinput.y + this.txtinput.height + 30;
         this.addChild(this.okBtn);
         this.noBtn = new Button(param2 == ConfirmWindowType.YesOrNo ? TextLib.text4 : TextLib.text2,null,70,UIManager.getMultiUISkin("button_big"));
         this.noBtn.x = (this.width - this.noBtn.width) / 2 + 49;
         this.noBtn.y = this.okBtn.y;
         this.addChild(this.noBtn);
         this.okBtn.addEventListener(MouseEvent.CLICK,this.doOk);
         this.noBtn.addEventListener(MouseEvent.CLICK,this.doNo);
         setSize(290,this.okBtn.y + 40);
      }
      
      public function get textbox() : TextInput
      {
         return this.txtinput;
      }
      
      override protected function onExitBtnClick(param1:Event) : void
      {
         this.doNo(null);
      }
      
      protected function doOk(param1:Event) : void
      {
         this.okFn && this.okFn(this.txtinput.text);
         this.close();
      }
      
      protected function doNo(param1:Event) : void
      {
         this.noFn && this.noFn();
         this.close();
      }
   }
}

