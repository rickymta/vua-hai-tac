package game.modules.PackPassWordLock.view
{
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFieldType;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.modules.PackPassWordLock.mediator.PackPassWordLockHMediator;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class PackPassWordLockH extends PopUpWindow
   {
      
      public static const NAME:String = "PackPassWordLockHWindow";
      
      private var newInputText:TextField;
      
      private var againNewInputText:TextField;
      
      public function PackPassWordLockH(param1:int = 340, param2:int = 170, param3:UISkin = null, param4:Boolean = true)
      {
         super(param1,param2,param3,param4);
         var _loc5_:Label = new Label(Globalization.getString("union.145"));
         _loc5_.x = 5;
         _loc5_.y = 35;
         this.addChild(_loc5_);
         this.newInputText = new TextField();
         this.newInputText.type = TextFieldType.INPUT;
         this.newInputText.restrict = "0-9";
         this.newInputText.maxChars = 6;
         this.newInputText.x = _loc5_.x + _loc5_.width;
         this.newInputText.y = _loc5_.y;
         this.newInputText.width = 150;
         this.newInputText.height = 20;
         this.newInputText.displayAsPassword = true;
         this.newInputText.textColor = 16777215;
         var _loc6_:UISkin = UIManager.getUISkin("pane_normal");
         _loc6_.setSize(this.newInputText.width + 1,this.newInputText.height + 1);
         _loc6_.x = this.newInputText.x;
         _loc6_.y = this.newInputText.y;
         this.addChild(_loc6_);
         this.addChild(this.newInputText);
         _loc5_ = new Label(Globalization.getString("PackPassWordLock.22"));
         _loc5_.x = 5;
         _loc5_.y = 70;
         this.addChild(_loc5_);
         this.againNewInputText = new TextField();
         this.againNewInputText.type = TextFieldType.INPUT;
         this.againNewInputText.restrict = "0-9";
         this.againNewInputText.maxChars = 6;
         this.againNewInputText.x = _loc5_.x + _loc5_.width;
         this.againNewInputText.y = _loc5_.y;
         this.againNewInputText.width = 150;
         this.againNewInputText.height = 20;
         this.againNewInputText.displayAsPassword = true;
         this.againNewInputText.textColor = 16777215;
         _loc6_ = UIManager.getUISkin("pane_normal");
         _loc6_.setSize(this.againNewInputText.width + 1,this.againNewInputText.height + 1);
         _loc6_.x = this.againNewInputText.x;
         _loc6_.y = this.againNewInputText.y;
         this.addChild(_loc6_);
         this.addChild(this.againNewInputText);
         var _loc7_:Button = new Button(Globalization.getString("Globalization.37"),null,80,UIManager.getMultiUISkin("button_big"));
         _loc7_.x = 95;
         _loc7_.y = 105;
         _loc7_.addEventListener(MouseEvent.CLICK,this.onOkClick);
         this.addChild(_loc7_);
         var _loc8_:Button = new Button(Globalization.getString("Globalization.38"),null,80,UIManager.getMultiUISkin("button_big"));
         _loc8_.x = _loc7_.x + _loc7_.width + 30;
         _loc8_.y = _loc7_.y;
         _loc8_.addEventListener(MouseEvent.CLICK,this.onNoClick);
         this.addChild(_loc8_);
         AppFacade.instance.registerMediator(new PackPassWordLockHMediator(this));
      }
      
      private function onOkClick(param1:MouseEvent) : void
      {
         if(this.newInputText.text.length < 6 || this.againNewInputText.text.length < 6)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("PackPassWordLock.24"),
               "textFormat":TextFormatLib.format_verdana_0xff0000_12px
            });
            return;
         }
         if(this.newInputText.text != this.againNewInputText.text)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("PackPassWordLock.13"),
               "textFormat":TextFormatLib.format_verdana_0xff0000_12px
            });
            return;
         }
         PackPassWordLockDataManager.getProxy().passWordReset(MainData.getInstance().packPassWordLockData.questionIndex,MainData.getInstance().packPassWordLockData.encryptedAnswers,this.newInputText.text,this.againNewInputText.text);
      }
      
      public function returnPassWordReset(param1:SocketDataEvent) : void
      {
         if(param1.data.ret == "ok")
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("PackPassWordLock.28"),
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
            PackPassWordLockDataManager.getInstance().popUpLockWindow();
            MainData.getInstance().packPassWordLockData.state = 2;
            this.close();
         }
      }
      
      private function onNoClick(param1:MouseEvent) : void
      {
         PackPassWordLockDataManager.getInstance().popUpLockWindow();
         this.close();
      }
      
      override public function close() : void
      {
         AppFacade.instance.removeMediator(PackPassWordLockHMediator.NAME);
         super.close();
      }
   }
}

