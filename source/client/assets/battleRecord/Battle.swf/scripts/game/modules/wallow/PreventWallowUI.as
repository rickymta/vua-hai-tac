package game.modules.wallow
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.MouseEvent;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.net.URLRequestMethod;
   import flash.net.URLVariables;
   import game.Environment;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.Config;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.input.TextInput;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class PreventWallowUI extends PopUpWindow
   {
      
      public static const WALLOW_NOTICE:String = "WallowNotice";
      
      public static const WALLOW_NAME:String = "PreventWallow";
      
      public static const WALLOW_REGISTER_SUCCESS:String = "WallowRegisterSuccess";
      
      private var _uiContainer:Sprite;
      
      private var _bg:UISkin;
      
      private var _descLabel1:Label;
      
      private var _descLabel2:Label;
      
      private var _splitLine:UISkin;
      
      private var _descLabel3:Label;
      
      private var _inputContainer:Sprite;
      
      private var _nameLabel:Label;
      
      private var _nameInput:TextInput;
      
      private var _cardLabel:Label;
      
      private var _cardInput:TextInput;
      
      private var _confirmBtn:Button;
      
      private var _cancelBtn:Button;
      
      private var _closeType:int = 0;
      
      public function PreventWallowUI()
      {
         super(354,254);
         this.title = Globalization.getString("preventWallow.1");
         this.isLive = false;
         this.initUI();
      }
      
      public function initUI() : void
      {
         this._uiContainer = new Sprite();
         this._uiContainer.x = 8;
         pane.addChild(this._uiContainer);
         this._bg = UIManager.getUISkin("pane_bg_light");
         this._bg.width = 332;
         this._bg.height = 178;
         this._uiContainer.addChild(this._bg);
         this._descLabel1 = new Label(Globalization.getString("preventWallow.2"),TextFormatLib.format_verdana_0xffed89_12px,null,true);
         this._descLabel1.width = 332;
         this._descLabel1.autoSize = "center";
         this._descLabel1.y = 12;
         this._uiContainer.addChild(this._descLabel1);
         this._descLabel2 = new Label(Globalization.getString("preventWallow.3"),TextFormatLib.format_verdana_0xffed89_12px,null,true);
         this._descLabel2.width = 332;
         this._descLabel2.autoSize = "center";
         this._descLabel2.y = 35;
         this._uiContainer.addChild(this._descLabel2);
         this._splitLine = UIManager.getUISkin("line2");
         this._splitLine.width = 330;
         this._splitLine.x = 2;
         this._splitLine.y = 60;
         this._uiContainer.addChild(this._splitLine);
         this._descLabel3 = new Label(Globalization.getString("preventWallow.4"),TextFormatLib.format_0xb9975b_12,null,true);
         this._descLabel3.width = 332;
         this._descLabel3.autoSize = "center";
         this._descLabel3.y = 70;
         this._uiContainer.addChild(this._descLabel3);
         this._inputContainer = new Sprite();
         this._inputContainer.x = 64;
         this._inputContainer.y = 100;
         this._uiContainer.addChild(this._inputContainer);
         this._nameLabel = new Label(Globalization.getString("preventWallow.5"),TextFormatLib.format_Verdana_0xFFFFFF_12px);
         this._nameLabel.y = 1;
         this._inputContainer.addChild(this._nameLabel);
         this._nameInput = new TextInput("",170);
         this._nameInput.x = 43;
         this._inputContainer.addChild(this._nameInput);
         this._nameInput.restrict = "一-龥";
         this._nameInput.maxChars = 6;
         this._cardLabel = new Label(Globalization.getString("preventWallow.6"),TextFormatLib.format_Verdana_0xFFFFFF_12px);
         this._cardLabel.y = 31;
         this._inputContainer.addChild(this._cardLabel);
         this._cardInput = new TextInput("",170);
         this._cardInput.x = 43;
         this._cardInput.y = 30;
         this._inputContainer.addChild(this._cardInput);
         this._cardInput.restrict = "0-9A-Z";
         this._cardInput.maxChars = 20;
         this._confirmBtn = new Button(Globalization.getString("preventWallow.7"),null,72);
         this._confirmBtn.x = 72;
         this._confirmBtn.y = 178;
         this._uiContainer.addChild(this._confirmBtn);
         this._confirmBtn.addEventListener(MouseEvent.CLICK,this.onClickBtn);
         this._cancelBtn = new Button(Globalization.getString("preventWallow.8"),null,72);
         this._cancelBtn.x = 182;
         this._cancelBtn.y = 178;
         this._uiContainer.addChild(this._cancelBtn);
         this._cancelBtn.addEventListener(MouseEvent.CLICK,this.onClickBtn);
      }
      
      private function onClickBtn(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         switch(param1.target)
         {
            case this._confirmBtn:
               _loc2_ = this.execInput();
               if(!_loc2_)
               {
                  return;
               }
               this.doAction();
               break;
            case this._cancelBtn:
               this._closeType = 0;
               this.close();
         }
      }
      
      private function execInput() : Boolean
      {
         if(this._nameInput.text == "" || this._cardInput.text == "")
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("preventWallow.9"),
               "textFormat":TextFormatLib.format_verdana_0xff0000_12px
            });
            return false;
         }
         if(this._nameInput.text.length < 2 || this._cardInput.text.length < 15)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("preventWallow.10"),
               "textFormat":TextFormatLib.format_verdana_0xff0000_12px
            });
            return false;
         }
         return true;
      }
      
      private function doAction() : void
      {
         var _loc3_:String = null;
         var _loc1_:URLLoader = new URLLoader();
         _loc1_ = new URLLoader();
         _loc1_.addEventListener(Event.COMPLETE,this.completeHandler);
         _loc1_.addEventListener(Event.CLOSE,this.closeHandler);
         _loc1_.addEventListener(IOErrorEvent.IO_ERROR,this.ioerrorHandler);
         var _loc2_:String = Environment.loadingParams.checkCardUrl;
         if(_loc2_ != null && _loc2_ != "")
         {
            _loc3_ = _loc2_;
         }
         else
         {
            _loc3_ = "http://www.zuiyouxi.com/idcard/do";
         }
         var _loc4_:URLRequest = new URLRequest(_loc3_);
         var _loc5_:URLVariables = new URLVariables();
         _loc5_["action"] = "check";
         _loc5_["name"] = this._nameInput.text;
         _loc5_["cardId"] = this._cardInput.text;
         _loc5_["serverID"] = Config.serverID;
         _loc5_["uid"] = MainData.getInstance().userData.uid;
         _loc5_["uname"] = MainData.getInstance().userData.uname;
         _loc4_.method = URLRequestMethod.POST;
         _loc4_.data = _loc5_;
         _loc1_.load(_loc4_);
      }
      
      private function completeHandler(param1:Event) : void
      {
      }
      
      private function ioerrorHandler(param1:IOErrorEvent) : void
      {
      }
      
      private function closeHandler(param1:Event) : void
      {
      }
      
      override public function close() : void
      {
         if(this._closeType == 0)
         {
            AppFacade.instance.sendNotification(PreventWallowUI.WALLOW_NOTICE);
         }
         else if(this._closeType == 1)
         {
            AppFacade.instance.sendNotification(PreventWallowUI.WALLOW_REGISTER_SUCCESS);
         }
         super.close();
      }
   }
}

