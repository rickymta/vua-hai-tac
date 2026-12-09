package attackongeneralsteammodule.mvc.view.components
{
   import attackongeneralsteammodule.mvc.controller.DataCommonReadyCommand;
   import attackongeneralsteammodule.mvc.controller.StartupCommand;
   import attackongeneralsteammodule.mvc.model.DataProxy;
   import attackongeneralsteammodule.mvc.model.ServiceProxy;
   import attackongeneralsteammodule.mvc.model.vo.MemberVO;
   import attackongeneralsteammodule.mvc.model.vo.TeamVO;
   import attackongeneralsteammodule.mvc.view.AttackOnGeneralsTeamMediator;
   import attackongeneralsteammodule.mvc.view.utils.GL;
   import attackongeneralsteammodule.mvc.view.utils.Texture;
   import flash.events.Event;
   import flash.text.TextFieldAutoSize;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModulePart;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.comboBox.ComboBox;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   
   public class AttackOnGeneralsTeamComp extends ModulePart
   {
      
      public static const NAME:String = "attackongeneralsteammodule.mvc.view.components.AttackOnGeneralsTeamComp";
      
      public static const BTN_CREAT:String = "btnCreat";
      
      public static const BTN_DISMISS:String = "btnDismiss";
      
      public static const BTN_START:String = "btnStart";
      
      public static const BTN_QUIT:String = "btnQuit";
      
      public static const BTN_SHOUT:String = "btnShout";
      
      public static const BTN_EXCHANGE:String = "btnExchange";
      
      public static const BTN_BUY_TIMES:String = "btnBuyTimes";
      
      public static const BTN_SQUAD:String = "btnSquad";
      
      public static const BTN_HELP:String = "btnHelpInfo";
      
      public static const BTN_LEFTPAGE:String = "prePage_btn";
      
      public static const BTN_NEXTPANGE:String = "nextPage_btn";
      
      public static const BTN_UPDATERANK:String = "updateRank";
      
      public static const BTN_RANKAWARD:String = "rank_Award";
      
      private var _facade:AppFacade;
      
      private var _teamLayer:UISprite;
      
      private var _teamBox:UISprite;
      
      private var _colBox:Vector.<UISprite>;
      
      private var _teamList:Vector.<TeamComp>;
      
      private var _dismiss:Button;
      
      private var _pageNav:PageNavigator;
      
      private var _restrictionTypeTitle:Label;
      
      private var _restrictionTypeComboBox:ComboBox;
      
      private var _btnCreat:Button;
      
      private var _memberNum:Label;
      
      private var _btnShout:ImgButton;
      
      private var _memberList:Vector.<MemberComp>;
      
      private var _btnStart:Button;
      
      private var _btnQuit:Button;
      
      private var _nowScore:Label;
      
      private var _buyTimes:BuyTimesComp;
      
      private var _receiveTimes:Label;
      
      private var _sceneBTN:SceneBTNComp;
      
      private var _help:UISprite;
      
      public var rankPane:RankPane;
      
      private var _conscribeHero:ConscribeHeroSence;
      
      public function AttackOnGeneralsTeamComp()
      {
         super();
         isLive = false;
         this._setup();
      }
      
      private function _setup() : void
      {
         if(stage)
         {
            this._initStage();
         }
         else
         {
            addEventListener(Event.ADDED_TO_STAGE,this._initStage);
         }
      }
      
      override public function close() : void
      {
         if(!isLive)
         {
            this._removeMVC();
         }
         super.close();
      }
      
      override public function dispose() : void
      {
         this._disposeDisplayObject();
         super.dispose();
      }
      
      private function _disposeDisplayObject() : void
      {
         if(this._buyTimes)
         {
            if(this._buyTimes.isShow)
            {
               this._buyTimes.isLive = false;
               this._buyTimes.close();
            }
            else
            {
               this._buyTimes.dispose();
            }
            this._buyTimes = null;
         }
         if(this._conscribeHero)
         {
            this._conscribeHero.dispose();
         }
      }
      
      private function _removeMVC() : void
      {
         this._facade.removeProxy(ServiceProxy.NAME);
         this._facade.removeProxy(DataProxy.NAME);
         this._facade.removeMediator(AttackOnGeneralsTeamMediator.NAME);
      }
      
      private function _initStage(param1:Event = null) : void
      {
         var _loc5_:UISkin = null;
         var _loc6_:Label = null;
         if(param1)
         {
            removeEventListener(Event.ADDED_TO_STAGE,this._initStage);
         }
         addChild(UIManager.getUISkin("AttackOnGeneralsTeamBG"));
         var _loc2_:UISkin = addChild(UIManager.getUISkin("AttackOnGeneralsTeamTitle1")) as UISkin;
         _loc2_.x = 10;
         _loc2_.y = 14;
         this._teamLayer = addChild(new UISprite()) as UISprite;
         this._teamBox = this._teamLayer.addChild(new UISprite()) as UISprite;
         this._teamBox.y = 10;
         this._teamBox.addChild(UIManager.getUISkin("AttackOnGeneralsTeamBGMain"));
         var _loc3_:Array = [[126,260,GL.TEAM_LIST],[380,320,GL.TEAM_INFO]];
         var _loc4_:int = int(_loc3_.length);
         this._colBox = new Vector.<UISprite>(_loc4_,true);
         var _loc7_:int = 0;
         while(_loc7_ < _loc4_)
         {
            this._colBox[_loc7_] = this._teamBox.addChild(new UISprite()) as UISprite;
            this._colBox[_loc7_].x = _loc3_[_loc7_][0];
            this._colBox[_loc7_].y = 170;
            _loc6_ = this._colBox[_loc7_].addChild(new Label(_loc3_[_loc7_][2],TextFormatLib.format_0xFFF000_12px)) as Label;
            _loc6_.y = 2;
            _loc6_.autoSize = TextFieldAutoSize.CENTER;
            _loc6_.width = _loc3_[_loc7_][1];
            _loc7_++;
         }
         this._sceneBTN = this._teamLayer.addChild(new SceneBTNComp()) as SceneBTNComp;
         this._sceneBTN.y = 10;
         this._conscribeHero = addChild(new ConscribeHeroSence()) as ConscribeHeroSence;
         this._conscribeHero.visible = false;
         this.layout();
         this._initMVC();
      }
      
      private function _initMVC() : void
      {
         this._facade = AppFacade.instance;
         this._initController();
         this._startup();
      }
      
      private function _initController() : void
      {
         this._facade.registerCommand(NoticeConst.MUTEX_IS_LIVE_FALSE_SCENE_STARTUP,StartupCommand);
         this._facade.registerCommand(NoticeConst.MUTEX_IS_LIVE_FALSE_SCENE_DATA_COMMON_READY,DataCommonReadyCommand);
      }
      
      private function _startup() : void
      {
         this._facade.sendNotification(NoticeConst.MUTEX_IS_LIVE_FALSE_SCENE_STARTUP,this);
         this._facade.removeCommand(NoticeConst.MUTEX_IS_LIVE_FALSE_SCENE_STARTUP);
      }
      
      public function layout() : void
      {
         this._teamBox.x = Core.stgW - this._teamBox.width >> 1;
         this._sceneBTN.x = Core.stgW - this._sceneBTN.width - 48;
         if(this._help)
         {
            this._help.x = Core.stgW - this._help.width - 48;
         }
         this._conscribeHero.layout();
      }
      
      public function initInfo(param1:String, param2:String, param3:String, param4:String, param5:String, param6:int, param7:String) : void
      {
         var _loc8_:UISprite = addChild(new UISprite()) as UISprite;
         _loc8_.x = 0;
         _loc8_.y = 180;
         _loc8_.addChild(UIManager.getUISkin("AttackOnGeneralsTeamTitle2"));
         var _loc9_:Label = _loc8_.addChild(new Label(param1,TextFormatLib.format_0xFFF000_18px)) as Label;
         _loc9_.x = 94;
         _loc9_.y = 4;
         _loc9_.width = 40;
         _loc9_.autoSize = TextFieldAutoSize.CENTER;
         var _loc10_:Label = _loc8_.addChild(new Label(param2,TextFormatLib.format_0xFFF000_18px)) as Label;
         _loc10_.x = 156;
         _loc10_.y = 4;
         _loc10_.width = 60;
         _loc10_.autoSize = TextFieldAutoSize.CENTER;
         this._nowScore = _loc8_.addChild(new Label(param3,TextFormatLib.format_0xFFF000_18px)) as Label;
         this._nowScore.x = 110;
         this._nowScore.y = 40;
         var _loc11_:Label = _loc8_.addChild(new Label(param4,TextFormatLib.format_0xFFF000_18px)) as Label;
         _loc11_.x = 145;
         _loc11_.y = 78;
         var _loc12_:UISprite = this._teamBox.addChild(new UISprite()) as UISprite;
         _loc12_.addChild(UIManager.getUISkin("AttackOnGeneralsTeamTextBG2"));
         _loc12_.x = this._teamBox.width - _loc12_.width >> 1;
         _loc12_.y = this._teamBox.height - 20;
         var _loc13_:UISkin = _loc12_.addChild(UIManager.getUISkin("AttackOnGeneralsTeamTitle6")) as UISkin;
         _loc13_.x = 128;
         _loc13_.y = 3;
         this._receiveTimes = _loc12_.addChild(new Label(param5,TextFormatLib.format_0xFFF000_18px)) as Label;
         this._receiveTimes.x = 274;
         this._receiveTimes.y = 3;
         var _loc14_:Button = _loc12_.addChild(new Button(GL.BUY_TIMES,null,100,UIManager.getMultiUISkin(Texture.BUTTON_BIG))) as Button;
         _loc14_.name = BTN_BUY_TIMES;
         _loc14_.setTextOffset(0,-1);
         _loc14_.visible = Boolean(param6);
         _loc14_.x = _loc12_.width - _loc14_.width >> 1;
         _loc14_.y = _loc12_.height + 10;
         this._help = this._teamLayer.addChild(new UISprite()) as UISprite;
         this._help.addChild(UIManager.getUISkin("AttackOnGeneralsTeamBGHelp"));
         var _loc15_:Label = this._help.addChild(new Label("",TextFormatLib.format_0xFFF000_12px)) as Label;
         _loc15_.x = 6;
         _loc15_.y = 6;
         _loc15_.width = 216;
         _loc15_.wordWrap = true;
         _loc15_.htmlText = param7;
         this._help.x = Core.stgW - this._help.width - 48;
         this._help.y = 180;
      }
      
      public function switchLayer(param1:Boolean) : void
      {
         this._teamLayer.visible = param1;
         this._conscribeHero.visible = !param1;
         if(!param1)
         {
            this._conscribeHero.showScence();
         }
      }
      
      public function updateNowScore(param1:String) : void
      {
         this._nowScore.text = param1;
      }
      
      public function updateReceiveTimes(param1:String) : void
      {
         this._receiveTimes.text = param1;
      }
      
      public function initBuyTimes(param1:Vector.<int>) : void
      {
         this._buyTimes = new BuyTimesComp(param1);
      }
      
      public function openBuyTimes(param1:int, param2:int) : void
      {
         this._buyTimes.setData(param1,param2);
         PopUpCenter.addPopUp(BuyTimesComp.NAME,this._buyTimes,true,true);
      }
      
      public function initTeamList(param1:int) : void
      {
         this._teamList = new Vector.<TeamComp>(param1,true);
         var _loc2_:int = 0;
         while(_loc2_ < param1)
         {
            this._teamList[_loc2_] = this._colBox[0].addChild(new TeamComp()) as TeamComp;
            this._teamList[_loc2_].x = 10;
            this._teamList[_loc2_].y = 30 + _loc2_ * (this._teamList[_loc2_].height + 2);
            this._teamList[_loc2_].visible = false;
            _loc2_++;
         }
         this._dismiss = this._colBox[0].addChild(new Button(GL.DISMISS,null,54,UIManager.getMultiUISkin(Texture.BTN_TOPMENU))) as Button;
         this._dismiss.x = 10;
         this._dismiss.y = 310;
         this._dismiss.setTextOffset(0,-1);
         this._dismiss.name = BTN_DISMISS;
         this._dismiss.visible = false;
         this._pageNav = this._colBox[0].addChild(new PageNavigator()) as PageNavigator;
         this._pageNav.x = 128;
         this._pageNav.y = 310;
      }
      
      public function updateTeamList(param1:Vector.<TeamVO>, param2:int, param3:Boolean) : void
      {
         var _loc4_:* = 0;
         var _loc5_:int = int(param1.length);
         _loc4_ = int(param2 - 1);
         while(_loc4_ > -1)
         {
            if(_loc4_ < _loc5_)
            {
               this._teamList[_loc4_].setData(param1[_loc4_]);
               this._teamList[_loc4_].visible = true;
            }
            else
            {
               this._teamList[_loc4_].visible = false;
            }
            _loc4_--;
         }
         this._dismiss.visible = param3;
      }
      
      public function initMemberInfo(param1:int, param2:Array) : void
      {
         var _loc3_:UISprite = this._colBox[1].addChild(new UISprite()) as UISprite;
         this._restrictionTypeTitle = _loc3_.addChild(new Label(GL.TEAM_RESTRICTION,TextFormatLib.format_0xffb932_12px)) as Label;
         this._restrictionTypeTitle.x = 90;
         this._restrictionTypeTitle.y = 155;
         this._restrictionTypeComboBox = _loc3_.addChild(new ComboBox(80,param2)) as ComboBox;
         this._restrictionTypeComboBox.x = 146;
         this._restrictionTypeComboBox.y = 155;
         this._btnCreat = _loc3_.addChild(new Button(GL.CREATE,null,80)) as Button;
         this._btnCreat.x = 115;
         this._btnCreat.y = 304;
         this._btnCreat.name = BTN_CREAT;
         var _loc4_:UISprite = this._colBox[1].addChild(new UISprite()) as UISprite;
         _loc4_.visible = false;
         var _loc5_:Label = _loc4_.addChild(new Label(GL.NOW_MEMBER_NUM,TextFormatLib.format_0x19f2fa_14px)) as Label;
         _loc5_.x = 75;
         _loc5_.y = 36;
         this._memberNum = _loc4_.addChild(new Label("",TextFormatLib.format_0x19f2fa_14px)) as Label;
         this._memberNum.x = _loc5_.x + _loc5_.textWidth + 5;
         this._memberNum.y = 36;
         this._btnShout = _loc4_.addChild(new ImgButton(UIManager.getMultiUISkin(Texture.BUTTON_SHOUT))) as ImgButton;
         this._btnShout.x = this._memberNum.x + 30;
         this._btnShout.y = 30;
         this._btnShout.name = BTN_SHOUT;
         this._btnShout.setToolTip(GL.INVITE);
         var _loc6_:UISkin = _loc4_.addChild(UIManager.getUISkin(Texture.TEAM_FIGHT_FORCE_ICON)) as UISkin;
         _loc6_.x = 248;
         _loc6_.y = 44;
         this._memberList = new Vector.<MemberComp>(param1,true);
         var _loc7_:int = 0;
         while(_loc7_ < param1)
         {
            this._memberList[_loc7_] = _loc4_.addChild(new MemberComp()) as MemberComp;
            this._memberList[_loc7_].x = 5;
            this._memberList[_loc7_].y = 68 + _loc7_ * (this._memberList[_loc7_].height + 5);
            this._memberList[_loc7_].visible = false;
            _loc7_++;
         }
         this._btnStart = _loc4_.addChild(new Button(GL.START,null,80)) as Button;
         this._btnStart.name = BTN_START;
         this._btnQuit = _loc4_.addChild(new Button(GL.EXIT,null,80)) as Button;
         this._btnStart.x = this._btnQuit.x = 115;
         this._btnStart.y = this._btnQuit.y = 304;
         this._btnQuit.name = BTN_QUIT;
         this._btnStart.visible = this._btnQuit.visible = false;
      }
      
      public function updateMemberInfo(param1:TeamVO, param2:int, param3:Boolean) : void
      {
         var _loc4_:Vector.<MemberVO> = null;
         var _loc5_:* = 0;
         var _loc6_:int = 0;
         if(param1)
         {
            _loc4_ = param1.members;
            this._colBox[1].getChildAt(this._colBox[1].numChildren - 2).visible = false;
            this._colBox[1].getChildAt(this._colBox[1].numChildren - 1).visible = true;
            this._memberNum.text = param1.memberNum;
            _loc6_ = int(_loc4_.length);
            _loc5_ = int(param2 - 1);
            while(_loc5_ > -1)
            {
               if(_loc5_ < _loc6_)
               {
                  this._memberList[_loc5_].setData(_loc4_[_loc5_],param3);
                  this._memberList[_loc5_].visible = true;
               }
               else
               {
                  this._memberList[_loc5_].visible = false;
               }
               _loc5_--;
            }
            this._btnStart.visible = param3;
            this._btnQuit.visible = !param3;
         }
         else
         {
            this._colBox[1].getChildAt(this._colBox[1].numChildren - 2).visible = true;
            this._colBox[1].getChildAt(this._colBox[1].numChildren - 1).visible = false;
         }
      }
      
      public function get pageNav() : PageNavigator
      {
         return this._pageNav;
      }
      
      public function get restrictionTypeComboBox() : ComboBox
      {
         return this._restrictionTypeComboBox;
      }
      
      public function get buyTimes() : BuyTimesComp
      {
         return this._buyTimes;
      }
   }
}

