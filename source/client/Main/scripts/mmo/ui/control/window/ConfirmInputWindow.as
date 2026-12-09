package mmo.ui.control.window
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.input.TextInput;
   import mmo.ui.control.label.Label;
   import mmo.ui.enum.ConfirmWindowType;
   import mmo.ui.enum.TextLib;
   
   public class ConfirmInputWindow extends PopUpWindow
   {
      
      protected var label:Label;
      
      protected var okBtn:Button;
      
      protected var noBtn:Button;
      
      protected var okFn:Function;
      
      protected var noFn:Function;
      
      protected var txtinput:TextInput;
      
      public function ConfirmInputWindow(param1:String, param2:Function = null, param3:Function = null, param4:int = 1)
      {
         super();
         this.allowDrag = true;
         this.okFn = param2;
         this.noFn = param3;
         this.label = new Label(param1,TextFormatLib.white_12px);
         this.label.multiline = true;
         this.label.wordWrap = true;
         this.label.x = 37;
         this.label.y = 42;
         this.label.width = 230;
         this.label.autoSize = "left";
         this.label.mouseEnabled = false;
         this.addChild(this.label);
         this.txtinput = new TextInput("",212);
         addChild(this.txtinput);
         this.txtinput.y = this.label.height + this.label.y + 15;
         this.txtinput.x = (this.width - this.txtinput.width >> 1) + 13;
         this.okBtn = new Button(param4 == ConfirmWindowType.YesOrNo ? TextLib.text3 : TextLib.text1,null,70);
         this.okBtn.x = (this.width - this.okBtn.width) / 2 - 33;
         this.okBtn.y = this.txtinput.y + this.txtinput.height + 20;
         this.addChild(this.okBtn);
         this.noBtn = new Button(param4 == ConfirmWindowType.YesOrNo ? TextLib.text4 : TextLib.text2,null,70);
         this.noBtn.x = (this.width - this.noBtn.width) / 2 + 49;
         this.noBtn.y = this.okBtn.y;
         this.addChild(this.noBtn);
         this.okBtn.addEventListener(MouseEvent.CLICK,this.doOk);
         this.noBtn.addEventListener(MouseEvent.CLICK,this.doNo);
         setSize(300,this.okBtn.y + 40);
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

