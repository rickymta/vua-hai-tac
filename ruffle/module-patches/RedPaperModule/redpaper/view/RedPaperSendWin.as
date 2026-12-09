package redpaper.view
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFieldType;
   import flash.text.TextFormat;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleManager;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.button.RadioButton;
   import mmo.ui.control.input.TextInput;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.progressBar.ProgressBar;
   import mmo.ui.control.window.PopUpWindow;
   import redpaper.mediator.RedPaperWinMediator;
   import redpaper.uicomp.SendFriendAddComp;
   import util.Globalization;
   import util.ModelUtilities;
   import util.StringToDate;
   import util.openModule;
   import util.time.TimeManager;
   
   public class RedPaperSendWin extends PopUpWindow
   {
      
      public var sysRadio:RadioButton;
      
      private var unionRadio:RadioButton;
      
      private var oneRadio:RadioButton;
      
      private var sendNumTextInput:TextField;
      
      private var goldTextInput:TextField;
      
      private var blessingText:TextInput;
      
      public var sendPaperBtn:ImgButton;
      
      private var myPaperBtn:Button;
      
      public var availLb:Label;
      
      private var paperNumSkin:UISkin;
      
      private var singleGoldSK:UISkin;
      
      private var totalGoldSk:UISkin;
      
      public var sendChannelType:int;
      
      private var paperType:int;
      
      public var currentMaxGold:int;
      
      public var sendFriendListArr:Array = [];
      
      private var sendFriendComp:SendFriendAddComp;
      
      private var curPoints:int;
      
      private var isShake:int;
      
      private var goldPro:ProgressBar;
      
      private var goldProLb:Label;
      
      private var getGoldRewardBtn:ImgButton;
      
      public var friendUidList:Array = [];
      
      private var geBg:UISkin;
      
      private var geSkin:UISkin;
      
      private var comonBtn:Button;
      
      private var luckyBtn:Button;
      
      private var timeLb:Label;
      
      private var backLb:Label;
      
      private var startTimeStr:Number;
      
      private var endTimeStr:Number;
      
      public var maxPaperNum:int;
      
      private var moneyPoint:int;
      
      private var curRedPaperTypeLb:Label;
      
      private var everyBodyLb:Label;
      
      private var rewardBtnTips:String;
      
      private var blessingStr:String;
      
      private var moneyStr:String;
      
      private var chargeBtn:Button;
      
      private var actTipsLb:Label;
      
      private var tipsSp:Sprite;
      
      private var helpStr:String;
      
      public function RedPaperSendWin()
      {
         super(395,460,UIManager.getUISkin("RedSendBg"));
         this.isLive = false;
         this.closeBtn.x += 3;
         this.getPaperActivityXmlInfo();
         this.initUI();
         AppFacade.instance.registerMediator(new RedPaperWinMediator(this));
      }
      
      private function initUI() : void
      {
         var _loc1_:UISkin = UIManager.getUISkin("RedTitleIcon");
         addChild(_loc1_);
         _loc1_.x = 100;
         _loc1_.y = -48;
         var _loc2_:UISkin = UIManager.getUISkin("RedPaperTitle");
         addChild(_loc2_);
         _loc2_.x = 160;
         _loc2_.y = -13;
         this.timeLb = new Label(Globalization.getString("redPaper.5") + this.shortDate(this.startTimeStr) + " - " + this.shortDate(this.endTimeStr),TextFormatLib.format_0xffed89_12px);
         this.timeLb.x = 23;
         this.timeLb.y = 35;
         addChild(this.timeLb);
         this.actTipsLb = new Label("",TextFormatLib.format_0xffed89_12px);
         this.actTipsLb.htmlText = Globalization.getString("redPaper.44");
         this.actTipsLb.x = 310;
         this.actTipsLb.y = 60;
         addChild(this.actTipsLb);
         this.actTipsLb.buttonMode = true;
         this.actTipsLb.addEventListener(MouseEvent.CLICK,this.tipLbHandler);
         var _loc3_:UISkin = UIManager.getUISkin("group_bg");
         _loc3_.setSize(360,155);
         addChild(_loc3_);
         _loc3_.x = 15;
         _loc3_.y = 57 + 28;
         this.geBg = UIManager.getUISkin("pane_normal");
         this.geBg.x = _loc3_.x + 15;
         this.geBg.y = _loc3_.y + 10;
         this.geBg.setSize(320,40);
         addChild(this.geBg);
         this.paperNumSkin = UIManager.getUISkin("RedNumTxt");
         this.paperNumSkin.x = this.geBg.x + 12;
         this.paperNumSkin.y = this.geBg.y + 5;
         addChild(this.paperNumSkin);
         this.sendNumTextInput = new TextField();
         this.sendNumTextInput.restrict = "0-9";
         this.sendNumTextInput.width = 150;
         this.sendNumTextInput.height = 30;
         this.sendNumTextInput.type = TextFieldType.INPUT;
         var _loc4_:TextFormat = new TextFormat("Verdana",14,16447813);
         _loc4_.align = "right";
         this.sendNumTextInput.defaultTextFormat = _loc4_;
         this.sendNumTextInput.width = 150;
         this.sendNumTextInput.x = this.geBg.x + 110;
         this.sendNumTextInput.y = this.geBg.y + 9;
         addChild(this.sendNumTextInput);
         this.sendNumTextInput.text = "1";
         this.sendNumTextInput.addEventListener(Event.CHANGE,this.sendNumChangeHandler);
         this.geSkin = UIManager.getUISkin("RedGeTxt");
         this.geSkin.x = this.paperNumSkin.x + 270;
         this.geSkin.y = this.paperNumSkin.y;
         addChild(this.geSkin);
         var _loc5_:UISkin = UIManager.getUISkin("pane_normal");
         _loc5_.setSize(320,40);
         _loc5_.x = this.geBg.x;
         _loc5_.y = _loc3_.y + 58;
         addChild(_loc5_);
         this.goldTextInput = new TextField();
         this.goldTextInput.restrict = "0-9";
         this.goldTextInput.defaultTextFormat = _loc4_;
         this.goldTextInput.x = this.geBg.x + 110;
         this.goldTextInput.y = _loc5_.y + 9;
         this.goldTextInput.width = 150;
         this.goldTextInput.height = 30;
         this.goldTextInput.type = TextFieldType.INPUT;
         addChild(this.goldTextInput);
         this.goldTextInput.addEventListener(Event.CHANGE,this.goldNumChangeHandler);
         this.goldTextInput.text = "0";
         this.singleGoldSK = UIManager.getUISkin("RedSingGold");
         this.singleGoldSK.x = _loc5_.x + 16;
         this.singleGoldSK.y = _loc5_.y + 8;
         this.singleGoldSK.visible = false;
         addChild(this.singleGoldSK);
         this.totalGoldSk = UIManager.getUISkin("RedTotalTxt");
         this.totalGoldSk.x = _loc5_.x + 12;
         this.totalGoldSk.y = _loc5_.y + 5;
         addChild(this.totalGoldSk);
         var _loc6_:UISkin = UIManager.getUISkin("RedGoldTxt");
         _loc6_.x = this.totalGoldSk.x + 255;
         _loc6_.y = this.totalGoldSk.y;
         addChild(_loc6_);
         this.everyBodyLb = new Label(Globalization.getString("redPaper.6"),TextFormatLib.format_0xf3fa37_12px);
         this.everyBodyLb.x = 30;
         this.everyBodyLb.y = 192;
         addChild(this.everyBodyLb);
         this.comonBtn = new Button(Globalization.getString("redPaper.7"),TextFormatLib.format_0xf3fa37_12px,70,UIManager.getMultiUISkin("button3"));
         this.comonBtn.setTextOffset(0,-2);
         this.comonBtn.x = 20;
         this.comonBtn.y = 60;
         addChild(this.comonBtn);
         this.comonBtn.addEventListener(MouseEvent.CLICK,this.changeTypeHandler);
         this.luckyBtn = new Button(Globalization.getString("redPaper.8"),TextFormatLib.format_0xf3fa37_12px,70,UIManager.getMultiUISkin("button3"));
         this.luckyBtn.setTextOffset(0,-2);
         this.luckyBtn.x = this.comonBtn.x - 3;
         this.luckyBtn.y = this.comonBtn.y;
         addChild(this.luckyBtn);
         this.luckyBtn.addEventListener(MouseEvent.CLICK,this.luckyBtnTypeHandler);
         this.luckyBtn.visible = false;
         this.paperType = 2;
         this.availLb = new Label("",TextFormatLib.format_0xffb932_12px);
         this.availLb.x = 30;
         this.availLb.y = 210;
         addChild(this.availLb);
         var _loc7_:ImgButton = new ImgButton(UIManager.getMultiUISkin("RedTipsBtn"));
         _loc7_.x = 145;
         _loc7_.y = this.availLb.y + 3;
         addChild(_loc7_);
         _loc7_.setToolTip(this.moneyStr);
         this.curRedPaperTypeLb = new Label(Globalization.getString("redPaper.9"),TextFormatLib.white_12px);
         this.curRedPaperTypeLb.x = 91;
         this.curRedPaperTypeLb.y = 60;
         addChild(this.curRedPaperTypeLb);
         var _loc8_:UISkin = UIManager.getUISkin("group_bg");
         _loc8_.setSize(360,155);
         addChild(_loc8_);
         _loc8_.x = 15;
         _loc8_.y = 245;
         var _loc9_:Label = new Label(Globalization.getString("redPaper.10"),TextFormatLib.format_0xffed89_12px);
         _loc9_.x = _loc8_.x + 15;
         _loc9_.y = _loc8_.y + 15;
         addChild(_loc9_);
         var _loc10_:UISkin = UIManager.getUISkin("pane_normal");
         _loc10_.x = _loc8_.x + 85;
         _loc10_.y = _loc8_.y + 8;
         _loc10_.setSize(180,30);
         addChild(_loc10_);
         if(this.blessingStr == null)
         {
            return;
         }
         var _loc11_:Array = this.blessingStr.split("|");
         var _loc12_:int = int(_loc11_.length);
         var _loc13_:int = Math.round(Math.random() * _loc12_);
         this.blessingText = new TextInput("",180,TextFormatLib.huang_12px,25);
         this.blessingText.skinVisible = false;
         addChild(this.blessingText);
         this.blessingText.maxChars = 10;
         this.blessingText.x = _loc10_.x + 10;
         this.blessingText.y = _loc10_.y + 5;
         this.blessingText.text = _loc11_[_loc13_];
         this.sysRadio = new RadioButton(Globalization.getString("redPaper.11"),TextFormatLib.white_12px);
         this.unionRadio = new RadioButton(Globalization.getString("redPaper.12"),TextFormatLib.white_12px);
         this.oneRadio = new RadioButton(Globalization.getString("redPaper.13"),TextFormatLib.white_12px);
         addChild(this.sysRadio);
         addChild(this.oneRadio);
         addChild(this.unionRadio);
         this.sysRadio.x = 37;
         this.unionRadio.x = this.sysRadio.x + 113;
         this.oneRadio.x = this.unionRadio.x + 116;
         this.sysRadio.y = this.oneRadio.y = this.unionRadio.y = 315;
         this.sysRadio.isCheck = true;
         this.sendChannelType = 1;
         this.sysRadio.gpName = this.unionRadio.gpName = this.oneRadio.gpName = "ChooseSendType";
         this.oneRadio.addEventListener(MouseEvent.CLICK,this.oneHandler);
         this.unionRadio.addEventListener(MouseEvent.CLICK,this.unionHandler);
         this.sysRadio.addEventListener(MouseEvent.CLICK,this.sysHandler);
         this.sendPaperBtn = new ImgButton(UIManager.getMultiUISkin("RedPaperSendBtn"));
         this.sendPaperBtn.x = 115;
         this.sendPaperBtn.y = 340;
         addChild(this.sendPaperBtn);
         this.sendPaperBtn.addEventListener(MouseEvent.CLICK,this.sendPaperHandler);
         this.myPaperBtn = new Button(Globalization.getString("redPaper.14"),TextFormatLib.format_0xf3fa37_12px,60,UIManager.getMultiUISkin("btn_topMenu"));
         this.myPaperBtn.setTextOffset(0,-2);
         this.myPaperBtn.x = 293;
         this.myPaperBtn.y = 260;
         addChild(this.myPaperBtn);
         this.myPaperBtn.addEventListener(MouseEvent.CLICK,this.myPaperHandler);
         this.chargeBtn = new Button(Globalization.getString("recharge.2"),TextFormatLib.format_0xf3fa37_12px,50,UIManager.getMultiUISkin("button3"));
         this.chargeBtn.setTextOffset(0,-2);
         this.chargeBtn.x = 303;
         this.chargeBtn.y = 207;
         addChild(this.chargeBtn);
         this.chargeBtn.addEventListener(MouseEvent.CLICK,this.goldClickHandler);
         this.backLb = new Label(Globalization.getString("redPaper.15"),TextFormatLib.white_12px);
         this.backLb.x = 30;
         this.backLb.y = 285;
         addChild(this.backLb);
         var _loc14_:UISkin = UIManager.getUISkin("line");
         _loc14_.width = 330;
         _loc14_.x = 25;
         _loc14_.y = 305;
         addChild(_loc14_);
         var _loc15_:Label = new Label(Globalization.getString("redPaper.16"),TextFormatLib.format_0xffed89_12px);
         _loc15_.x = 20;
         _loc15_.y = 401;
         addChild(_loc15_);
         var _loc16_:UISkin = UIManager.getUISkin("pro_gray2");
         _loc16_.setSize(300,20);
         _loc16_.x = 17;
         _loc16_.y = 421;
         addChild(_loc16_);
         this.goldPro = new ProgressBar(UIManager.getUISkin("proV_red_preciouse"),null,290);
         this.goldPro.updateProgressByVal(0,0);
         this.goldPro.x = _loc16_.x + 5;
         this.goldPro.y = _loc16_.y + 5;
         addChild(this.goldPro);
         this.goldProLb = new Label("",TextFormatLib.format_0xFFFFFF_9px);
         this.goldProLb.x = _loc16_.x;
         this.goldProLb.y = _loc16_.y + 2;
         this.goldProLb.width = 300;
         this.goldProLb.autoSize = TextFieldAutoSize.CENTER;
         addChild(this.goldProLb);
         var _loc17_:UISprite = new UISprite();
         this.getGoldRewardBtn = new ImgButton(UIManager.getMultiUISkin("RedGetAwardBtn"));
         this.getGoldRewardBtn.x = 325;
         this.getGoldRewardBtn.y = 400;
         _loc17_.addChild(this.getGoldRewardBtn);
         _loc17_.buttonMode = true;
         addChild(_loc17_);
         _loc17_.setToolTip(this.rewardBtnTips,"rightTop");
         this.getGoldRewardBtn.addEventListener(MouseEvent.CLICK,this.rewardBtnHandler);
         this.sendFriendComp = new SendFriendAddComp();
         this.sendFriendComp.x = _loc3_.x + 15;
         this.sendFriendComp.y = _loc3_.y + 10;
         addChild(this.sendFriendComp);
         this.sendFriendComp.visible = false;
      }
      
      private function two(param1:int) : String
      {
         return param1 < 10 ? "0" + param1 : "" + param1;
      }

      private function shortDate(param1:Number) : String
      {
         var _loc2_:Date = new Date(param1);
         return this.two(_loc2_.hours) + ":" + this.two(_loc2_.minutes) + " " + this.two(_loc2_.date) + "/" + this.two(_loc2_.month + 1) + "/" + _loc2_.fullYear;
      }

      private function spCloseHandler(param1:MouseEvent) : void
      {
         if(Boolean(this.tipsSp) && Boolean(this.tipsSp.parent))
         {
            this.tipsSp.parent.removeChild(this.tipsSp);
         }
         this.tipsSp = null;
      }
      
      private function tipLbHandler(param1:MouseEvent) : void
      {
         if(this.tipsSp != null)
         {
            return;
         }
         var _loc2_:String = decodeURIComponent(this.helpStr.replace(/\\n/g,"\n"));
         this.tipsSp = new Sprite();
         var _loc3_:UISkin = UIManager.getUISkin("info_bg");
         _loc3_.setSize(240,200);
         this.tipsSp.addChild(_loc3_);
         var _loc4_:Label = new Label("",TextFormatLib.white_12px);
         _loc4_.x = 10;
         _loc4_.y = 10;
         _loc4_.wordWrap = true;
         _loc4_.multiline = true;
         _loc4_.width = 220;
         _loc4_.htmlText = _loc2_;
         this.tipsSp.addChild(_loc4_);
         var _loc5_:ImgButton = new ImgButton(UIManager.getMultiUISkin("btn_close"));
         _loc5_.x = 222;
         _loc5_.y = 5;
         this.tipsSp.addChild(_loc5_);
         _loc5_.addEventListener(MouseEvent.CLICK,this.spCloseHandler);
         addChild(this.tipsSp);
         this.tipsSp.x = 370;
         this.tipsSp.y = 65;
      }
      
      private function getPaperActivityXmlInfo() : void
      {
         var _loc2_:XML = null;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc7_:* = 0;
         var _loc8_:int = 0;
         var _loc1_:XMLList = XmlManager.redpaperXml.children();
         var _loc5_:Number = Number(TimeManager.getInstance().getTime());
         var _loc6_:Date = new Date();
         _loc7_ = int(_loc1_.length() - 1);
         while(_loc7_ > -1)
         {
            _loc2_ = _loc1_[_loc7_];
            _loc3_ = Number(ModelUtilities.timeStringToNumber(String(_loc2_.@start_time)));
            _loc4_ = Number(ModelUtilities.timeStringToNumber(String(_loc2_.@end_time)));
            if(_loc5_ > _loc3_ && _loc5_ < _loc4_)
            {
               this.startTimeStr = _loc3_;
               this.endTimeStr = _loc4_;
               this.maxPaperNum = _loc2_.@redpaper_limit;
               this.moneyPoint = _loc2_.@consume_point;
               this.rewardBtnTips = _loc2_.@tips;
               this.blessingStr = _loc2_.@wish;
               this.moneyStr = _loc2_.@hint;
               this.helpStr = _loc2_.@activity_desc;
            }
            _loc7_--;
         }
      }
      
      private function goldClickHandler(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CHARGEGOLD_QUEST);
      }
      
      private function rewardBtnHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = int(this.curPoints / this.moneyPoint);
         if(_loc2_ > 10)
         {
            _loc2_ = 10;
         }
         var _loc3_:int = int(MainData.getInstance().bagData.userBag.getLastGridsNum());
         if(_loc2_ > _loc3_)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("valueBook.2"),
               "textFormat":TextFormatLib.red_12px
            });
            return;
         }
         if(this.isShake != 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_REDPAPER_GOLDREWARD);
            return;
         }
      }
      
      private function myPaperHandler(param1:MouseEvent) : void
      {
         openModule(ModuleName.GRAP_RED_PAPER_MODULE,true,null);
      }
      
      private function sendPaperHandler(param1:MouseEvent) : void
      {
         var _loc2_:String = MainData.getInstance().userData.redPaperOpenEndTimeStr;
         var _loc3_:String = (_loc2_.split("|") as Array)[0];
         var _loc4_:String = (_loc2_.split("|") as Array)[1];
         var _loc5_:Number = Number(StringToDate.praseTimeStrToNum(_loc3_));
         var _loc6_:Number = Number(StringToDate.praseTimeStrToNum(_loc4_));
         var _loc7_:Number = Number(TimeManager.getInstance().getTime());
         if(_loc7_ > _loc5_ && _loc7_ < _loc6_)
         {
            var _loc8_:int = int(this.sendNumTextInput.text);
            var _loc9_:int = int(this.goldTextInput.text);
            if(this.currentMaxGold == 0)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("redPaper.18"),
                  "textFormat":TextFormatLib.red_12px
               });
               return;
            }
            if(this.sendChannelType == 3)
            {
               _loc8_ = int(this.friendUidList.length);
            }
            if(_loc8_ == 0 || _loc9_ == 0)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("redPaper.19"),
                  "textFormat":TextFormatLib.red_12px
               });
               return;
            }
            if(this.paperType == 1)
            {
               if(int(_loc8_ * _loc9_) > this.currentMaxGold)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("redPaper.20"),
                     "textFormat":TextFormatLib.red_12px
                  });
                  return;
               }
            }
            if(this.sendChannelType == 2)
            {
               if(MainData.getInstance().guildData.guild_id == 0)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("redPaper.21"),
                     "textFormat":TextFormatLib.red_12px
                  });
                  return;
               }
            }
            if(_loc9_ < _loc8_)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("redPaper.22"),
                  "textFormat":TextFormatLib.red_12px
               });
               return;
            }
            AppFacade.instance.sendNotification(NoticeConst.CS_SENDRED_PAPAER,{
               "type":this.paperType,
               "location":this.sendChannelType,
               "paperNum":int(_loc8_),
               "goldNum":int(this.goldTextInput.text),
               "sendList":this.friendUidList,
               "blessTxt":this.blessingText.text
            });
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("redPaper.17"),
            "textFormat":TextFormatLib.red_12px
         });
      }
      
      public function updataSendUI(param1:Object) : void
      {
         this.currentMaxGold = int(param1.avaiableGold);
         this.availLb.text = Globalization.getString("redPaper.23") + param1.avaiableGold;
         this.btnMove(param1);
      }
      
      public function btnMove(param1:Object) : void
      {
         this.curPoints = int(param1.points);
         this.goldPro.updateProgressByVal(this.curPoints,this.moneyPoint,true);
         this.goldProLb.text = this.curPoints + "/" + this.moneyPoint;
         this.isShake = int(param1.isFetch_rewards);
         if(this.isShake != 0)
         {
         }
      }
      
      public function resetTxtInput() : void
      {
         this.sendNumTextInput.text = "1";
         this.goldTextInput.text = "0";
         this.blessingText.text = Globalization.getString("redPaper.24");
         this.sendFriendListArr = [];
         this.friendUidList = [];
         this.sendFriendComp.removeItem();
         this.sysHandler(null);
      }
      
      private function changeTypeHandler(param1:MouseEvent) : void
      {
         this.resetTxtInput();
         this.paperType = 1;
         this.comonBtn.visible = false;
         this.luckyBtn.visible = true;
         this.totalGoldSk.visible = false;
         this.singleGoldSK.visible = true;
         this.curRedPaperTypeLb.text = Globalization.getString("redPaper.25");
         this.everyBodyLb.text = Globalization.getString("redPaper.26");
      }
      
      private function luckyBtnTypeHandler(param1:MouseEvent) : void
      {
         this.resetTxtInput();
         this.paperType = 2;
         this.comonBtn.visible = true;
         this.luckyBtn.visible = false;
         this.totalGoldSk.visible = true;
         this.singleGoldSK.visible = false;
         this.curRedPaperTypeLb.text = Globalization.getString("redPaper.27");
         this.everyBodyLb.text = Globalization.getString("redPaper.28");
      }
      
      private function sendNumChangeHandler(param1:Event) : void
      {
         if(int(param1.currentTarget.text) > this.maxPaperNum)
         {
            this.sendNumTextInput.text = "" + this.maxPaperNum;
         }
         else
         {
            this.sendNumTextInput.text = "" + int(param1.currentTarget.text);
         }
      }
      
      private function goldNumChangeHandler(param1:Event) : void
      {
         if(this.currentMaxGold == 0)
         {
            if(int(param1.currentTarget.text) > this.currentMaxGold)
            {
               this.goldTextInput.text = "" + this.currentMaxGold;
            }
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("redPaper.18"),
               "textFormat":TextFormatLib.red_12px
            });
            return;
         }
         if(int(param1.currentTarget.text) > this.currentMaxGold)
         {
            this.goldTextInput.text = "" + this.currentMaxGold;
         }
         else
         {
            this.goldTextInput.text = "" + int(param1.currentTarget.text);
         }
      }
      
      private function sysHandler(param1:MouseEvent) : void
      {
         this.sendChannelType = 1;
         this.setFriendCompVisible(false);
         if(ModuleManager.instance.chkModuleIsOpen(ModuleName.REDPAPER_FRIEND_MODULE))
         {
            AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.REDPAPER_FRIEND_MODULE,ModuleParams.act_Close));
         }
      }
      
      private function unionHandler(param1:MouseEvent) : void
      {
         this.sendChannelType = 2;
         this.setFriendCompVisible(false);
         if(ModuleManager.instance.chkModuleIsOpen(ModuleName.REDPAPER_FRIEND_MODULE))
         {
            AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.REDPAPER_FRIEND_MODULE,ModuleParams.act_Close));
         }
      }
      
      private function oneHandler(param1:MouseEvent) : void
      {
         this.sendChannelType = 3;
         this.setFriendCompVisible(true);
         openModule(ModuleName.REDPAPER_FRIEND_MODULE,false);
      }
      
      private function setFriendCompVisible(param1:Boolean) : void
      {
         this.sendFriendComp.visible = param1;
         this.sendNumTextInput.visible = !param1;
         this.paperNumSkin.visible = !param1;
         this.geBg.visible = !param1;
         this.geSkin.visible = !param1;
      }
      
      public function refreshAddFriendUI() : void
      {
         this.sendFriendComp.updataFriendCompItem(this.sendFriendListArr);
      }
      
      override public function close() : void
      {
         if(ModuleManager.instance.chkModuleIsOpen(ModuleName.REDPAPER_FRIEND_MODULE))
         {
            AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.REDPAPER_FRIEND_MODULE,ModuleParams.act_Close));
         }
         super.close();
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(RedPaperWinMediator.NAME);
      }
   }
}

