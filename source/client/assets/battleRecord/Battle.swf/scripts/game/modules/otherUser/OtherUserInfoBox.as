package game.modules.otherUser
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import game.data.MainData;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.data.user.RolesManager;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.modules.user.UserBaseInfoGroup;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModulePart;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   
   public class OtherUserInfoBox extends UISprite implements IModulePart
   {
      
      public var name_txt:Label;
      
      private var lv_mc:UISprite;
      
      private var lv_txt:Label;
      
      private var label_seeObjectInfo:Button;
      
      private var label_addFriend:Button;
      
      private var label_addShield:Button;
      
      private var label_chat:Button;
      
      private var uid:int;
      
      private var headerImg:Icon;
      
      private var i:uint = 0;
      
      public function OtherUserInfoBox()
      {
         super();
         isLive = false;
         var _loc1_:UISkin = UIManager.getUISkin("otherUserBox_bg");
         _loc1_.x = 17;
         _loc1_.y = 21;
         addChild(_loc1_);
         this.headerImg = new Icon();
         addChild(this.headerImg);
         this.name_txt = new Label("",TextFormatLib.format_0xFFF293_14px,[FilterLib.glow_0x000000]);
         this.name_txt.autoSize = TextFieldAutoSize.CENTER;
         this.name_txt.x = 159;
         this.name_txt.y = 34;
         this.name_txt.width = 85;
         this.name_txt.height = 22.45;
         this.name_txt.selectable = false;
         addChild(this.name_txt);
         this.lv_mc = new UISprite();
         this.lv_mc.x = 107;
         this.lv_mc.y = 34;
         addChild(this.lv_mc);
         this.lv_txt = new Label("",TextFormatLib.format_0xFFF293_14px,[FilterLib.glow_0x000000]);
         this.lv_txt.autoSize = TextFieldAutoSize.CENTER;
         this.lv_txt.x = 0;
         this.lv_txt.y = 0;
         this.lv_txt.width = 31;
         this.lv_txt.height = 20;
         this.lv_mc.addChild(this.lv_txt);
         var _loc2_:TextFormat = TextFormatLib.format_0xFFB932_12px;
         _loc2_.underline = true;
         this.label_seeObjectInfo = new Button("",_loc2_,20,UIManager.getMultiUISkin("btn_seeObj"));
         this.label_seeObjectInfo.x = 114;
         this.label_seeObjectInfo.y = 56;
         addChild(this.label_seeObjectInfo);
         this.label_chat = new Button("",_loc2_,75,UIManager.getMultiUISkin("btn_sendChat"));
         this.label_chat.x = 192;
         this.label_chat.y = 56;
         addChild(this.label_chat);
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step8))
         {
            this.label_addFriend = new Button("",_loc2_,75,UIManager.getMultiUISkin("btn_addFriend"));
            this.label_addFriend.x = 114;
            this.label_addFriend.y = 76;
            addChild(this.label_addFriend);
            this.label_addShield = new Button("",_loc2_,75,UIManager.getMultiUISkin("btn_addBlack"));
            this.label_addShield.x = 192;
            this.label_addShield.y = 76;
            addChild(this.label_addShield);
            this.label_addFriend.addEventListener(MouseEvent.CLICK,this.addFriendHandler);
            this.label_addShield.addEventListener(MouseEvent.CLICK,this.addShieldHandler);
         }
         _loc2_.underline = false;
         this.label_seeObjectInfo.addEventListener(MouseEvent.CLICK,this.seeObjectInfoHandler);
         this.label_chat.addEventListener(MouseEvent.CLICK,this.chatHandler);
      }
      
      private function clickOutHandler(param1:Event) : void
      {
         stage && stage.removeEventListener(MouseEvent.MOUSE_DOWN,this.clickOutHandler);
         parent && parent.removeChild(this);
      }
      
      private function clickSelfHandler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
      }
      
      public function show(param1:Object) : void
      {
         this.i = 0;
         stage && stage.removeEventListener(MouseEvent.MOUSE_DOWN,this.clickOutHandler);
         removeEventListener(Event.ENTER_FRAME,this.enterFrameHandler);
         UserBaseInfoGroup.instance.addUserBaseInfo(this.uid,this.name_txt.text);
         this.x = 310;
         this.y = -8;
         this.uid = param1.uid;
         this.lv_txt.text = param1.level;
         this.name_txt.text = param1.uname;
         switch(param1.utid)
         {
            case 1:
               this.headerImg.x = 43;
               this.headerImg.y = 21;
               break;
            case 2:
               this.headerImg.x = 25;
               this.headerImg.y = 29;
               break;
            case 3:
               this.headerImg.x = 41;
               this.headerImg.y = 24;
               break;
            case 4:
               this.headerImg.x = 34;
               this.headerImg.y = 26;
               break;
            case 5:
               this.headerImg.x = 41;
               this.headerImg.y = 24;
               break;
            case 6:
               this.headerImg.x = 41;
               this.headerImg.y = 26;
         }
         var _loc2_:String = RolesManager.instance.getIconByID(param1.utid);
         this.headerImg.setData(UrlManager.getUserHeadUrl(_loc2_));
         addEventListener(Event.ENTER_FRAME,this.enterFrameHandler);
      }
      
      private function enterFrameHandler(param1:Event) : void
      {
         ++this.i;
         if(this.i > 2)
         {
            removeEventListener(Event.ENTER_FRAME,this.enterFrameHandler);
            addEventListener(MouseEvent.MOUSE_DOWN,this.clickSelfHandler);
            stage && stage.addEventListener(MouseEvent.MOUSE_DOWN,this.clickOutHandler);
         }
      }
      
      public function close() : void
      {
         stage && stage.removeEventListener(MouseEvent.MOUSE_DOWN,this.clickOutHandler);
      }
      
      private function addShieldHandler(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.ADD_BLACK,this.uid);
      }
      
      private function chatHandler(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CHAT_PRIVATECHAT,[this.uid,this.name_txt.text]);
      }
      
      private function addFriendHandler(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.ADD_FRIEND_BYID,this.uid);
      }
      
      private function seeObjectInfoHandler(param1:MouseEvent) : void
      {
         UserBaseInfoGroup.instance.addUserBaseInfo(this.uid,this.name_txt.text);
         AppFacade.instance.sendNotification(NoticeConst.CS_USER_GETUSER_DETAILINFOBYYID,[this.uid,this.name_txt.text]);
      }
   }
}

