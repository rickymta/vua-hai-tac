package game.modules.PackPassWordLock.view
{
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFieldType;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.modules.PackPassWordLock.mediator.PackPassWordLockGMediator;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.comboBox.ComboBox;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class PackPassWordLockG extends PopUpWindow
   {
      
      public static const NAME:String = "PackPassWordLockGWindow";
      
      private var comboBox:ComboBox;
      
      private var inputText:TextField;
      
      public function PackPassWordLockG()
      {
         super(405,215);
         this.setTitleImageData(UIManager.getUISkin("title_lock5").bitmapData);
         titleBmp.y = -15;
         var _loc1_:UISkin = UIManager.getUISkin("black_bg3");
         _loc1_.width = 360;
         _loc1_.height = 165;
         _loc1_.x = 25;
         _loc1_.y = 35;
         this.addChild(_loc1_);
         var _loc2_:Label = new Label();
         _loc2_.htmlText = Globalization.getString("PackPassWordLock.8");
         _loc2_.x = 65;
         _loc2_.y = 55;
         this.addChild(_loc2_);
         var _loc3_:Array = [{"lbl":Globalization.getString("question.1")},{"lbl":Globalization.getString("question.2")},{"lbl":Globalization.getString("question.3")},{"lbl":Globalization.getString("question.4")},{"lbl":Globalization.getString("question.5")}];
         this.comboBox = new ComboBox(210,_loc3_);
         this.comboBox.x = _loc2_.x + _loc2_.width + 10;
         this.comboBox.y = _loc2_.y;
         this.addChild(this.comboBox);
         _loc2_ = new Label();
         _loc2_.htmlText = Globalization.getString("PackPassWordLock.9");
         _loc2_.x = 40;
         _loc2_.y = 90;
         this.addChild(_loc2_);
         this.inputText = new TextField();
         this.inputText.type = TextFieldType.INPUT;
         this.inputText.maxChars = 20;
         this.inputText.x = _loc2_.x + _loc2_.width + 6;
         this.inputText.y = _loc2_.y;
         this.inputText.width = this.comboBox.width;
         this.inputText.height = 20;
         this.inputText.textColor = 16777215;
         var _loc4_:UISkin = UIManager.getUISkin("pane_normal");
         _loc4_.setSize(this.inputText.width + 1,this.inputText.height + 1);
         _loc4_.x = this.inputText.x;
         _loc4_.y = this.inputText.y;
         this.addChild(_loc4_);
         this.addChild(this.inputText);
         var _loc5_:Button = new Button(Globalization.getString("Globalization.37"),null,80,UIManager.getMultiUISkin("button_big"));
         _loc5_.x = 100;
         _loc5_.y = 140;
         _loc5_.addEventListener(MouseEvent.CLICK,this.onOkClick);
         this.addChild(_loc5_);
         var _loc6_:Button = new Button(Globalization.getString("Globalization.38"),null,80,UIManager.getMultiUISkin("button_big"));
         _loc6_.x = _loc5_.x + _loc5_.width + 50;
         _loc6_.y = _loc5_.y;
         _loc6_.addEventListener(MouseEvent.CLICK,this.onNoClick);
         this.addChild(_loc6_);
         AppFacade.instance.registerMediator(new PackPassWordLockGMediator(this));
      }
      
      private function onOkClick(param1:MouseEvent) : void
      {
         var _loc2_:int = MainData.getInstance().packPassWordLockData.questionErrorNum;
         if(_loc2_ >= 10)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("PackPassWordLock.27"),
               "textFormat":TextFormatLib.format_verdana_0xff0000_12px
            });
            return;
         }
         if(this.inputText.text == "")
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("PackPassWordLock.12"),
               "textFormat":TextFormatLib.format_verdana_0xff0000_12px
            });
            return;
         }
         PackPassWordLockDataManager.getProxy().passWordReset(this.comboBox.selectedIndex,this.inputText.text);
      }
      
      public function returnPassWordReset(param1:SocketDataEvent) : void
      {
         var _loc2_:PackPassWordLockC = null;
         if(param1.data.ret == "ok")
         {
            MainData.getInstance().packPassWordLockData.encryptedAnswers = this.inputText.text;
            MainData.getInstance().packPassWordLockData.questionIndex = this.comboBox.selectedIndex;
            if(!PopUpCenter.containsWin(PackPassWordLockH.NAME))
            {
               _loc2_ = new PackPassWordLockC(false);
               PopUpCenter.addPopUp(PackPassWordLockC.NAME,_loc2_,true,true);
            }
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
               "text":Globalization.getString("PackPassWordLock.30"),
               "textFormat":TextFormatLib.format_verdana_0xff0000_12px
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
         AppFacade.instance.removeMediator(PackPassWordLockGMediator.NAME);
         super.close();
      }
   }
}

