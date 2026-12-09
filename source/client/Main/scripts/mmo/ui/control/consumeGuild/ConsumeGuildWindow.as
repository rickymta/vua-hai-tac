package mmo.ui.control.consumeGuild
{
   import flash.events.MouseEvent;
   import flash.ui.Keyboard;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class ConsumeGuildWindow extends PopUpWindow
   {
      
      private var _bg:UISkin = UIManager.getUISkin("pane_bg_light");
      
      protected var lackLabel:Label;
      
      protected var consumeLabel:Label;
      
      protected var guildBtn1:Button;
      
      protected var guildBtn2:Button;
      
      protected var confirmBtn:Button;
      
      private var _confirmFn:Function;
      
      public function ConsumeGuildWindow(param1:String, param2:String, param3:String, param4:String, param5:Function = null)
      {
         this.allowDrag = true;
         this._confirmFn = param5;
         this.lackLabel = new Label(param1,TextFormatLib.format_0xffb932_12px_center);
         this.lackLabel.wordWrap = true;
         this.lackLabel.multiline = true;
         this.lackLabel.y = this._bg.y + 15;
         this.lackLabel.x = this._bg.x + 10;
         this.lackLabel.width = 230;
         this.consumeLabel = new Label(param2,TextFormatLib.format_0x00FF00_12px_center_verdana,null,true);
         this.consumeLabel.wordWrap = true;
         this.consumeLabel.multiline = true;
         this.consumeLabel.y = this.lackLabel.y + 20;
         this.consumeLabel.x = this._bg.x + 10;
         this.consumeLabel.width = 230;
         this.guildBtn1 = new Button(param3,null,80,UIManager.getMultiUISkin("battleHelp_Btn_change"));
         this.guildBtn1.y = this.consumeLabel.y + this.consumeLabel.height + 15;
         this.guildBtn1.x = (260 - this.guildBtn1.width) / 2 - 48;
         this.guildBtn2 = new Button(param4,null,80,UIManager.getMultiUISkin("battleHelp_Btn_change"));
         this.guildBtn2.y = this.guildBtn1.y;
         this.guildBtn2.x = (260 - this.guildBtn2.width) / 2 + 53;
         this._bg.setSize(248,this.guildBtn2.y + this.guildBtn2.height + 20);
         this.confirmBtn = new Button(Globalization.getString("Gl.161"),null,70,UIManager.getMultiUISkin("button_big"));
         this.confirmBtn.x = (260 - this.confirmBtn.width) / 2;
         this.confirmBtn.y = this._bg.y + this._bg.height + 5;
         super(260,this.confirmBtn.y + this.confirmBtn.height + 45);
         pane.addChild(this._bg);
         pane.addChild(this.lackLabel);
         pane.addChild(this.consumeLabel);
         pane.addChild(this.guildBtn1);
         pane.addChild(this.guildBtn2);
         pane.addChild(this.confirmBtn);
         this.setTitleImageData(UIManager.getUISkin("titleTip").bitmapData);
         this.confirmBtn.addEventListener(MouseEvent.CLICK,this.onConfirmBtnHandler);
      }
      
      private function onConfirmBtnHandler(param1:MouseEvent) : void
      {
         this.close();
         this._confirmFn && this._confirmFn();
      }
      
      override public function handlerKeyboard(param1:Object) : void
      {
         if(param1 == Keyboard.ENTER)
         {
            this._confirmFn();
         }
      }
   }
}

