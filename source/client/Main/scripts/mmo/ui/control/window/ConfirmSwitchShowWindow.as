package mmo.ui.control.window
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.ui.Keyboard;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.CheckBox;
   import mmo.ui.control.label.Label;
   import mmo.ui.enum.ConfirmWindowType;
   import mmo.ui.enum.TextLib;
   
   public class ConfirmSwitchShowWindow extends PopUpWindow
   {
      
      protected var label:Label = new Label("",TextFormatLib.format_0xffb932_12px_center);
      
      private var okBtn:Button;
      
      private var noBtn:Button;
      
      public var okFn:Function;
      
      public var noFn:Function;
      
      public var btnType:int;
      
      private var textBg:UISkin = UIManager.getUISkin("pane_bg_light");
      
      public var cbAlertAgain:CheckBox = new CheckBox(TextLib.text5,TextFormatLib.format_0xFFED89_12px);
      
      private var _content:String;
      
      public function ConfirmSwitchShowWindow(param1:String, param2:Function = null, param3:Function = null, param4:int = 0)
      {
         this.allowDrag = true;
         this.textBg.x = 8;
         this.textBg.y = 35;
         this.label.multiline = true;
         this.label.wordWrap = true;
         this.label.x = this.textBg.x + 10;
         this.label.y = this.textBg.y + 10;
         this.label.width = 230;
         this.cbAlertAgain.x = 86;
         this.okBtn = new Button(this.btnType == ConfirmWindowType.YesOrNo ? TextLib.text3 : TextLib.text1,null,70,UIManager.getMultiUISkin("button_big"));
         this.okBtn.x = 40;
         this.noBtn = new Button(this.btnType == ConfirmWindowType.YesOrNo ? TextLib.text4 : TextLib.text2,null,70,UIManager.getMultiUISkin("button_big"));
         this.noBtn.x = 155;
         super(266,this.okBtn.y + 40);
         this.okFn = param2;
         this.noFn = param3;
         this.btnType = param4;
         this.content = param1;
         this.addChild(this.textBg);
         this.addChild(this.label);
         this.addChild(this.okBtn);
         this.addChild(this.noBtn);
         this.addChild(this.cbAlertAgain);
         this.okBtn.addEventListener(MouseEvent.CLICK,this.doOk);
         this.noBtn.addEventListener(MouseEvent.CLICK,this.doNo);
         this.setTitleImageData(UIManager.getUISkin("titleTip").bitmapData);
         this.isLive = true;
      }
      
      public function get content() : String
      {
         return this._content;
      }
      
      public function set content(param1:String) : void
      {
         this._content = param1;
         this.label.htmlText = this.content;
         this.textBg.width = this.label.width + 20;
         this.textBg.height = this.label.textHeight + 20;
         this.cbAlertAgain.y = this.textBg.height + 42;
         this.okBtn.y = this.cbAlertAgain.y + 28;
         this.noBtn.y = this.cbAlertAgain.y + 28;
         setSize(266,this.okBtn.y + 40);
      }
      
      public function get isAlertAgain() : Boolean
      {
         return !this.cbAlertAgain.isCheck;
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
         this.cbAlertAgain.isCheck = false;
         this.noFn && this.noFn();
         this.close();
      }
   }
}

