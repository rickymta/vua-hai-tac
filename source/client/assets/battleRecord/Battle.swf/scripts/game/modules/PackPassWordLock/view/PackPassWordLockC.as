package game.modules.PackPassWordLock.view
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFieldType;
   import flash.text.TextFormat;
   import game.CheckShildChar;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.modules.PackPassWordLock.mediator.PackPassWordLockCMediator;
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
   
   public class PackPassWordLockC extends PopUpWindow
   {
      
      public static const NAME:String = "PackPassWordLockCWindow";
      
      private var inputText:TextField;
      
      private var againInputText:TextField;
      
      private var comboBox:ComboBox;
      
      private var resultText:TextField;
      
      public function PackPassWordLockC(param1:Boolean = true)
      {
         var _loc2_:Label = null;
         super(617,356,UIManager.getUISkin("PackPassWordLock_Bg"));
         if(param1)
         {
            this.setTitleImageData(UIManager.getUISkin("title_lock1").bitmapData);
         }
         else
         {
            this.setTitleImageData(UIManager.getUISkin("title_lock7").bitmapData);
         }
         titleBmp.x += 50;
         titleBmp.y = 20;
         closeBtn.x = this.width - closeBtn.width - 58;
         closeBtn.y = 31;
         var _loc3_:int = 255;
         var _loc4_:int = 85;
         _loc2_ = new Label();
         _loc2_.htmlText = Globalization.getString("PackPassWordLock.6");
         _loc2_.x = _loc3_;
         _loc2_.y = _loc4_;
         this.addChild(_loc2_);
         this.inputText = new TextField();
         this.inputText.type = TextFieldType.INPUT;
         this.inputText.restrict = "0-9";
         this.inputText.maxChars = 6;
         this.inputText.x = _loc2_.x + _loc2_.width + 5;
         this.inputText.y = _loc2_.y;
         this.inputText.width = 145;
         this.inputText.height = 20;
         this.inputText.displayAsPassword = true;
         this.inputText.textColor = 16777215;
         var _loc5_:UISkin = UIManager.getUISkin("pane_normal");
         _loc5_.setSize(this.inputText.width + 1,this.inputText.height + 1);
         _loc5_.x = this.inputText.x;
         _loc5_.y = this.inputText.y;
         this.addChild(_loc5_);
         this.addChild(this.inputText);
         _loc2_ = new Label();
         _loc2_.htmlText = Globalization.getString("PackPassWordLock.7");
         _loc2_.x = _loc3_;
         _loc2_.y = this.inputText.y + 30;
         this.addChild(_loc2_);
         this.againInputText = new TextField();
         this.againInputText.type = TextFieldType.INPUT;
         this.againInputText.restrict = "0-9";
         this.againInputText.maxChars = 6;
         this.againInputText.x = this.inputText.x;
         this.againInputText.y = _loc2_.y;
         this.againInputText.width = this.inputText.width;
         this.againInputText.height = 20;
         this.againInputText.displayAsPassword = true;
         this.againInputText.textColor = 16777215;
         _loc5_ = UIManager.getUISkin("pane_normal");
         _loc5_.setSize(this.againInputText.width + 1,this.againInputText.height + 1);
         _loc5_.x = this.againInputText.x;
         _loc5_.y = this.againInputText.y;
         this.addChild(_loc5_);
         this.addChild(this.againInputText);
         _loc2_ = new Label();
         _loc2_.htmlText = Globalization.getString("PackPassWordLock.8");
         _loc2_.x = _loc3_;
         _loc2_.y = this.againInputText.y + 30;
         this.addChild(_loc2_);
         var _loc6_:Array = [{"lbl":Globalization.getString("question.1")},{"lbl":Globalization.getString("question.2")},{"lbl":Globalization.getString("question.3")},{"lbl":Globalization.getString("question.4")},{"lbl":Globalization.getString("question.5")}];
         this.comboBox = new ComboBox(this.inputText.width,_loc6_);
         this.comboBox.x = this.inputText.x;
         this.comboBox.y = _loc2_.y;
         this.addChild(this.comboBox);
         _loc2_ = new Label();
         _loc2_.htmlText = Globalization.getString("PackPassWordLock.9");
         _loc2_.x = _loc3_;
         _loc2_.y = this.comboBox.y + 30;
         this.addChild(_loc2_);
         this.resultText = new TextField();
         this.resultText.type = TextFieldType.INPUT;
         this.resultText.maxChars = 20;
         this.resultText.x = this.inputText.x;
         this.resultText.y = _loc2_.y;
         this.resultText.width = this.inputText.width;
         this.resultText.height = 20;
         this.resultText.textColor = 16777215;
         _loc5_ = UIManager.getUISkin("pane_normal");
         _loc5_.setSize(this.resultText.width + 1,this.resultText.height + 1);
         _loc5_.x = this.resultText.x;
         _loc5_.y = this.resultText.y;
         this.addChild(_loc5_);
         this.addChild(this.resultText);
         _loc2_ = new Label();
         _loc2_.htmlText = Globalization.getString("PackPassWordLock.10");
         _loc2_.x = _loc3_ + 15;
         _loc2_.y = 210;
         this.addChild(_loc2_);
         var _loc7_:TextFormat = new TextFormat();
         _loc7_.leading = 5;
         _loc2_ = new Label();
         _loc2_.htmlText = Globalization.getString("PackPassWordLock.11");
         _loc2_.setTextFormat(_loc7_);
         _loc2_.x = _loc3_ + 70;
         _loc2_.y = 210;
         this.addChild(_loc2_);
         var _loc8_:Button = new Button(Globalization.getString("Globalization.37"),null,80,UIManager.getMultiUISkin("button_big"));
         _loc8_.x = 315;
         _loc8_.y = 270 - 15;
         _loc8_.addEventListener(MouseEvent.CLICK,this.onOkClick);
         this.addChild(_loc8_);
         var _loc9_:Button = new Button(Globalization.getString("Globalization.38"),null,80,UIManager.getMultiUISkin("button_big"));
         _loc9_.x = _loc8_.x + _loc8_.width + 30;
         _loc9_.y = _loc8_.y;
         _loc9_.addEventListener(MouseEvent.CLICK,this.onNoClick);
         this.addChild(_loc9_);
         AppFacade.instance.registerMediator(new PackPassWordLockCMediator(this));
      }
      
      private function onOkClick(param1:MouseEvent) : void
      {
         if(this.inputText.text == "" || this.againInputText.text == "" || this.resultText.text == "")
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("PackPassWordLock.12"),
               "textFormat":TextFormatLib.format_0xFF0000_12px_s
            });
            return;
         }
         if(this.inputText.text.length < 6 || this.againInputText.text.length < 6)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("PackPassWordLock.24"),
               "textFormat":TextFormatLib.format_0xFF0000_12px_s
            });
            return;
         }
         if(this.inputText.text != this.againInputText.text)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("PackPassWordLock.13"),
               "textFormat":TextFormatLib.format_0xFF0000_12px_s
            });
            return;
         }
         var _loc2_:Boolean = CheckShildChar.hasShildChar(this.resultText.text);
         if(_loc2_)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("PackPassWordLock.14"),
               "textFormat":TextFormatLib.format_0xFF0000_12px_s
            });
            return;
         }
         PackPassWordLockDataManager.getProxy().initPassword(this.inputText.text,this.againInputText.text,this.comboBox.selectedIndex,this.resultText.text);
      }
      
      public function returnInitPassword(param1:SocketDataEvent) : void
      {
         var _loc2_:PackPassWordLockB = null;
         if(param1.data.ret == "ok")
         {
            MainData.getInstance().packPassWordLockData.questionIndex = param1.callbackParames[0];
            MainData.getInstance().packPassWordLockData.state = 2;
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Gl.87"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            if(!PopUpCenter.containsWin(PackPassWordLockB.NAME))
            {
               _loc2_ = new PackPassWordLockB();
               PopUpCenter.addPopUp(PackPassWordLockB.NAME,_loc2_,true,true);
            }
            this.close();
         }
      }
      
      private function onNoClick(param1:MouseEvent) : void
      {
         this.close();
      }
      
      private function init(param1:Event) : void
      {
         stage.focus = this.inputText;
      }
      
      override public function close() : void
      {
         AppFacade.instance.removeMediator(PackPassWordLockCMediator.NAME);
         super.close();
      }
   }
}

