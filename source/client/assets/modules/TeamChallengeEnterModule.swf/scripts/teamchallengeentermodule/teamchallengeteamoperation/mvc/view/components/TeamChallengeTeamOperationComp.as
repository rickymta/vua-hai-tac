package teamchallengeentermodule.teamchallengeteamoperation.mvc.view.components
{
   import flash.events.Event;
   import flash.text.TextFieldAutoSize;
   import game.data.AbyssCopysData;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.comboBox.ComboBox;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import mmo.ui.control.window.PopUpWindow;
   import teamchallengeentermodule.teamchallengechoosecopy.mvc.view.components.TitleContentComp;
   import teamchallengeentermodule.teamchallengeteamoperation.mvc.controller.DataCommonReadyCommand;
   import teamchallengeentermodule.teamchallengeteamoperation.mvc.controller.StartupCommand;
   import teamchallengeentermodule.teamchallengeteamoperation.mvc.model.DataProxy;
   import teamchallengeentermodule.teamchallengeteamoperation.mvc.model.ServiceProxy;
   import teamchallengeentermodule.teamchallengeteamoperation.mvc.model.vo.MemberVO;
   import teamchallengeentermodule.teamchallengeteamoperation.mvc.model.vo.TeamVO;
   import teamchallengeentermodule.teamchallengeteamoperation.mvc.view.TeamChallengeTeamOperationMediator;
   import teamchallengeentermodule.utils.GL;
   import teamchallengeentermodule.utils.Texture;
   
   public class TeamChallengeTeamOperationComp extends PopUpWindow
   {
      
      public static const BTN_BACK:String = "btnBackTeamChallengeTeamOperationComp";
      
      public static const BTN_CREAT:String = "btnCreatTeamChallengeTeamOperationComp";
      
      public static const BTN_DISMISS:String = "btnDismissTeamChallengeTeamOperationComp";
      
      public static const BTN_START:String = "btnStartTeamChallengeTeamOperationComp";
      
      public static const BTN_QUIT:String = "btnQuitTeamChallengeTeamOperationComp";
      
      public static const BTN_SHOUT:String = "btnShoutTeamChallengeTeamOperationComp";
      
      public static const BTN_BUY_CHALLENGE_TIMES:String = "btnBuyChallengeTimesTeamChallengeTeamOperationComp";
      
      public static const BTN_HELP:String = "btnHelpInfoComp";
      
      public static const BTN_DROP_PREVIEW:String = "btnDropPreviewComp";
      
      private var _facade:AppFacade;
      
      private var _colBox:Vector.<UISprite>;
      
      private var _copyLevel:TitleContentComp;
      
      private var _copyName:TitleContentComp;
      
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
      
      private var _challengeRemainderTimes:Label;
      
      private var _exerciseRemainderTimes:Label;
      
      private var _buyChallengeTimes:BuyChallengeTimesComp;
      
      public function TeamChallengeTeamOperationComp()
      {
         super(757,445);
         isLive = false;
         this._setup();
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
      
      private function _removeMVC() : void
      {
         this._facade.removeMultiCommand(NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_STARTUP,NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_COMMON_READY);
         this._facade.removeProxy(ServiceProxy.NAME);
         this._facade.removeProxy(DataProxy.NAME);
         this._facade.removeMediator(TeamChallengeTeamOperationMediator.NAME);
      }
      
      private function _disposeDisplayObject() : void
      {
         if(this._buyChallengeTimes)
         {
            this._buyChallengeTimes.isLive = false;
            if(this._buyChallengeTimes.isShow)
            {
               this._buyChallengeTimes.close();
            }
            else
            {
               this._buyChallengeTimes.dispose();
            }
         }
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
      
      private function _initMVC() : void
      {
         this._facade = AppFacade.instance;
         this._initController();
         this._startup();
      }
      
      private function _initController() : void
      {
         this._facade.registerCommand(NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_STARTUP,StartupCommand);
         this._facade.registerCommand(NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_COMMON_READY,DataCommonReadyCommand);
      }
      
      private function _startup() : void
      {
         this._facade.sendNotification(NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_STARTUP,this);
      }
      
      private function _initStage(param1:Event = null) : void
      {
         var _loc4_:UISkin = null;
         var _loc5_:Label = null;
         if(param1)
         {
            removeEventListener(Event.ADDED_TO_STAGE,this._initStage);
         }
         setTitleImageData(UIManager.getUISkin(Texture.TITLE_TEAM_OPERATION).bitmapData);
         var _loc2_:Array = [[7,197,GL.COPY_INFO],[208,240,GL.TEAM_LIST],[450,300,GL.TEAM_INFO]];
         var _loc3_:int = 3;
         this._colBox = new Vector.<UISprite>(_loc3_,true);
         var _loc6_:int = 0;
         while(_loc6_ < _loc3_)
         {
            this._colBox[_loc6_] = addChild(new UISprite()) as UISprite;
            this._colBox[_loc6_].x = _loc2_[_loc6_][0];
            this._colBox[_loc6_].y = 35;
            _loc4_ = this._colBox[_loc6_].addChild(UIManager.getUISkin(Texture.PANE_BG)) as UISkin;
            _loc4_.setSize(_loc2_[_loc6_][1],342);
            _loc5_ = this._colBox[_loc6_].addChild(new Label(_loc2_[_loc6_][2],TextFormatLib.format_0xFFB932_12px)) as Label;
            _loc5_.y = 2;
            _loc5_.autoSize = TextFieldAutoSize.CENTER;
            _loc5_.width = _loc2_[_loc6_][1];
            _loc6_++;
         }
         var _loc7_:ImgButton = addChild(new ImgButton(UIManager.getMultiUISkin(Texture.BTN_BUY_CHALLENGE_TIMES))) as ImgButton;
         _loc7_.x = 215;
         _loc7_.y = 385;
         _loc7_.name = BTN_BUY_CHALLENGE_TIMES;
         var _loc8_:Label = addChild(new Label(GL.CHALLENGE_REMAINDER_TIMES,TextFormatLib.format_0xFFB932_14px)) as Label;
         _loc8_.x = _loc7_.x + _loc7_.width + 5;
         this._challengeRemainderTimes = addChild(new Label("",TextFormatLib.format_verdana_0x00a8ff_14px)) as Label;
         this._challengeRemainderTimes.x = _loc8_.x + _loc8_.textWidth + 5;
         _loc8_.y = this._challengeRemainderTimes.y = 397;
         var _loc9_:ImgButton = addChild(new ImgButton(UIManager.getMultiUISkin(Texture.DROP_PREVIEW))) as ImgButton;
         _loc9_.x = 25;
         _loc9_.y = 374;
         _loc9_.name = BTN_DROP_PREVIEW;
         var _loc10_:ImgButton = addChild(new ImgButton(UIManager.getMultiUISkin(Texture.HELP))) as ImgButton;
         _loc10_.x = _loc9_.x + _loc9_.width + 10;
         _loc10_.y = 376;
         _loc10_.name = BTN_HELP;
         this._initMVC();
      }
      
      public function copyInfo(param1:AbyssCopysData) : void
      {
         var _loc3_:UISkin = null;
         var _loc4_:Label = null;
         var _loc5_:UISkin = null;
         var _loc6_:int = 0;
         var _loc12_:UISkin = null;
         var _loc13_:UISkin = null;
         var _loc14_:Label = null;
         var _loc17_:Slot = null;
         var _loc18_:SlotTemplete = null;
         this._copyName = this._colBox[0].addChild(new TitleContentComp(61,26,124,27,GL.COPY_NAME,param1.name,TextFormatLib.format_0xebce82_12px,TextFormatLib.format_0xFFED89_12px_center)) as TitleContentComp;
         this._copyLevel = this._colBox[0].addChild(new TitleContentComp(61,26,124,27,GL.COPY_LV,String(param1.level),TextFormatLib.format_0xebce82_12px,TextFormatLib.format_0x00FF00_12px_center_verdana)) as TitleContentComp;
         this._copyName.x = this._copyLevel.x = 6;
         this._copyName.y = 30;
         this._copyLevel.y = 64;
         var _loc2_:Array = [[98,104,GL.COPY_BOSS],[208,125,GL.PASS_REWARD]];
         _loc6_ = 0;
         while(_loc6_ < 2)
         {
            _loc5_ = this._colBox[0].addChild(UIManager.getUISkin(Texture.TEXT_BG)) as UISkin;
            _loc5_.x = 5;
            _loc5_.y = _loc2_[_loc6_][0];
            _loc5_.setSize(184,_loc2_[_loc6_][1]);
            _loc3_ = this._colBox[0].addChild(UIManager.getUISkin(Texture.TITLE_BG_2)) as UISkin;
            _loc3_.setSize(61,26);
            _loc4_ = this._colBox[0].addChild(new Label(_loc2_[_loc6_][2],TextFormatLib.format_0xebce82_12px)) as Label;
            _loc3_.x = _loc4_.x = 6;
            _loc3_.y = _loc2_[_loc6_][0];
            _loc4_.y = _loc2_[_loc6_][0] + 2;
            _loc6_++;
         }
         var _loc7_:UISprite = this._colBox[0].addChild(new UISprite()) as UISprite;
         _loc7_.x = 10;
         _loc7_.y = 142;
         var _loc8_:UISkin = _loc7_.addChild(UIManager.getUISkin(Texture.ICON_BG)) as UISkin;
         _loc8_.setSize(50,50);
         var _loc9_:Icon = _loc7_.addChild(new Icon()) as Icon;
         _loc9_.setData(param1.bossIconURL);
         var _loc10_:Label = this._colBox[0].addChild(new Label("Lv." + param1.bossLevel + " " + param1.bossName,TextFormatLib.format_0x00FF00_12px)) as Label;
         _loc10_.x = 68;
         _loc10_.y = 124;
         var _loc11_:Label = this._colBox[0].addChild(new Label(param1.bossInfo,TextFormatLib.format_0xebce82_12px)) as Label;
         _loc11_.x = 68;
         _loc11_.y = 142;
         _loc11_.wordWrap = true;
         _loc11_.width = 116;
         var _loc15_:Array = [[235,Texture.BELLY,GL.BELLY,param1.rewardBelly],[258,Texture.EXPERENCE,GL.EXP,param1.rewardExperience]];
         _loc6_ = 0;
         while(_loc6_ < 2)
         {
            _loc12_ = this._colBox[0].addChild(UIManager.getUISkin(Texture.TEXT_BG_4)) as UISkin;
            _loc12_.x = 15;
            _loc12_.y = _loc15_[_loc6_][0];
            _loc12_.setSize(160,20);
            _loc13_ = this._colBox[0].addChild(UIManager.getUISkin(_loc15_[_loc6_][1])) as UISkin;
            _loc13_.x = 22;
            _loc13_.y = _loc15_[_loc6_][0] + 2;
            _loc4_ = this._colBox[0].addChild(new Label(_loc15_[_loc6_][2],TextFormatLib.format_0xffb932_12px)) as Label;
            _loc4_.x = 46;
            _loc4_.y = _loc15_[_loc6_][0];
            _loc14_ = this._colBox[0].addChild(new Label(_loc15_[_loc6_][3],TextFormatLib.format_0x00FF00_12px_verdana)) as Label;
            _loc14_.x = 76;
            _loc14_.y = _loc15_[_loc6_][0];
            _loc6_++;
         }
         var _loc16_:int = int(param1.rewardGoods.length);
         _loc6_ = 0;
         while(_loc6_ < _loc16_)
         {
            _loc17_ = this._colBox[0].addChild(new Slot()) as Slot;
            _loc18_ = new SlotTemplete();
            _loc18_.tempID = param1.rewardGoods[_loc6_][0];
            _loc18_.num = param1.rewardGoods[_loc6_][1];
            _loc17_.setItem(_loc18_,false,false,false,false);
            _loc17_.x = 12 + _loc6_ * 60;
            _loc17_.y = 282;
            _loc6_++;
         }
      }
      
      public function initTeamList(param1:int) : void
      {
         this._teamList = new Vector.<TeamComp>(param1,true);
         var _loc2_:int = 0;
         while(_loc2_ < param1)
         {
            this._teamList[_loc2_] = this._colBox[1].addChild(new TeamComp()) as TeamComp;
            this._teamList[_loc2_].x = 10;
            this._teamList[_loc2_].y = 30 + _loc2_ * (this._teamList[_loc2_].height + 2);
            this._teamList[_loc2_].visible = false;
            _loc2_++;
         }
         this._dismiss = this._colBox[1].addChild(new Button(GL.DISMISS,null,54,UIManager.getMultiUISkin(Texture.BTN_TOPMENU))) as Button;
         this._dismiss.x = 10;
         this._dismiss.y = 310;
         this._dismiss.setTextOffset(0,-1);
         this._dismiss.name = BTN_DISMISS;
         this._dismiss.visible = false;
         var _loc3_:Button = this._colBox[1].addChild(new Button(GL.BACK,null,54,UIManager.getMultiUISkin(Texture.BTN_TOPMENU))) as Button;
         _loc3_.x = 69;
         _loc3_.y = 310;
         _loc3_.setTextOffset(0,-1);
         _loc3_.name = BTN_BACK;
         this._pageNav = this._colBox[1].addChild(new PageNavigator()) as PageNavigator;
         this._pageNav.x = 128;
         this._pageNav.y = 310;
      }
      
      public function teamList(param1:Vector.<TeamVO>, param2:int, param3:Boolean) : void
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
         var _loc3_:UISprite = this._colBox[2].addChild(new UISprite()) as UISprite;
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
         var _loc4_:UISprite = this._colBox[2].addChild(new UISprite()) as UISprite;
         _loc4_.visible = false;
         var _loc5_:Label = _loc4_.addChild(new Label(GL.NOW_MEMBER_NUM,TextFormatLib.format_0x00a8ff_14px)) as Label;
         _loc5_.x = 75;
         _loc5_.y = 40;
         this._memberNum = _loc4_.addChild(new Label("",TextFormatLib.format_0x00a8ff_14px)) as Label;
         this._memberNum.x = _loc5_.x + _loc5_.textWidth + 5;
         this._memberNum.y = 40;
         this._btnShout = _loc4_.addChild(new ImgButton(UIManager.getMultiUISkin(Texture.BUTTON_SHOUT))) as ImgButton;
         this._btnShout.x = this._memberNum.x + 30;
         this._btnShout.y = 35;
         this._btnShout.name = BTN_SHOUT;
         this._btnShout.setToolTip(GL.INVITE);
         var _loc6_:UISkin = _loc4_.addChild(UIManager.getUISkin(Texture.TEAM_FIGHT_FORCE_ICON)) as UISkin;
         _loc6_.x = 245;
         _loc6_.y = 50;
         this._memberList = new Vector.<MemberComp>(param1,true);
         var _loc7_:int = 0;
         while(_loc7_ < param1)
         {
            this._memberList[_loc7_] = _loc4_.addChild(new MemberComp()) as MemberComp;
            this._memberList[_loc7_].x = 5;
            this._memberList[_loc7_].y = 75 + _loc7_ * (this._memberList[_loc7_].height + 5);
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
      
      public function memberInfo(param1:TeamVO, param2:int, param3:Boolean) : void
      {
         var _loc4_:Vector.<MemberVO> = null;
         var _loc5_:* = 0;
         var _loc6_:int = 0;
         if(param1)
         {
            _loc4_ = param1.members;
            this._colBox[2].getChildAt(this._colBox[2].numChildren - 2).visible = false;
            this._colBox[2].getChildAt(this._colBox[2].numChildren - 1).visible = true;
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
            this._colBox[2].getChildAt(this._colBox[2].numChildren - 2).visible = true;
            this._colBox[2].getChildAt(this._colBox[2].numChildren - 1).visible = false;
         }
      }
      
      public function initBuyChallengeTimes(param1:int) : void
      {
         this._buyChallengeTimes = new BuyChallengeTimesComp(param1);
      }
      
      public function openBuyChallengeTimes(param1:int) : void
      {
         this._buyChallengeTimes.setData(param1);
         PopUpCenter.addPopUp(BuyChallengeTimesComp.NAME,this._buyChallengeTimes,true,true);
      }
      
      public function setRemainderTimes(param1:String, param2:String) : void
      {
         this._challengeRemainderTimes.text = param1;
      }
      
      public function get pageNav() : PageNavigator
      {
         return this._pageNav;
      }
      
      public function get restrictionTypeComboBox() : ComboBox
      {
         return this._restrictionTypeComboBox;
      }
      
      public function get buyChallengeTimes() : BuyChallengeTimesComp
      {
         return this._buyChallengeTimes;
      }
   }
}

