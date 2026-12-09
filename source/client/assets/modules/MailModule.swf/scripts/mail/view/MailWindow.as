package mail.view
{
   import flash.display.*;
   import flash.events.*;
   import flash.geom.*;
   import flash.text.TextFieldType;
   import flash.text.TextFormat;
   import flash.utils.Dictionary;
   import game.data.*;
   import game.data.bag.*;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.events.*;
   import game.items.framework.items.*;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.MenuInfo;
   import game.modules.mail.mediator.SendMailMediator;
   import game.mvc.*;
   import mail.events.*;
   import mail.mediators.*;
   import mail.utils.GetMailDetail;
   import mail.view.component.*;
   import mmo.*;
   import mmo.ext.color.*;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.*;
   import mmo.ui.control.button.*;
   import mmo.ui.control.input.*;
   import mmo.ui.control.label.*;
   import mmo.ui.control.menu.*;
   import mmo.ui.control.page.*;
   import mmo.ui.control.slot.*;
   import mmo.ui.control.tab.*;
   import mmo.ui.control.window.*;
   import mmo.ui.event.*;
   import mx.utils.StringUtil;
   import util.*;
   
   public class MailWindow extends PopUpWindow
   {
      
      public static const NAME:String = "MailWindow";
      
      private var tabPan:TabPane;
      
      private var deleteAllBtn:Button;
      
      private var writeMailBtn:Button;
      
      private var sendMailBtn:Button;
      
      private var cancelBtn:Button;
      
      private var replyBtn:Button;
      
      private var receiveBtn:Button;
      
      private var receiveAllBtn:Button;
      
      private var friendBtn:Button;
      
      private var addresseeNameTF:TextInput;
      
      private var addsubjectNameTF:TextInput;
      
      private var addcontextTF:Label;
      
      private var receivePanel:Sprite;
      
      private var writePanel:Sprite;
      
      public var pageNavigator:PageNavigatorEnhance;
      
      private var friendPanel:FriendPanel;
      
      private var rows:int = 5;
      
      private var addNameTF:Label;
      
      private var subjectNameTF:Label;
      
      private var timeNameTF:Label;
      
      private var contextTF:Label;
      
      private var mailItemList:Array;
      
      private var mailID:int;
      
      private var selectIndex:int = 0;
      
      private var getGoodsFlag:Boolean = false;
      
      private var selectItem:int;
      
      private var slotArr:Array;
      
      private var isSelect:Boolean = true;
      
      private var selectUID:int;
      
      private var textEvent:TextEvent;
      
      private var selectMail:MailItem;
      
      private var selectSlot:Slot;
      
      private var noMailTF:Label;
      
      private var fujian:Label;
      
      private var mailList:Dictionary;
      
      public var NAME:String = "MailModule";
      
      private var _curTabMainCount:int;
      
      private var isCanSelect:Boolean = true;
      
      public function MailWindow()
      {
         var mailskin:UISkin;
         var bgskin:UISkin;
         var tabBGSkin:UISkin;
         var addTF:Label;
         var line1:UISkin;
         var subjectTF:Label;
         var line2:UISkin;
         var timeTF:Label;
         var line3:UISkin;
         var textF:TextFormat;
         var theY:int;
         var addresseeTF:Label;
         var line4:UISkin;
         var addsubjectTF:Label;
         var line5:UISkin;
         var maxTF:Label;
         var item:MailItem = null;
         var i:int = 0;
         var onChange:Function = null;
         var onkeypress:Function = null;
         onChange = function(param1:Event):void
         {
            addcontextTF.text = addcontextTF.text.replace("\n","").replace("\r","");
         };
         onkeypress = function(param1:KeyboardEvent):void
         {
            param1.stopPropagation();
         };
         super(600,410);
         this.mailList = new Dictionary();
         this.slotArr = [];
         this.isLive = false;
         this.allowDrag = true;
         this.setTitleImageData(UIManager.getUISkin("title_mail").bitmapData);
         mailskin = UIManager.getUISkin("group_bg");
         mailskin.x = 3;
         mailskin.y = 25;
         mailskin.width = 280;
         mailskin.height = 311;
         pane.addChild(mailskin);
         bgskin = UIManager.getUISkin("group_bg");
         bgskin.x = 285;
         bgskin.y = 25;
         bgskin.width = 300;
         bgskin.height = 311;
         pane.addChild(bgskin);
         tabBGSkin = UIManager.getUISkin("tab_bg");
         tabBGSkin.y = 3;
         tabBGSkin.x = -2;
         tabBGSkin.width = 380;
         pane.addChild(tabBGSkin);
         this.tabPan = new TabPane([Globalization.shoujianxiang,Globalization.wanjia,Globalization.zhanbao,Globalization.xitong,Globalization.xitongwupin],0,75);
         this.tabPan.y = 20;
         this.tabPan.x = 5;
         pane.addChild(this.tabPan);
         this.tabPan.selectedIndex = 0;
         this.deleteAllBtn = new Button(Globalization.quanbushanchu,null,70,UIManager.getMultiUISkin("btn_topMenu"));
         this.deleteAllBtn.x = 22;
         this.deleteAllBtn.y = 343;
         this.deleteAllBtn.setTextOffset(0,-2);
         pane.addChild(this.deleteAllBtn);
         this.writeMailBtn = new Button(Globalization.xieyoujian,null,70,UIManager.getMultiUISkin("btn_topMenu"));
         this.writeMailBtn.x = 405;
         this.writeMailBtn.y = 343;
         pane.addChild(this.writeMailBtn);
         this.writeMailBtn.setTextOffset(0,-2);
         this.writeMailBtn.visible = false;
         this.sendMailBtn = new Button(Globalization.fasong,null,70,UIManager.getMultiUISkin("btn_topMenu"));
         this.sendMailBtn.x = 375;
         this.sendMailBtn.y = 343;
         pane.addChild(this.sendMailBtn);
         this.sendMailBtn.setTextOffset(0,-2);
         this.sendMailBtn.visible = false;
         this.cancelBtn = new Button(Globalization.quxiao,null,70,UIManager.getMultiUISkin("btn_topMenu"));
         this.cancelBtn.x = 450;
         this.cancelBtn.y = 343;
         pane.addChild(this.cancelBtn);
         this.cancelBtn.setTextOffset(0,-2);
         this.cancelBtn.visible = false;
         this.replyBtn = new Button(Globalization.huifuyoujian,null,70,UIManager.getMultiUISkin("btn_topMenu"));
         this.replyBtn.x = 455;
         this.replyBtn.y = 343;
         pane.addChild(this.replyBtn);
         this.replyBtn.setTextOffset(0,-2);
         this.replyBtn.visible = false;
         this.receiveBtn = new Button(Globalization.lingqu,null,70,UIManager.getMultiUISkin("btn_topMenu"));
         this.receiveBtn.x = 405;
         this.receiveBtn.y = 343;
         this.receiveBtn.width = 70;
         this.receiveBtn.visible = false;
         this.receiveBtn.setTextOffset(0,-2);
         pane.addChild(this.receiveBtn);
         this.receiveAllBtn = new Button(Globalization.quanbulingqu,null,70,UIManager.getMultiUISkin("btn_topMenu"));
         this.receiveAllBtn.x = 495;
         this.receiveAllBtn.y = 343;
         this.receiveAllBtn.setTextOffset(0,-2);
         pane.addChild(this.receiveAllBtn);
         this.receiveAllBtn.visible = false;
         this.receivePanel = new Sprite();
         this.receivePanel.x = 300;
         this.receivePanel.y = 30;
         pane.addChild(this.receivePanel);
         this.writePanel = new Sprite();
         this.writePanel.x = 300;
         this.writePanel.y = 30;
         pane.addChild(this.writePanel);
         this.writePanel.visible = false;
         addTF = new Label(Globalization.fajianren,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         addTF.x = 8;
         addTF.y = 0;
         this.receivePanel.addChild(addTF);
         this.addNameTF = new Label("",TextFormatLib.white_12px);
         this.addNameTF.x = 60;
         this.addNameTF.y = 0;
         this.receivePanel.addChild(this.addNameTF);
         line1 = UIManager.getUISkin("split_line");
         line1.x = -10;
         line1.y = 22;
         line1.width = 290;
         this.receivePanel.addChild(line1);
         subjectTF = new Label(Globalization.zhuti,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         subjectTF.x = 8;
         subjectTF.y = 25;
         this.receivePanel.addChild(subjectTF);
         this.subjectNameTF = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.subjectNameTF.x = 60;
         this.subjectNameTF.y = 25;
         this.receivePanel.addChild(this.subjectNameTF);
         line2 = UIManager.getUISkin("split_line");
         line2.x = -10;
         line2.y = 45;
         line2.width = 290;
         this.receivePanel.addChild(line2);
         timeTF = new Label(Globalization.shijian,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         timeTF.x = 8;
         timeTF.y = 50;
         this.receivePanel.addChild(timeTF);
         this.timeNameTF = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.timeNameTF.x = 60;
         this.timeNameTF.y = 50;
         this.receivePanel.addChild(this.timeNameTF);
         line3 = UIManager.getUISkin("split_line");
         line3.x = -10;
         line3.y = 70;
         line3.width = 290;
         this.receivePanel.addChild(line3);
         textF = TextFormatLib.white_12px;
         textF.align = "left";
         this.contextTF = new Label("",TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727],true);
         this.contextTF.x = -5;
         this.contextTF.y = 78;
         this.contextTF.wordWrap = true;
         this.contextTF.width = 280;
         this.contextTF.height = 220;
         this.contextTF.mouseEnabled = true;
         this.contextTF.selectable = true;
         this.receivePanel.addChild(this.contextTF);
         this.mailItemList = [];
         theY = 32;
         while(i < this.rows)
         {
            item = new MailItem();
            item.x = 11;
            item.y = theY + i * 60;
            pane.addChild(item);
            item.visible = false;
            this.mailItemList.push(item);
            item.addEventListener(CustomEvent.SELECTED,this.onSelectedHandler);
            i += 1;
         }
         addresseeTF = new Label(Globalization.shoujianren,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         addresseeTF.x = 10;
         addresseeTF.y = 10;
         this.writePanel.addChild(addresseeTF);
         this.addresseeNameTF = new TextInput("",110,TextFormatLib.format_0x00FF00_12px);
         this.addresseeNameTF.x = 60;
         this.addresseeNameTF.y = 10;
         this.addresseeNameTF.maxChars = 8;
         this.writePanel.addChild(this.addresseeNameTF);
         line4 = UIManager.getUISkin("split_line");
         line4.x = -10;
         line4.y = 32;
         line4.width = 290;
         this.writePanel.addChild(line4);
         addsubjectTF = new Label(Globalization.zhuti,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         addsubjectTF.x = 10;
         addsubjectTF.y = 40;
         this.writePanel.addChild(addsubjectTF);
         this.addsubjectNameTF = new TextInput("",200,TextFormatLib.format_0xFFED89_12px);
         this.addsubjectNameTF.x = 60;
         this.addsubjectNameTF.y = 40;
         this.addsubjectNameTF.maxChars = 12;
         this.writePanel.addChild(this.addsubjectNameTF);
         line5 = UIManager.getUISkin("split_line");
         line5.x = -10;
         line5.y = 62;
         line5.width = 290;
         this.writePanel.addChild(line5);
         this.addcontextTF = new Label("",textF,[FilterLib.glow_0x272727],false);
         this.addcontextTF.width = 280;
         this.addcontextTF.height = 200;
         this.addcontextTF.x = -5;
         this.addcontextTF.y = 78;
         this.addcontextTF.backgroundColor = 0;
         this.addcontextTF.background = true;
         this.addcontextTF.type = TextFieldType.INPUT;
         this.addcontextTF.multiline = true;
         this.addcontextTF.mouseEnabled = true;
         this.addcontextTF.selectable = true;
         this.addcontextTF.wordWrap = true;
         this.addcontextTF.maxChars = 160;
         this.addcontextTF.addEventListener(Event.CHANGE,onChange);
         this.addcontextTF.addEventListener(KeyboardEvent.KEY_DOWN,onkeypress);
         this.addcontextTF.addEventListener(KeyboardEvent.KEY_UP,onkeypress);
         this.writePanel.addChild(this.addcontextTF);
         maxTF = new Label(Globalization.maxInput,TextFormatLib.format_0xff0000_12px,[FilterLib.glow_0x272727]);
         maxTF.x = 94;
         maxTF.y = 280;
         this.writePanel.addChild(maxTF);
         this.friendBtn = new Button(Globalization.haoyouliebiao,null,70,UIManager.getMultiUISkin("btn_topMenu"));
         this.friendBtn.x = 185;
         this.friendBtn.y = 10;
         this.friendBtn.setTextOffset(0,-2);
         this.writePanel.addChild(this.friendBtn);
         this.pageNavigator = new PageNavigatorEnhance();
         pane.addChild(this.pageNavigator);
         this.pageNavigator.x = 130;
         this.pageNavigator.y = 343;
         this.pageNavigator.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePage_Handler);
         this.friendPanel = new FriendPanel();
         pane.addChild(this.friendPanel);
         this.friendPanel.x = 450;
         this.friendPanel.y = 60;
         this.friendPanel.visible = false;
         this.fujian = new Label(Globalization.fujian,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.fujian.x = 5;
         this.fujian.y = 220;
         this.receivePanel.addChild(this.fujian);
         this.writeMail();
         this.noMailTF = new Label(Globalization.noMail);
         this.noMailTF.x = 100;
         this.noMailTF.y = 220;
         this.noMailTF.visible = false;
         this.addChild(this.noMailTF);
         this.addEventListener(MouseEvent.CLICK,this.onMouseClick);
         this.addEventListener(TextEvent.LINK,this.onLinkHandler);
         this.friendPanel.addEventListener(Event.CHANGE,this.onChangeHandler);
         AppFacade.instance.registerMediator(new MailMediator(this));
         this.closeHander = this.closeHandler;
         this.showHander = this.showHandler;
      }
      
      private function showHandler(param1:Object = null) : void
      {
         if(Boolean(param1) && Boolean(param1.noRead))
         {
            this.tabPan.selectedIndex = 1;
         }
         AppFacade.instance.sendNotification(NoticeConst.GET_MAILBOXLIST,[this.tabPan.selectedIndex,(this.pageNavigator.currentPage - 1) * this.rows,this.rows]);
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step8))
         {
            this.friendBtn.visible = true;
         }
         else
         {
            this.friendBtn.visible = false;
         }
      }
      
      private function closeHandler() : void
      {
         this.isSelect = true;
         this.friendPanel.visible = false;
      }
      
      private function onSelectedHandler(param1:CustomEvent) : void
      {
         if(!this.isCanSelect)
         {
            return;
         }
         this.isCanSelect = false;
         AppFacade.instance.sendNotification(NoticeConst.READ_MAIL,int(param1.info));
         this.receivePanel.visible = true;
         this.writePanel.visible = false;
         var _loc2_:int = int(param1.info);
         var _loc3_:MailItem = param1.target as MailItem;
         this.mailID = _loc3_.mailID;
         if(this.selectMail != null)
         {
            this.selectMail.select = false;
         }
         this.selectMail = _loc3_;
         this.selectMail.select = true;
         if(this.selectMail.mailType == 1)
         {
            this.replyMaill();
         }
         else if(this.selectMail.mailType == 6)
         {
            this.receiveMaill();
         }
         else
         {
            this.writeMail();
         }
         this.setInbox(_loc3_.addresser,_loc3_.subject,_loc3_.recv_time);
         this.himsendMail();
      }
      
      private function changePage_Handler(param1:PageNavigatorEvent) : void
      {
         this.isSelect = true;
         AppFacade.instance.sendNotification(NoticeConst.GET_MAILBOXLIST,[this.tabPan.selectedIndex,(this.pageNavigator.currentPage - 1) * this.rows,this.rows]);
      }
      
      private function onLinkHandler(param1:TextEvent) : void
      {
         this.textEvent = param1;
         param1.stopPropagation();
      }
      
      private function selectChange_Handler(param1:ListEvent) : void
      {
         Menu.hide();
         var _loc2_:Object = param1.data;
         switch(_loc2_.type)
         {
            case MailMenuType.USERINFO:
               AppFacade.instance.sendNotification(NoticeConst.CS_USER_GETUSER_DETAILINFOBYYID,[_loc2_.uid,_loc2_.uname]);
               break;
            case MailMenuType.PRIVATE:
               AppFacade.instance.sendNotification(NoticeConst.CHAT_PRIVATECHAT,[_loc2_.uid,_loc2_.uname]);
               break;
            case MailMenuType.ADDFRIEND:
               AppFacade.instance.sendNotification(NoticeConst.ADD_FRIEND_BYID,_loc2_.uid);
               break;
            case MailMenuType.BLACK:
               this.selectUID = _loc2_.uid;
               AppFacade.instance.sendNotification(NoticeConst.ADD_BLACK,this.selectUID);
               break;
            default:
               throw new Error("don\'t found this option !");
         }
      }
      
      private function getMenuData(param1:String, param2:String) : Array
      {
         var _loc3_:Array = [];
         _loc3_.push({
            "label":Globalization.chakan,
            "uid":param1,
            "uname":param2,
            "type":MailMenuType.USERINFO
         });
         _loc3_.push({
            "label":Globalization.siliao,
            "uid":param1,
            "uname":param2,
            "type":MailMenuType.PRIVATE
         });
         _loc3_.push({
            "label":Globalization.jiaweihaoyou,
            "uid":param1,
            "uname":param2,
            "type":MailMenuType.ADDFRIEND
         });
         _loc3_.push({
            "label":Globalization.jiaruheimingdan,
            "uid":param1,
            "uname":param2,
            "type":MailMenuType.BLACK
         });
         return _loc3_;
      }
      
      private function visibleBtn() : void
      {
         this.writeMailBtn.visible = false;
         this.sendMailBtn.visible = false;
         this.cancelBtn.visible = false;
         this.replyBtn.visible = false;
         this.receiveBtn.visible = false;
         this.receiveAllBtn.visible = false;
         this.fujian.visible = false;
      }
      
      private function setInbox(param1:String = "", param2:String = "", param3:String = "") : void
      {
         this.addNameTF.htmlText = param1;
         this.subjectNameTF.text = param2;
         this.timeNameTF.text = param3;
      }
      
      private function writeMail() : void
      {
         this.visibleBtn();
         this.writeMailBtn.x = 405;
         this.writeMailBtn.visible = true;
      }
      
      private function sendMail() : void
      {
         this.visibleBtn();
         this.sendMailBtn.visible = true;
         this.cancelBtn.visible = true;
      }
      
      private function replyMaill() : void
      {
         this.visibleBtn();
         this.writeMailBtn.x = 350;
         this.replyBtn.x = 450;
         this.replyBtn.visible = true;
         this.writeMailBtn.visible = true;
      }
      
      private function receiveMaill() : void
      {
         this.visibleBtn();
         this.receiveBtn.visible = true;
         this.receiveAllBtn.visible = true;
         this.writeMailBtn.x = 310;
         this.writeMailBtn.visible = true;
         this.fujian.visible = true;
         this.showOrHideGoods(true);
      }
      
      private function showOrHideGoods(param1:Boolean) : void
      {
         var _loc2_:* = this.slotArr.length;
         var _loc3_:* = 0;
         while(_loc3_ < _loc2_)
         {
            this.slotArr[_loc3_].select = false;
            this.slotArr[_loc3_].visible = param1;
            _loc3_ += 1;
         }
         this.fujian.visible = param1;
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:String = null;
         var _loc5_:int = 0;
         var _loc6_:Array = null;
         var _loc7_:int = 0;
         this.friendPanel.visible = false;
         if((param1.target == this.contextTF || param1.target == this.addNameTF) && this.textEvent != null)
         {
            if(this.textEvent.text.indexOf("player") >= 0)
            {
               MenuInfo.show(stage.mouseX,stage.mouseY,int(this.textEvent.text.substring(7)),[MenuInfo.SHOWINFO,MenuInfo.CHAT_PRIVATE,MenuInfo.ADDFRIEND,MenuInfo.SHIELD]);
            }
            else if(this.textEvent.text.indexOf("report") >= 0)
            {
               this.close();
               AppFacade.instance.sendNotification(NoticeConst.CS_PLAY_BATTLE_RECORD,int(this.textEvent.text.substring(7)));
            }
            else if(this.textEvent.text.indexOf("team") >= 0)
            {
               this.close();
               AppFacade.instance.sendNotification(NoticeConst.CS_PLAY_TEAM_WAR_RECORD,int(this.textEvent.text.substring(5)));
            }
            this.textEvent = null;
         }
         if(param1.target == this.writeMailBtn)
         {
            this.writePanel.visible = true;
            this.receivePanel.visible = false;
            this.showOrHideGoods(false);
            this.sendMail();
         }
         else if(param1.target == this.sendMailBtn)
         {
            if(this.addresseeNameTF.text == "" || this.addsubjectNameTF.text == "" || this.addcontextTF.text == "")
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.fasongtishi});
               return;
            }
            if(this.addcontextTF.text.length > 160)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.maxInputContext});
               return;
            }
            AppFacade.instance.sendNotification(NoticeConst.MAIL_SEND_MAIL,[this.addresseeNameTF.text,this.addsubjectNameTF.text,this.addcontextTF.text]);
         }
         else if(param1.target == this.friendBtn)
         {
            this.friendPanel.visible = true;
            if(MainData.getInstance().userData.guild_id > 0 && this.friendPanel.unionList == null)
            {
               AppFacade.instance.sendNotification(NoticeConst.GET_UNION_MEMBERLIST,[0,10]);
            }
         }
         else if(param1.target == this.friendPanel.closebtn)
         {
            this.friendPanel.visible = false;
         }
         else if(param1.target.parent == this.friendPanel.pageNavigator)
         {
            this.friendPanel.visible = true;
         }
         else if(param1.target.parent == this.tabPan)
         {
            if(this.selectIndex == this.tabPan.selectedIndex)
            {
               return;
            }
            this.clearContext();
            this.clearWriteContext();
            this.selectIndex = this.tabPan.selectedIndex;
            this.showOrHideGoods(false);
            this.isSelect = true;
            this.pageNavigator.currentPage = 1;
            if(this.tabPan.selectedIndex == 4)
            {
               this.deleteAllBtn.enabled = false;
            }
            else
            {
               this.deleteAllBtn.enabled = true;
            }
            this.writePanel.visible = false;
            this.receivePanel.visible = true;
            this.writeMail();
            AppFacade.instance.sendNotification(NoticeConst.GET_MAILBOXLIST,[this.tabPan.selectedIndex,0,this.rows]);
         }
         else if(param1.target.parent == this.friendPanel.tabBar)
         {
            this.friendPanel.visible = true;
         }
         else if(param1.target is PageNavigator && this.friendPanel.contains(param1.target as PageNavigator))
         {
            this.friendPanel.visible = true;
         }
         else if(param1.target == this.friendPanel)
         {
            this.friendPanel.visible = true;
         }
         else if(param1.target == this.cancelBtn)
         {
            this.writePanel.visible = false;
            this.receivePanel.visible = true;
            this.clearWriteContext();
            if(this.selectMail != null && this.selectMail.mailType == 1)
            {
               this.replyMaill();
            }
            else if(this.selectMail != null && this.selectMail.mailType == 6)
            {
               this.receiveMaill();
            }
            else
            {
               this.writeMail();
            }
         }
         else if(param1.target == this.deleteAllBtn)
         {
            if(this._curTabMainCount > 0)
            {
               _loc4_ = Globalization.shanchuqueding;
               switch(this.tabPan.selectedIndex)
               {
                  case 1:
                     _loc4_ = Globalization.getString("mail.34");
                     break;
                  case 2:
                     _loc4_ = Globalization.getString("mail.35");
                     break;
                  case 3:
                     _loc4_ = Globalization.getString("mail.36");
               }
               PopUpCenter.confirmWin(_loc4_,this.deleteokfun,null,0,true);
            }
            else
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("mail.37")});
            }
         }
         else if(param1.target == this.receiveBtn)
         {
            if(this.selectItem != 0 && this.mailID != 0)
            {
               if(this.getGoodsFlag)
               {
                  return;
               }
               this.getGoodsFlag = true;
               AppFacade.instance.sendNotification(NoticeConst.GET_MAILGOODS,[this.mailID,this.selectItem]);
               this.selectItem = 0;
               this.selectSlot.select = false;
            }
            else
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.selectGoods});
            }
         }
         else if(param1.target == this.receiveAllBtn)
         {
            _loc5_ = int(this.slotArr.length);
            _loc6_ = [];
            _loc7_ = 0;
            while(_loc7_ < _loc5_)
            {
               _loc6_[_loc7_] = ((this.slotArr[_loc7_] as Slot).slotItem as SlotItem).item.item_id;
               _loc7_ += 1;
            }
            if(this.getGoodsFlag)
            {
               return;
            }
            this.getGoodsFlag = true;
            AppFacade.instance.sendNotification(NoticeConst.GET_ALL_MAILGOODS,[this.mailID,_loc6_]);
         }
         else if(param1.target == this.replyBtn)
         {
            this.addresseeNameTF.text = "" + this.addNameTF.text;
            this.writePanel.visible = true;
            this.receivePanel.visible = false;
            this.sendMail();
         }
      }
      
      private function deleteokfun() : void
      {
         this.clearContext();
         if(this.tabPan.selectedIndex == 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.DELETE_MAIL_BOX,1);
         }
         else if(this.tabPan.selectedIndex == 1)
         {
            AppFacade.instance.sendNotification(NoticeConst.DELETE_MAIL_BOX,2);
         }
         else if(this.tabPan.selectedIndex == 2)
         {
            AppFacade.instance.sendNotification(NoticeConst.DELETE_MAIL_BOX,3);
         }
         else if(this.tabPan.selectedIndex == 3)
         {
            AppFacade.instance.sendNotification(NoticeConst.DELETE_MAIL_BOX,4);
         }
      }
      
      private function onChangeHandler(param1:Event) : void
      {
         this.addresseeNameTF.text = this.friendPanel.selectText;
      }
      
      public function sendResult(param1:Boolean) : void
      {
         if(param1)
         {
            this.writeMail();
            this.writePanel.visible = false;
            this.receivePanel.visible = true;
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.fasongchenggong});
            this.addresseeNameTF.text = "";
            this.addsubjectNameTF.text = "";
            this.addcontextTF.text = "";
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.fasongshibai});
         }
      }
      
      public function setMailList(param1:Array, param2:int, param3:int) : void
      {
         var len:int;
         var totalPage:uint = 0;
         var item:MailItem = null;
         var title:String = null;
         var context:String = null;
         var i:int = 0;
         var mail_type:int = 0;
         var mList:Array = param1;
         var mailCount:int = param2;
         var livetime:int = param3;
         this._curTabMainCount = mailCount;
         if(mList.length == 0 && mailCount > 0)
         {
            --this.pageNavigator.currentPage;
            if(this.pageNavigator.currentPage < 1)
            {
               this.pageNavigator.currentPage = 1;
            }
            AppFacade.instance.sendNotification(NoticeConst.GET_MAILBOXLIST,[this.tabPan.selectedIndex,(this.pageNavigator.currentPage - 1) * this.rows,this.rows]);
         }
         if(mList.length == 0 && this.selectMail != null)
         {
            this.selectMail.select = false;
            this.selectMail = null;
         }
         if(mailCount == 0)
         {
            this.noMailTF.visible = true;
            this.himsendMail();
         }
         else
         {
            this.noMailTF.visible = false;
         }
         totalPage = Math.ceil(mailCount / this.rows);
         if(totalPage == 0)
         {
            totalPage = 1;
         }
         if(this.pageNavigator.currentPage > totalPage)
         {
            this.pageNavigator.currentPage = totalPage;
         }
         this.pageNavigator.totalPage = totalPage;
         len = int(this.mailItemList.length);
         while(i < len)
         {
            mail_type = 0;
            item = this.mailItemList[i] as MailItem;
            if(mList[i] != null || mList[i] != undefined)
            {
               title = "";
               if(mList[i].mail_type == 1)
               {
                  mail_type = 1;
                  title = HTMLForTextField.getFontTag("[" + Globalization.wanjia + "] ",ColorLib.color_FFED89,12);
               }
               else if(mList[i].mail_type == 2)
               {
                  mail_type = 2;
                  title = HTMLForTextField.getFontTag("[" + Globalization.xitong + "] ",ColorLib.color_FFED89,12);
               }
               else if(mList[i].mail_type == 3)
               {
                  mail_type = 6;
                  title = HTMLForTextField.getFontTag("[" + Globalization.xitongwupin + "] ",ColorLib.color_FFED89,12);
               }
               else if(mList[i].mail_type == 5)
               {
                  mail_type = 5;
                  title = HTMLForTextField.getFontTag("[" + Globalization.zhanbao + "] ",ColorLib.color_FFED89,12);
               }
               else if(mList[i].mail_type == undefined || mList[i].mail_type == null)
               {
                  if(this.tabPan.selectedIndex == 1)
                  {
                     mail_type = 1;
                     title = HTMLForTextField.getFontTag("[" + Globalization.wanjia + "] ",ColorLib.color_FFED89,12);
                  }
                  else if(this.tabPan.selectedIndex == 2)
                  {
                     mail_type = 5;
                     title = HTMLForTextField.getFontTag("[" + Globalization.zhanbao + "] ",ColorLib.color_FFED89,12);
                  }
                  else if(this.tabPan.selectedIndex == 3)
                  {
                     mail_type = 3;
                     title = HTMLForTextField.getFontTag("[" + Globalization.zhanbao + "] ",ColorLib.color_FFED89,12);
                  }
                  else if(this.tabPan.selectedIndex == 4)
                  {
                     mail_type = 6;
                     title = HTMLForTextField.getFontTag("[" + Globalization.xitongwupin + "] ",ColorLib.color_FFED89,12);
                  }
               }
               item.setAddresser(mList[i].sender_uname == "" ? HTMLForTextField.getFontTag("" + Globalization.xitong + "",ColorLib.color_FFED89,12) : GetMailDetail.getInstance().getPlayerLink2(mList[i].sender_uid,mList[i].sender_uname,mList[i].sender_utid));
               mList[i].sender_uname = mList[i].sender_uname == "" ? HTMLForTextField.getFontTag("[" + Globalization.xitong + "]",ColorLib.color_FFED89,12) : GetMailDetail.getInstance().getPlayerLink(mList[i].sender_uid,mList[i].sender_uname,mList[i].sender_utid);
               context = StringUtil.substitute(Globalization.mailInfo,mList[i].sender_uname);
               if(mList[i].template_id != 0)
               {
                  mList[i].subject = XmlManager.mailXML.mail.(@id == mList[i].template_id)[0].@title;
               }
               item.setMailContext(title + mList[i].subject,context,mList[i].mid,mList[i].recv_time,mList[i].read_time);
               item.setMailInfo(mList[i].sender_uname,mList[i].subject,mList[i].sender_uid,mail_type);
               this.mailList[mList[i].mid] = mList[i];
               this.mailList[mList[i].mid].template_id = mList[i].template_id;
               this.mailList[mList[i].mid].mail_type = mail_type;
               item.visible = true;
               if(i == 0 && this.isSelect)
               {
                  this.isSelect = false;
                  if(this.selectMail != null)
                  {
                     this.selectMail.select = false;
                  }
                  item.select = true;
                  this.selectMail = this.mailItemList[i];
                  this.selectMail.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
               }
            }
            else
            {
               item.visible = false;
            }
            i += 1;
         }
      }
      
      private function himsendMail() : void
      {
         var _loc1_:SendMailMediator = SendMailMediator(AppFacade.instance.retrieveMediator(SendMailMediator.NAME));
         if(_loc1_.param != "" && _loc1_.param != null)
         {
            this.addresseeNameTF.text = _loc1_.param;
            this.writePanel.visible = true;
            this.receivePanel.visible = false;
            this.sendMail();
            _loc1_.param = null;
         }
      }
      
      public function deletedMail() : void
      {
         this.isSelect = true;
         this.clearContext();
         AppFacade.instance.sendNotification(NoticeConst.GET_MAILBOXLIST,[this.tabPan.selectedIndex,(this.pageNavigator.currentPage - 1) * this.rows,this.rows]);
      }
      
      public function setMailInfo(param1:Object) : void
      {
         var goods:*;
         var slot:*;
         var item:*;
         var slotItem:*;
         var obj:*;
         var theX:*;
         var slotLen:*;
         var z:*;
         var mailContext:String = null;
         var data:Object = param1;
         this.isCanSelect = true;
         this.selectItem = 0;
         this.mailList[data.mailID].content = data.content;
         if(this.selectMail == null)
         {
            this.clearContext();
            return;
         }
         goods = undefined;
         slot = null;
         item = null;
         slotItem = null;
         ;
         this.contextTF.text = data.content;
         obj = data.va_extra.items;
         theX = 305;
         slotLen = this.slotArr.length;
         z = 0;
         while(z < slotLen)
         {
            this.slotArr[z].select = false;
            this.removeChild(this.slotArr[z]);
            z += 1;
         }
         this.slotArr = [];
         for each(goods in obj)
         {
            slot = new Slot();
            item = ItemFactory.creatItem(goods);
            slotItem = new SlotItem();
            slotItem.item = item;
            slotItem.num = goods.item_num;
            slot.setItem(slotItem,false,false,false,true);
            this.addChild(slot);
            slot.y = 310;
            slot.x = theX;
            theX += 55;
            this.slotArr.push(slot);
            slot.addEventListener(MouseEvent.CLICK,function(param1:MouseEvent):void
            {
               if(selectSlot != null)
               {
                  (selectSlot as Slot).select = false;
                  selectSlot.filters = [];
               }
               selectSlot = param1.target.parent as Slot;
               if(selectSlot == null)
               {
                  return;
               }
               selectSlot.select = true;
               selectItem = ((param1.target.parent as Slot).slotItem as SlotItem).item.item_id;
               selectSlot = param1.target.parent as Slot;
            });
         }
         if(int(this.mailList[data.mailID].template_id) != 0)
         {
            mailContext = GetMailDetail.getInstance().getInfo(int(this.mailList[data.mailID].template_id),data);
            this.contextTF.htmlText = mailContext;
         }
      }
      
      public function readMail(param1:Object) : void
      {
         var _loc2_:int = 0;
         var _loc3_:* = undefined;
         var _loc4_:Vector.<GridItem> = null;
         var _loc5_:Object = null;
         var _loc6_:Item = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         this.getGoodsFlag = false;
         if(param1 == null)
         {
            return;
         }
         for(_loc3_ in param1[0].bag_modify)
         {
            if(MainData.getInstance().bagData.available)
            {
               _loc4_ = new Vector.<GridItem>();
               _loc5_ = param1[0].bag_modify[_loc3_];
               _loc6_ = ItemFactory.creatItem(_loc5_);
               _loc4_.push(new GridItem(int(_loc3_),_loc6_));
               if(Boolean(_loc4_.length) && Boolean(MainData.getInstance().bagData.available))
               {
                  MainData.getInstance().bagData.setGridItems(_loc4_);
               }
            }
         }
         _loc7_ = 0;
         while(_loc7_ < (param1[1] as Array).length)
         {
            _loc2_ = int(param1[1][_loc7_]);
            _loc8_ = 0;
            while(_loc8_ < this.slotArr.length)
            {
               if(this.slotArr[_loc8_] != null)
               {
                  this.slotArr[_loc8_].select = false;
                  if(((this.slotArr[_loc8_] as Slot).slotItem as SlotItem).item.item_id == _loc2_)
                  {
                     this.removeChild(this.slotArr[_loc8_]);
                     this.slotArr.splice(_loc8_,1);
                  }
               }
               _loc8_ += 1;
            }
            _loc7_ += 1;
         }
         if(this.slotArr.length == 0)
         {
            this.clearContext();
            this.isSelect = true;
            this.writeMail();
            AppFacade.instance.sendNotification(NoticeConst.GET_MAILBOXLIST,[this.tabPan.selectedIndex,(this.pageNavigator.currentPage - 1) * this.rows,this.rows]);
         }
      }
      
      public function setFriends() : void
      {
         this.friendPanel.setFriends();
      }
      
      public function setUnionMember(param1:Object) : void
      {
         var _loc3_:* = undefined;
         var _loc2_:Array = new Array();
         for each(_loc3_ in param1.data)
         {
            if(_loc3_.uid != MainData.getInstance().userData.uid)
            {
               _loc2_.push([_loc3_.level,_loc3_.uname]);
            }
         }
         _loc2_ = _loc2_.slice(0,this.friendPanel.row);
         this.friendPanel.setUnionMember(_loc2_,param1.count);
      }
      
      private function clearContext() : void
      {
         this.contextTF.text = "";
         this.addNameTF.text = "";
         this.subjectNameTF.text = "";
         this.timeNameTF.text = "";
      }
      
      private function clearWriteContext() : void
      {
         this.addresseeNameTF.text = "";
         this.addsubjectNameTF.text = "";
         this.addcontextTF.text = "";
      }
      
      public function setNewMail() : void
      {
         if(PopUpCenter.containsWin(this.NAME))
         {
            this.isSelect = true;
            AppFacade.instance.sendNotification(NoticeConst.GET_MAILBOXLIST,[this.tabPan.selectedIndex,(this.pageNavigator.currentPage - 1) * this.rows,this.rows]);
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(MailMediator.NAME);
      }
   }
}

