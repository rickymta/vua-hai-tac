package gemInlay.view.mc
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.enum.ConfirmWindowType;
   import util.Globalization;
   
   public class ConfirmWin extends PopUpWindow
   {
      
      protected var label:Label = new Label("",TextFormatLib.white_12px);
      
      private var okBtn:Button;
      
      private var noBtn:Button;
      
      private var okFn:Function;
      
      private var noFn:Function;
      
      private var textBg:UISkin = UIManager.getUISkin("pane_bg_light");
      
      public function ConfirmWin(param1:String, param2:Function = null, param3:Function = null, param4:int = 0)
      {
         this.allowDrag = true;
         this.okFn = param2;
         this.noFn = param3;
         this.label.htmlText = param1;
         this.label.multiline = true;
         this.label.wordWrap = true;
         this.label.x = 37;
         this.label.y = 42;
         this.label.width = 230;
         this.okBtn = new Button(param4 == ConfirmWindowType.YesOrNo ? Globalization.getString("confirm.1") : Globalization.getString("Gl.161"),null,70);
         this.okBtn.y = this.label.height + this.label.y + 10;
         this.noBtn = new Button(param4 == ConfirmWindowType.YesOrNo ? Globalization.getString("confirm.2") : Globalization.getString("Title.8"),null,70);
         this.noBtn.y = this.okBtn.y;
         this.textBg.x = 8;
         this.textBg.y = 35;
         this.label.x = this.textBg.x + 10;
         this.label.y = this.textBg.y + 10;
         super(300,this.noBtn.y + 40);
         this.okBtn.x = (this.width - this.okBtn.width) / 2 - 43;
         this.noBtn.x = (this.width - this.noBtn.width) / 2 + 39;
         this.textBg.width = this.label.width + 20;
         this.textBg.height = this.label.height + 20;
         this.addChild(this.textBg);
         this.addChild(this.label);
         this.addChild(this.okBtn);
         this.addChild(this.noBtn);
         this.okBtn.addEventListener(MouseEvent.CLICK,this.doOk);
         this.noBtn.addEventListener(MouseEvent.CLICK,this.doNo);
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

