package mmo.ui.control.window
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.ui.Keyboard;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class VIPPopWindow extends PopUpWindow
   {
      
      public var label:Label = new Label("",TextFormatLib.format_0xFFB932_12px);
      
      private var okBtn:Button;
      
      private var vipBtn:Button;
      
      private var fn:Function;
      
      private var textBg:UISkin = UIManager.getUISkin("pane_bg_light");
      
      private var isShowEffect:Boolean;
      
      public function VIPPopWindow(param1:String, param2:Function = null, param3:Boolean = false, param4:Boolean = false)
      {
         this.allowDrag = true;
         this.fn = param2;
         this.isShowEffect = param4;
         this.textBg.x = 8;
         this.textBg.y = 35;
         if(param3)
         {
            this.label.htmlText = param1;
         }
         else
         {
            this.label.text = param1;
         }
         this.label.multiline = true;
         this.label.wordWrap = true;
         this.label.autoSize = "left";
         this.label.x = this.textBg.x + 10;
         this.label.y = this.textBg.y + 10;
         this.label.width = 230;
         this.textBg.width = this.label.width + 20;
         this.textBg.height = this.label.height + 20;
         this.okBtn = new Button(Globalization.queding,null,70,UIManager.getMultiUISkin("button_big"));
         this.okBtn.y = this.label.height + this.label.y + 15;
         this.okBtn.addEventListener(MouseEvent.CLICK,this.doOk);
         this.vipBtn = new Button(Globalization.getString("ui.23"),null,90,UIManager.getMultiUISkin("battleHelp_Btn_change"));
         this.vipBtn.y = this.label.height + this.label.y + 15;
         this.vipBtn.addEventListener(MouseEvent.CLICK,this.doVip);
         super(266,this.okBtn.y + 40);
         this.okBtn.x = (this.width / 2 - this.okBtn.width) / 2 >> 0;
         this.vipBtn.x = this.width / 2 + 10;
         this.addChild(this.textBg);
         this.addChild(this.label);
         this.addChild(this.okBtn);
         this.addChild(this.vipBtn);
         this.setTitleImageData(UIManager.getUISkin("titleTip").bitmapData);
      }
      
      private function doVip(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.ONLINE_GIVE_GOLD,this.isShowEffect);
         this.close();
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

