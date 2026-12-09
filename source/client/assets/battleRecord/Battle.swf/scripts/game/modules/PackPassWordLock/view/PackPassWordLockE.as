package game.modules.PackPassWordLock.view
{
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFieldType;
   import flash.text.TextFormat;
   import flash.text.TextFormatAlign;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.modules.PackPassWordLock.mediator.PackPassWordLockEMediator;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.TextButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   import util.HTMLForTextField;
   
   public class PackPassWordLockE extends PopUpWindow
   {
      
      public static const NAME:String = "PackPassWordLockEWindow";
      
      private var inputText:TextField;
      
      public function PackPassWordLockE(param1:int = 375, param2:int = 215, param3:UISkin = null, param4:Boolean = true)
      {
         var _loc12_:Button = null;
         super(617,356,UIManager.getUISkin("PackPassWordLock_Bg"));
         this.setTitleImageData(UIManager.getUISkin("title_lock1").bitmapData);
         titleBmp.x += 50;
         titleBmp.y = 20;
         closeBtn.x = this.width - closeBtn.width - 58;
         closeBtn.y = 31;
         var _loc5_:TextFormat = new TextFormat();
         _loc5_.leading = 5;
         var _loc6_:Label = new Label("",null,null,false);
         _loc6_.htmlText = Globalization.getString("PackPassWordLock.41");
         if(MainData.getInstance().packPassWordLockData.state == 2)
         {
            _loc6_.htmlText = Globalization.getString("PackPassWordLock.42");
         }
         _loc6_.x = 305;
         _loc6_.y = 80;
         _loc6_.autoSize = TextFormatAlign.CENTER;
         this.addChild(_loc6_);
         _loc6_ = new Label();
         _loc6_.htmlText = Globalization.getString("PackPassWordLock.16");
         _loc6_.x = 250;
         _loc6_.y = 145 - 22;
         this.addChild(_loc6_);
         this.inputText = new TextField();
         this.inputText.type = TextFieldType.INPUT;
         this.inputText.restrict = "0-9";
         this.inputText.maxChars = 6;
         this.inputText.x = _loc6_.x + _loc6_.width + 5;
         this.inputText.y = _loc6_.y;
         this.inputText.width = 150;
         this.inputText.height = 20;
         this.inputText.displayAsPassword = true;
         this.inputText.textColor = 16777215;
         var _loc7_:UISkin = UIManager.getUISkin("pane_normal");
         _loc7_.setSize(this.inputText.width + 1,this.inputText.height + 1);
         _loc7_.x = this.inputText.x;
         _loc7_.y = this.inputText.y;
         this.addChild(_loc7_);
         this.addChild(this.inputText);
         var _loc8_:TextButton = new TextButton("",60);
         _loc8_.htmlText = HTMLForTextField.getUnderlineTag(Globalization.getString("PackPassWordLock.19"));
         _loc8_.x = 485;
         _loc8_.y = 127 - 25;
         _loc8_.addEventListener(MouseEvent.CLICK,this.onForgotPasswordClick);
         this.addChild(_loc8_);
         var _loc9_:TextButton = new TextButton("",60);
         _loc9_.htmlText = HTMLForTextField.getUnderlineTag(Globalization.getString("PackPassWordLock.20"));
         _loc9_.x = _loc8_.x;
         _loc9_.y = _loc8_.y + 22;
         _loc9_.addEventListener(MouseEvent.CLICK,this.onChangePasswordClick);
         this.addChild(_loc9_);
         var _loc10_:TextButton = new TextButton("",60);
         _loc10_.htmlText = HTMLForTextField.getUnderlineTag(Globalization.getString("PackPassWordLock.21"));
         _loc10_.x = _loc8_.x;
         _loc10_.y = _loc9_.y + 22;
         _loc10_.addEventListener(MouseEvent.CLICK,this.onPermanentlyRemoveClick);
         this.addChild(_loc10_);
         _loc6_ = new Label();
         _loc6_.width = 245;
         _loc6_.wordWrap = true;
         _loc6_.htmlText = Globalization.getString("PackPassWordLock.38");
         _loc6_.setTextFormat(_loc5_);
         _loc6_.x = 265;
         _loc6_.y = 195 - 22;
         this.addChild(_loc6_);
         var _loc11_:Button = new Button(Globalization.getString("Globalization.37"),null,80,UIManager.getMultiUISkin("button_big"));
         _loc11_.x = _loc6_.x + 30;
         _loc11_.y = _loc6_.y + 70;
         _loc11_.addEventListener(MouseEvent.CLICK,this.onOkClick);
         this.addChild(_loc11_);
         _loc12_ = new Button(Globalization.getString("Globalization.38"),null,80,UIManager.getMultiUISkin("button_big"));
         _loc12_.x = _loc11_.x + _loc11_.width + 40;
         _loc12_.y = _loc11_.y;
         _loc12_.addEventListener(MouseEvent.CLICK,this.onNoClick);
         this.addChild(_loc12_);
         AppFacade.instance.registerMediator(new PackPassWordLockEMediator(this));
      }
      
      private function onForgotPasswordClick(param1:MouseEvent) : void
      {
         var _loc2_:PackPassWordLockG = null;
         this.close();
         if(!PopUpCenter.containsWin(PackPassWordLockG.NAME))
         {
            _loc2_ = new PackPassWordLockG();
            PopUpCenter.addPopUp(PackPassWordLockG.NAME,_loc2_,true,true);
         }
      }
      
      private function onChangePasswordClick(param1:MouseEvent) : void
      {
         var _loc2_:PackPassWordLockF = null;
         this.close();
         if(!PopUpCenter.containsWin(PackPassWordLockF.NAME))
         {
            _loc2_ = new PackPassWordLockF();
            PopUpCenter.addPopUp(PackPassWordLockF.NAME,_loc2_,true,true);
         }
      }
      
      private function onPermanentlyRemoveClick(param1:MouseEvent) : void
      {
         var _loc2_:PackPassWordLockD = null;
         this.close();
         if(!PopUpCenter.containsWin(PackPassWordLockD.NAME))
         {
            _loc2_ = new PackPassWordLockD();
            PopUpCenter.addPopUp(PackPassWordLockD.NAME,_loc2_,true,true);
         }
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
         if(MainData.getInstance().packPassWordLockData.state == 3)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("PackPassWordLock.32"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            this.close();
         }
         else
         {
            if(this.inputText.text == "")
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("PackPassWordLock.36"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px_s
               });
               return;
            }
            PackPassWordLockDataManager.getProxy().unlock(this.inputText.text);
         }
      }
      
      public function returnUnLock(param1:SocketDataEvent) : void
      {
         if(param1.data.ret == "ok")
         {
            MainData.getInstance().packPassWordLockData.state = 3;
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("PackPassWordLock.18"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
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
               "text":Globalization.getString("PackPassWordLock.17"),
               "textFormat":TextFormatLib.format_0xFF0000_12px_s
            });
         }
      }
      
      private function onNoClick(param1:MouseEvent) : void
      {
         this.close();
      }
      
      override public function close() : void
      {
         AppFacade.instance.removeMediator(PackPassWordLockEMediator.NAME);
         super.close();
      }
   }
}

