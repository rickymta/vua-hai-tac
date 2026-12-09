package game.modules.PackPassWordLock.view
{
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFieldType;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.modules.PackPassWordLock.mediator.PackPassWordLockFMediator;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class PackPassWordLockF extends PopUpWindow
   {
      
      public static const NAME:String = "PackPassWordLockFWindow";
      
      private var oldInputText:TextField;
      
      private var newInputText:TextField;
      
      private var againNewInputText:TextField;
      
      public function PackPassWordLockF()
      {
         var _loc2_:Label = null;
         super(405,225);
         this.setTitleImageData(UIManager.getUISkin("title_lock6").bitmapData);
         titleBmp.y = -15;
         var _loc1_:UISkin = UIManager.getUISkin("black_bg3");
         _loc1_.width = 360;
         _loc1_.height = 170;
         _loc1_.x = 25;
         _loc1_.y = 35;
         this.addChild(_loc1_);
         _loc2_ = new Label();
         _loc2_.htmlText = Globalization.getString("PackPassWordLock.39");
         _loc2_.x = 80;
         _loc2_.y = 55;
         this.addChild(_loc2_);
         this.oldInputText = new TextField();
         this.oldInputText.type = TextFieldType.INPUT;
         this.oldInputText.restrict = "0-9";
         this.oldInputText.maxChars = 6;
         this.oldInputText.x = _loc2_.x + _loc2_.width + 15;
         this.oldInputText.y = _loc2_.y;
         this.oldInputText.width = 210;
         this.oldInputText.height = 20;
         this.oldInputText.displayAsPassword = true;
         this.oldInputText.textColor = 16777215;
         var _loc3_:UISkin = UIManager.getUISkin("pane_normal");
         _loc3_.setSize(this.oldInputText.width + 1,this.oldInputText.height + 1);
         _loc3_.x = this.oldInputText.x;
         _loc3_.y = this.oldInputText.y;
         this.addChild(_loc3_);
         this.addChild(this.oldInputText);
         _loc2_ = new Label();
         _loc2_.htmlText = Globalization.getString("PackPassWordLock.40");
         _loc2_.x = 80;
         _loc2_.y = this.oldInputText.y + 30;
         this.addChild(_loc2_);
         this.newInputText = new TextField();
         this.newInputText.type = TextFieldType.INPUT;
         this.newInputText.restrict = "0-9";
         this.newInputText.maxChars = 6;
         this.newInputText.x = _loc2_.x + _loc2_.width + 15;
         this.newInputText.y = _loc2_.y;
         this.newInputText.width = this.oldInputText.width;
         this.newInputText.height = 20;
         this.newInputText.displayAsPassword = true;
         this.newInputText.textColor = 16777215;
         _loc3_ = UIManager.getUISkin("pane_normal");
         _loc3_.setSize(this.newInputText.width + 1,this.newInputText.height + 1);
         _loc3_.x = this.newInputText.x;
         _loc3_.y = this.newInputText.y;
         this.addChild(_loc3_);
         this.addChild(this.newInputText);
         _loc2_ = new Label();
         _loc2_.htmlText = Globalization.getString("PackPassWordLock.22");
         _loc2_.x = 39;
         _loc2_.y = this.newInputText.y + 30;
         this.addChild(_loc2_);
         this.againNewInputText = new TextField();
         this.againNewInputText.type = TextFieldType.INPUT;
         this.againNewInputText.restrict = "0-9";
         this.againNewInputText.maxChars = 6;
         this.againNewInputText.x = _loc2_.x + _loc2_.width;
         this.againNewInputText.y = _loc2_.y;
         this.againNewInputText.width = this.oldInputText.width;
         this.againNewInputText.height = 20;
         this.againNewInputText.displayAsPassword = true;
         this.againNewInputText.textColor = 16777215;
         _loc3_ = UIManager.getUISkin("pane_normal");
         _loc3_.setSize(this.againNewInputText.width + 1,this.againNewInputText.height + 1);
         _loc3_.x = this.againNewInputText.x;
         _loc3_.y = this.againNewInputText.y;
         this.addChild(_loc3_);
         this.addChild(this.againNewInputText);
         var _loc4_:Button = new Button(Globalization.getString("Globalization.37"),null,80,UIManager.getMultiUISkin("button_big"));
         _loc4_.x = 90;
         _loc4_.y = this.againNewInputText.y + 45;
         _loc4_.addEventListener(MouseEvent.CLICK,this.onOkClick);
         this.addChild(_loc4_);
         var _loc5_:Button = new Button(Globalization.getString("Globalization.38"),null,80,UIManager.getMultiUISkin("button_big"));
         _loc5_.x = _loc4_.x + _loc4_.width + 60;
         _loc5_.y = _loc4_.y;
         _loc5_.addEventListener(MouseEvent.CLICK,this.onNoClick);
         this.addChild(_loc5_);
         AppFacade.instance.registerMediator(new PackPassWordLockFMediator(this));
      }
      
      private function onOkClick(param1:MouseEvent) : void
      {
         var _loc2_:int = MainData.getInstance().packPassWordLockData.passWordErrorNum;
         if(_loc2_ >= 10)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("PackPassWordLock.34"),
               "textFormat":TextFormatLib.format_verdana_0xff0000_12px
            });
            return;
         }
         if(this.oldInputText.text == "" || this.newInputText.text == "" || this.againNewInputText.text == "")
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("PackPassWordLock.12"),
               "textFormat":TextFormatLib.format_0xFF0000_12px_s
            });
            return;
         }
         if(this.newInputText.text.length < 6 || this.againNewInputText.text.length < 6)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("PackPassWordLock.24"),
               "textFormat":TextFormatLib.format_0xFF0000_12px_s
            });
            return;
         }
         if(this.oldInputText.text == this.newInputText.text)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("PackPassWordLock.35"),
               "textFormat":TextFormatLib.format_0xFF0000_12px_s
            });
            return;
         }
         if(this.newInputText.text != this.againNewInputText.text)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("PackPassWordLock.13"),
               "textFormat":TextFormatLib.format_0xFF0000_12px_s
            });
            return;
         }
         PackPassWordLockDataManager.getProxy().changePassWord(this.oldInputText.text,this.newInputText.text,this.againNewInputText.text);
      }
      
      public function returnChangePassWord(param1:SocketDataEvent) : void
      {
         if(param1.data.ret == "ok")
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("PackPassWordLock.23"),
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
            PackPassWordLockDataManager.getInstance().popUpLockWindow();
            MainData.getInstance().packPassWordLockData.state = 2;
            this.close();
         }
         else
         {
            if(param1.data.failures_password)
            {
               MainData.getInstance().packPassWordLockData.passWordErrorNum = param1.data.failures_password;
            }
            if(param1.data.failures_question)
            {
               MainData.getInstance().packPassWordLockData.questionErrorNum = param1.data.failures_question;
            }
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("PackPassWordLock.31"),
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
         }
      }
      
      private function onNoClick(param1:MouseEvent) : void
      {
         PackPassWordLockDataManager.getInstance().popUpLockWindow();
         this.close();
      }
      
      override public function close() : void
      {
         AppFacade.instance.removeMediator(PackPassWordLockFMediator.NAME);
         super.close();
      }
   }
}

