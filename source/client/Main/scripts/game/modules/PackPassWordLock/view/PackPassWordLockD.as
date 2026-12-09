package game.modules.PackPassWordLock.view
{
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFieldType;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.modules.PackPassWordLock.mediator.PackPassWordLockDMediator;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.comboBox.ComboBox;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class PackPassWordLockD extends PopUpWindow
   {
      
      public static const NAME:String = "PackPassWordLockDWindow";
      
      private var inputText:TextField;
      
      private var comboBox:ComboBox;
      
      private var inputText1:TextField;
      
      public function PackPassWordLockD()
      {
         var _loc4_:UISkin = null;
         var _loc6_:Button = null;
         super(405,215);
         this.setTitleImageData(UIManager.getUISkin("title_lock4").bitmapData);
         titleBmp.y = -15;
         var _loc1_:UISkin = UIManager.getUISkin("black_bg3");
         _loc1_.width = 360;
         _loc1_.height = 165;
         _loc1_.x = 25;
         _loc1_.y = 35;
         this.addChild(_loc1_);
         var _loc2_:Label = new Label();
         _loc2_.htmlText = Globalization.getString("PackPassWordLock.16");
         _loc2_.x = 60;
         _loc2_.y = 55;
         this.addChild(_loc2_);
         this.inputText = new TextField();
         this.inputText.type = TextFieldType.INPUT;
         this.inputText.restrict = "0-9";
         this.inputText.maxChars = 6;
         this.inputText.x = _loc2_.x + _loc2_.width + 10;
         this.inputText.y = _loc2_.y;
         this.inputText.width = 210;
         this.inputText.height = 20;
         this.inputText.displayAsPassword = true;
         this.inputText.textColor = 16777215;
         _loc4_ = UIManager.getUISkin("pane_normal");
         _loc4_.setSize(this.inputText.width + 1,this.inputText.height + 1);
         _loc4_.x = this.inputText.x;
         _loc4_.y = this.inputText.y;
         this.addChild(_loc4_);
         this.addChild(this.inputText);
         _loc2_ = new Label();
         _loc2_.htmlText = Globalization.getString("PackPassWordLock.8");
         _loc2_.x = 75;
         _loc2_.y = 90;
         this.addChild(_loc2_);
         var _loc3_:Array = [{"lbl":Globalization.getString("question.1")},{"lbl":Globalization.getString("question.2")},{"lbl":Globalization.getString("question.3")},{"lbl":Globalization.getString("question.4")},{"lbl":Globalization.getString("question.5")}];
         this.comboBox = new ComboBox(this.inputText.width,_loc3_);
         this.comboBox.x = _loc2_.x + _loc2_.width + 10;
         this.comboBox.y = _loc2_.y;
         this.addChild(this.comboBox);
         _loc2_ = new Label();
         _loc2_.htmlText = Globalization.getString("PackPassWordLock.9");
         _loc2_.x = 57;
         _loc2_.y = 125;
         this.addChild(_loc2_);
         this.inputText1 = new TextField();
         this.inputText1.type = TextFieldType.INPUT;
         this.inputText1.maxChars = 20;
         this.inputText1.x = _loc2_.x + _loc2_.width;
         this.inputText1.y = _loc2_.y;
         this.inputText1.width = this.inputText.width;
         this.inputText1.height = 20;
         this.inputText1.textColor = 16777215;
         _loc4_ = UIManager.getUISkin("pane_normal");
         _loc4_.setSize(this.inputText1.width + 1,this.inputText1.height + 1);
         _loc4_.x = this.inputText1.x;
         _loc4_.y = this.inputText1.y;
         this.addChild(_loc4_);
         this.addChild(this.inputText1);
         var _loc5_:Button = new Button(Globalization.getString("Globalization.37"),null,80,UIManager.getMultiUISkin("button_big"));
         _loc5_.x = 100;
         _loc5_.y = 160;
         _loc5_.addEventListener(MouseEvent.CLICK,this.onOkClick);
         this.addChild(_loc5_);
         _loc6_ = new Button(Globalization.getString("Globalization.38"),null,80,UIManager.getMultiUISkin("button_big"));
         _loc6_.x = _loc5_.x + _loc5_.width + 50;
         _loc6_.y = _loc5_.y;
         _loc6_.addEventListener(MouseEvent.CLICK,this.onNoClick);
         this.addChild(_loc6_);
         AppFacade.instance.registerMediator(new PackPassWordLockDMediator(this));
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
         _loc2_ = MainData.getInstance().packPassWordLockData.questionErrorNum;
         if(_loc2_ >= 10)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("PackPassWordLock.27"),
               "textFormat":TextFormatLib.format_verdana_0xff0000_12px
            });
            return;
         }
         if(this.inputText.text == "" || this.inputText1.text == "")
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("PackPassWordLock.12"),
               "textFormat":TextFormatLib.format_0xFF0000_12px_s
            });
            return;
         }
         PackPassWordLockDataManager.getProxy().unlock(this.inputText.text,1,this.comboBox.selectedIndex,this.inputText1.text);
      }
      
      public function returnPermanentUnlock(param1:SocketDataEvent) : void
      {
         if(param1.data.ret == "ok")
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("PackPassWordLock.18"),
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
            PackPassWordLockDataManager.getProxy().setState(4);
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
               "text":Globalization.getString("PackPassWordLock.33"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
      
      private function onNoClick(param1:MouseEvent) : void
      {
         this.close();
         PackPassWordLockDataManager.getInstance().popUpLockWindow();
      }
      
      override public function close() : void
      {
         AppFacade.instance.removeMediator(PackPassWordLockDMediator.NAME);
         super.close();
      }
   }
}

