package union.view.component
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.input.TextInput;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.enum.TextLib;
   import util.Globalization;
   
   public class ResetPasswordWin extends PopUpWindow
   {
      
      public static const NAME:String = "ResetPasswordWin";
      
      private var textBg:UISkin;
      
      protected var okBtn:Button;
      
      protected var noBtn:Button;
      
      protected var okFn:Function;
      
      private var password1:TextInput;
      
      private var password2:TextInput;
      
      private var password3:TextInput;
      
      public function ResetPasswordWin(param1:Function)
      {
         this.okFn = param1;
         this.allowDrag = true;
         super(310,300);
         this.setTitleImageData(UIManager.getUISkin("titleTip").bitmapData);
         this.textBg = UIManager.getUISkin("pane_bg_light");
         this.textBg.x = 0;
         this.textBg.y = 0;
         this.textBg.width = 300;
         this.textBg.height = 200;
         this.pane.addChild(this.textBg);
         var _loc2_:Label = new Label(Globalization.getString("union.144"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc2_.x = 20;
         _loc2_.y = 60;
         this.pane.addChild(_loc2_);
         var _loc3_:Label = new Label(Globalization.getString("union.145"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc3_.x = 20;
         _loc3_.y = 100;
         this.pane.addChild(_loc3_);
         var _loc4_:Label = new Label(Globalization.getString("union.146"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc4_.x = 20;
         _loc4_.y = 140;
         this.pane.addChild(_loc4_);
         this.password1 = new TextInput("",130);
         this.password1.x = 110;
         this.password1.y = 60;
         this.password1.maxChars = 15;
         this.password1.isPassword = true;
         this.pane.addChild(this.password1);
         this.password2 = new TextInput("",130);
         this.password2.x = 110;
         this.password2.y = 100;
         this.password2.maxChars = 15;
         this.password2.isPassword = true;
         this.pane.addChild(this.password2);
         this.password3 = new TextInput("",130);
         this.password3.x = 110;
         this.password3.y = 140;
         this.password3.maxChars = 15;
         this.password3.isPassword = true;
         this.pane.addChild(this.password3);
         var _loc5_:Label = new Label(Globalization.getString("union.147"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc5_.x = 10;
         _loc5_.y = 10;
         this.pane.addChild(_loc5_);
         var _loc6_:Label = new Label(Globalization.getString("union.148"),TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         _loc6_.x = 70;
         _loc6_.y = 33;
         this.pane.addChild(_loc6_);
         var _loc7_:Label = new Label(Globalization.getString("union.149"),TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         _loc7_.x = 80;
         _loc7_.y = 170;
         this.pane.addChild(_loc7_);
         this.okBtn = new Button(TextLib.text1,null,70,UIManager.getMultiUISkin("button_big"));
         this.okBtn.x = 60;
         this.okBtn.y = 217;
         pane.addChild(this.okBtn);
         this.noBtn = new Button(TextLib.text2,null,70,UIManager.getMultiUISkin("button_big"));
         this.noBtn.x = 180;
         this.noBtn.y = this.okBtn.y;
         pane.addChild(this.noBtn);
         this.okBtn.addEventListener(MouseEvent.CLICK,this.doOk);
         this.noBtn.addEventListener(MouseEvent.CLICK,this.doNo);
      }
      
      protected function doOk(param1:Event) : void
      {
         if(this.password3.text != this.password2.text)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("union.150"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         else if(this.password1.text == this.password2.text)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("union.151"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         else if(this.password2.text.length > 15 || this.password2.text.length < 4)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("union.152"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         else
         {
            this.okFn && this.okFn(this.password1.text,this.password2.text);
            this.close();
         }
      }
      
      protected function doNo(param1:Event) : void
      {
         this.close();
      }
   }
}

