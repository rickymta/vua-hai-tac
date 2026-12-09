package chat.mvc.view
{
   import chat.event.SendMessageEvent;
   import chat.mvc.command.TownTeamChatCommand;
   import chat.mvc.mediator.TownTeamFightChatMediator;
   import chat.mvc.proxy.MessageSend;
   import chat.mvc.proxy.TownTeamChatProxy;
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.TextFieldType;
   import flash.ui.Keyboard;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.ClassFactory;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.list.TileList;
   import mmo.ui.control.text.RichTextArea;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.ScrollBarEvent;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class TownTeamFightChatModule extends PopUpWindow
   {
      
      public static const NAME:String = "chat.mvc.view.TownTeamFightCahtModule";
      
      public static const CLOSE_INPUT:String = "close_horn_input";
      
      private var inBg:UISkin;
      
      private var txtBg1:UISkin;
      
      private var txtBg2:UISkin;
      
      private var textbg1:UISkin;
      
      private var textbg2:UISkin;
      
      private var smileyBtn:ImgButton;
      
      private var sendBtn:Button;
      
      private var input:RichTextArea;
      
      private var label4:Label;
      
      private var ll_textnum:Label;
      
      private var smeilyBox:FacePanel;
      
      private var maxInputChar:int;
      
      private const faceNum:int = 3;
      
      private var sendCD:Boolean = false;
      
      private var chat_output:RichTextArea;
      
      private var _configXML:XML;
      
      private var scrollBar:ChatScrollBar_Y;
      
      public var userList:TileList;
      
      public function TownTeamFightChatModule()
      {
         super(440,470);
         this.isLive = true;
         this.initView();
         this.initData();
         AppFacade.instance.registerMediator(new TownTeamFightChatMediator(this));
         AppFacade.instance.registerCommand(NoticeConst.CS_TOWN_TEAM_SENDMSG,TownTeamChatCommand);
         AppFacade.instance.registerProxy(new TownTeamChatProxy(TownTeamChatProxy.NAME));
      }
      
      private function initView() : void
      {
         title = Globalization.getString("townteamfight.1");
         this.inBg = UIManager.getUISkin("group_bg");
         this.inBg.setSize(420,420);
         this.inBg.x = 5;
         this.inBg.y = 0;
         addChildToPane(this.inBg);
         this.txtBg1 = UIManager.getUISkin("black_bg3");
         this.txtBg1.setSize(390,190);
         this.txtBg1.x = 20;
         this.txtBg1.y = 50;
         addChildToPane(this.txtBg1);
         this.smileyBtn = new ImgButton(UIManager.getMultiUISkin("HornSmeilyBtn"));
         this.smileyBtn.x = 30;
         this.smileyBtn.y = this.txtBg1.y + this.txtBg1.height + 5;
         this.txtBg2 = UIManager.getUISkin("pane_normal");
         this.txtBg2.setSize(390,110);
         this.txtBg2.x = 20;
         this.txtBg2.y = this.smileyBtn.y + 25;
         addChildToPane(this.txtBg2);
         this.ll_textnum = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.ll_textnum.x = 20;
         this.ll_textnum.y = this.txtBg2.y + this.txtBg2.height + 5;
         addChildToPane(this.ll_textnum);
         this._configXML = new XML(XmlManager.getXml("face").face.copy());
         this.chat_output = new RichTextArea(370,180);
         this.chat_output.configXML = this._configXML;
         this.chat_output.x = this.txtBg1.x;
         this.chat_output.y = this.txtBg1.y;
         this.chat_output.textField.wordWrap = true;
         this.chat_output.textField.multiline = true;
         this.chat_output.textField.filters = [FilterLib.glow_0x272727];
         addChildToPane(this.chat_output);
         this.initScrollBar();
         this.input = new RichTextArea(370,80);
         this.input.x = 30;
         this.input.y = this.txtBg2.y + 5;
         addChildToPane(this.input);
         this.input.configXML = this._configXML;
         this.input.textField.wordWrap = true;
         this.input.textField.multiline = true;
         this.input.textField.useRichTextClipboard = false;
         this.input.textField.defaultTextFormat = TextFormatLib.white_12px;
         this.input.textField.type = TextFieldType.INPUT;
         this.input.textField.addEventListener(KeyboardEvent.KEY_UP,this.keyupHandler);
         this.input.textField.addEventListener(KeyboardEvent.KEY_DOWN,this.keydownHandler);
         this.sendBtn = new Button(Globalization.getString("townteamfight.2"),TextFormatLib.format_0xFFB932_12px,70);
         this.sendBtn.x = 300;
         this.sendBtn.y = this.txtBg2.y + this.txtBg2.height + 5;
         addChildToPane(this.smileyBtn);
         addChildToPane(this.sendBtn);
         this.userList = addChild(new TileList(140,22,new ClassFactory(TownTeamFightUserItem),3,0,0)) as TileList;
         this.userList.x = 30;
         this.userList.y = 50;
         this.userList.canFouces = false;
         this.userList.canSelected = false;
         this.addEvent();
      }
      
      private function initScrollBar() : void
      {
         var _loc1_:Number = Number(this.txtBg1.width);
         var _loc2_:Number = Number(this.txtBg1.height);
         this.scrollBar = new ChatScrollBar_Y(this.chat_output.textField.height);
         this.scrollBar.x = 400;
         this.scrollBar.y = this.chat_output.y + 40;
         addChild(this.scrollBar);
         this.scrollBar.enabled = this.chat_output.textField.maxScrollV > 1;
         this.scrollBar.addEventListener(ScrollBarEvent.Progress_Update,this.progressUpdata);
         this.scrollBar.addEventListener("downClick",this.downCkickHandler);
         this.scrollBar.addEventListener("upClick",this.upClickhandler);
         this.chat_output.textField.addEventListener(Event.SCROLL,this.textScroll);
      }
      
      private function progressUpdata(param1:Event) : void
      {
         this.chat_output.textField.removeEventListener(Event.SCROLL,this.textScroll);
         this.chat_output.textField.scrollV = this.chat_output.textField.maxScrollV * this.scrollBar.progress;
         this.chat_output.textField.addEventListener(Event.SCROLL,this.textScroll);
      }
      
      private function textScroll(param1:Event) : void
      {
         this.scrollBar.enabled = this.chat_output.textField.maxScrollV > 1;
         if(!this.scrollBar.enabled)
         {
            return;
         }
         this.scrollBar.resetScrollButtonSize(this.chat_output.textField.height,this.chat_output.textField.textHeight);
         if(this.chat_output.textField.scrollV == this.chat_output.textField.maxScrollV)
         {
            this.scrollBar.setProgress(1,false);
         }
         else
         {
            this.scrollBar.setProgress((this.chat_output.textField.scrollV - 1) / (this.chat_output.textField.maxScrollV - 1),false);
         }
      }
      
      private function upClickhandler(param1:Event) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:int = int(this.chat_output.textField.scrollV);
         if(_loc2_ > 1)
         {
            this.chat_output.textField.scrollV = _loc2_ - 1;
         }
      }
      
      private function downCkickHandler(param1:Event) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:int = int(this.chat_output.textField.scrollV);
         var _loc3_:int = int(this.chat_output.textField.maxScrollV);
         if(_loc2_ < _loc3_)
         {
            this.chat_output.textField.scrollV = _loc2_ + 1;
         }
      }
      
      private function initData() : void
      {
         this.maxInputChar = XmlManager.speaker.Speaker.@charCount;
         this.input.textField.maxChars = this.maxInputChar;
         var _loc1_:Array = XmlManager.speaker.Speaker.@item.split("|");
         this.setInputTextNum();
      }
      
      private function addEvent() : void
      {
         addEventListener(Event.ADDED_TO_STAGE,this.addToStageHandler);
         this.smileyBtn.addEventListener(MouseEvent.CLICK,this.smileyBtnHandler);
         this.sendBtn.addEventListener(MouseEvent.CLICK,this.sendHandler);
      }
      
      private function addToStageHandler(param1:Event) : void
      {
         removeEventListener(Event.ADDED_TO_STAGE,this.addToStageHandler);
         stage.focus = this.input.textField;
      }
      
      private function setInputTextNum() : void
      {
         var _loc1_:int = int(this.input.textField.length);
         var _loc2_:int = this.maxInputChar - _loc1_;
         var _loc3_:String = StringUtil.substitute(Globalization.getString("townteamfight.3"),_loc2_.toString());
         this.ll_textnum.setText(_loc3_);
      }
      
      private function judgeMessageSend() : Boolean
      {
         return true;
      }
      
      private function showTips(param1:String, param2:Point = null) : void
      {
         var _loc3_:Number = this.sendBtn.x + this.sendBtn.width / 2 - 14 * param1.length / 2;
         var _loc4_:Point = param2 ? param2 : localToGlobal(new Point(_loc3_,this.sendBtn.y + 15));
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":StringUtil.substitute(param1),
            "point":_loc4_
         });
      }
      
      private function showSmileyBox() : void
      {
         this.smeilyBox = this.smeilyBox || new FacePanel();
         this.hideSmileyBox();
         this.smeilyBox.x = this.smileyBtn.x - 100;
         this.smeilyBox.y = this.smileyBtn.y - 190;
         this.smeilyBox.addEventListener(FacePanel.FACESELECT,this.smileyBoxHandler);
         addChildToPane(this.smeilyBox);
      }
      
      private function hideSmileyBox() : void
      {
         if(this.smeilyBox)
         {
            this.smeilyBox.removeEventListener(FacePanel.FACESELECT,this.smileyBoxHandler);
            if(pane.contains(this.smeilyBox))
            {
               removeChildToPane(this.smeilyBox);
            }
         }
      }
      
      private function keyupHandler(param1:KeyboardEvent) : void
      {
         param1.stopImmediatePropagation();
         if(param1.keyCode == Keyboard.ENTER)
         {
            return;
         }
         this.setInputTextNum();
      }
      
      private function keydownHandler(param1:KeyboardEvent) : void
      {
         param1.stopImmediatePropagation();
         if(param1.keyCode == Keyboard.ENTER)
         {
            return;
         }
      }
      
      private function smileyBtnHandler(param1:MouseEvent) : void
      {
         if(Boolean(this.smeilyBox) && Boolean(this.smeilyBox.parent))
         {
            this.hideSmileyBox();
         }
         else
         {
            this.showSmileyBox();
         }
      }
      
      private function sendHandler(param1:MouseEvent) : void
      {
         var _loc2_:MessageSend = new MessageSend();
         _loc2_.messageText = this.input.richText;
         this.input.clear();
         dispatchEvent(new SendMessageEvent(SendMessageEvent.TOWN_TEAM_SENDMSG,_loc2_));
         this.setInputTextNum();
      }
      
      public function addMsg(param1:String) : void
      {
         this.chat_output.appendRichText(param1);
         this.chat_output.textField.scrollV = this.chat_output.textField.maxScrollV;
         this.scrollBar.setProgress(1,false);
      }
      
      public function clearMsg() : void
      {
         this.chat_output.clear();
      }
      
      private function smileyBoxHandler(param1:DataEvent) : void
      {
         var _loc5_:Point = null;
         this.hideSmileyBox();
         var _loc2_:int = int(this.input.textField.length);
         var _loc3_:int = int(this.input.text.length);
         var _loc4_:int = (_loc3_ - _loc2_) / 3;
         if(_loc2_ >= this.maxInputChar)
         {
            return;
         }
         if(_loc4_ >= this.faceNum)
         {
            _loc5_ = localToGlobal(new Point(this.smileyBtn.x - 20,this.smileyBtn.y + 15));
            this.showTips(StringUtil.substitute(Globalization.getString("townteamfight.4"),this.faceNum.toString()));
         }
         else
         {
            this.input.insertRichText(param1.data);
            this.setInputTextNum();
         }
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(TownTeamFightChatMediator.NAME);
         AppFacade.instance.removeCommand(NoticeConst.CS_TOWN_TEAM_SENDMSG);
         AppFacade.instance.removeProxy(TownTeamChatProxy.NAME);
         super.dispose();
      }
   }
}

