package bloodybattlepreparemodule.bloodybattleprepareteam.mvc.view.components
{
   import bloodybattlepreparemodule.bloodybattleprepareteam.mvc.controller.DataCommonReadyCommand;
   import bloodybattlepreparemodule.bloodybattleprepareteam.mvc.controller.StartupCommand;
   import bloodybattlepreparemodule.bloodybattleprepareteam.mvc.model.DataProxy;
   import bloodybattlepreparemodule.bloodybattleprepareteam.mvc.model.ServiceProxy;
   import bloodybattlepreparemodule.bloodybattleprepareteam.mvc.view.BloodyBattlePrepareTeamMediator;
   import bloodybattlepreparemodule.utils.GL;
   import bloodybattlepreparemodule.utils.Texture;
   import bloodybattlepreparemodule.vo.MemberVO;
   import bloodybattlepreparemodule.vo.TeamVO;
   import flash.events.Event;
   import flash.text.TextFieldAutoSize;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.comboBox.ComboBox;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import mmo.ui.control.window.PopUpWindow;
   
   public class BloodyBattlePrepareTeamComp extends PopUpWindow
   {
      
      public static const NAME:String = "bloodybattlepreparemodule.bloodybattleprepareteam.mvc.view.components.BloodyBattlePrepareTeamComp";
      
      public static const BTN_CREAT:String = "btnCreat";
      
      public static const BTN_DISMISS:String = "btnDismiss";
      
      public static const BTN_START:String = "btnStart";
      
      public static const BTN_QUIT:String = "btnQuit";
      
      public static const BTN_SHOUT:String = "btnShout";
      
      public static const BTN_EXCHANGE:String = "btnExchange";
      
      public static const BTN_BUY_TIMES:String = "btnBuyTimes";
      
      public static const BTN_ALL_GET:String = "btnAllGet";
      
      public static const BTN_HELP:String = "btnHelpInfo";
      
      private var _facade:AppFacade;
      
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
      
      private var _nowStars:Label;
      
      private var _buyTimes:BuyTimesComp;
      
      private var _receiveTimes:Label;
      
      public function BloodyBattlePrepareTeamComp()
      {
         super(757,420);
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
         this._facade.removeMediator(BloodyBattlePrepareTeamMediator.NAME);
      }
      
      private function _disposeDisplayObject() : void
      {
         if(this._buyTimes)
         {
            this._buyTimes.isLive = false;
            if(this._buyTimes.isShow)
            {
               this._buyTimes.close();
            }
            else
            {
               this._buyTimes.dispose();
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
         title = GL.BLOODY_BATTLE_TITLE;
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
         this._initMVC();
      }
      
      public function initInfo(param1:String, param2:String, param3:String, param4:String, param5:String, param6:String, param7:int) : void
      {
         var _loc8_:Label = this._colBox[0].addChild(new Label(param1,TextFormatLib.format_0xebce82_12px)) as Label;
         _loc8_.x = 10;
         _loc8_.y = 30;
         _loc8_.wordWrap = true;
         _loc8_.width = 180;
         var _loc9_:TitleContentComp = this._colBox[0].addChild(new TitleContentComp(61,26,120,27,GL.TEAM_PLAYER_NUM,param2,TextFormatLib.format_0xebce82_12px,TextFormatLib.format_0xFFED89_12px_center)) as TitleContentComp;
         _loc9_.x = 6;
         _loc9_.y = 150;
         var _loc10_:TitleContentComp = this._colBox[0].addChild(new TitleContentComp(61,26,120,27,GL.BEST,param3,TextFormatLib.format_0xebce82_12px,TextFormatLib.format_0xFFED89_12px_center)) as TitleContentComp;
         _loc10_.x = 6;
         _loc10_.y = 186;
         var _loc11_:UISkin = this._colBox[0].addChild(UIManager.getUISkin(Texture.TEXT_BG)) as UISkin;
         _loc11_.setSize(189,100);
         _loc11_.y = 225;
         this._nowStars = this._colBox[0].addChild(new Label(param4,TextFormatLib.format_0xFFB932_12px)) as Label;
         this._nowStars.x = 0;
         this._nowStars.y = 235;
         this._nowStars.autoSize = TextFieldAutoSize.CENTER;
         this._nowStars.width = this._colBox[0].width;
         var _loc12_:ImgButton = this._colBox[0].addChild(new ImgButton(UIManager.getMultiUISkin(Texture.BTN_EXCHANGE))) as ImgButton;
         _loc12_.x = this._colBox[0].width - _loc12_.width >> 1;
         _loc12_.y = 260;
         _loc12_.name = BTN_EXCHANGE;
         var _loc13_:UISprite = addChild(new UISprite()) as UISprite;
         var _loc14_:Label = _loc13_.addChild(new Label(GL.RECEIVE_TIMES + "：",TextFormatLib.format_0xFFB932_14px)) as Label;
         this._receiveTimes = _loc13_.addChild(new Label(param5,TextFormatLib.format_verdana_0x00a8ff_14px)) as Label;
         var _loc15_:Button = _loc13_.addChild(new Button(GL.BUY_TIMES,null,100,UIManager.getMultiUISkin(Texture.BUTTON_BIG))) as Button;
         _loc15_.name = BTN_BUY_TIMES;
         _loc15_.setTextOffset(0,-1);
         _loc15_.visible = Boolean(param7);
         this._receiveTimes.x = _loc14_.textWidth + 5;
         _loc15_.x = this._receiveTimes.x + this._receiveTimes.textWidth + 15;
         _loc15_.y = -3;
         var _loc16_:Button = _loc13_.addChild(new Button(GL.ONE_KEY,null,80,UIManager.getMultiUISkin(Texture.BUTTON_BIG))) as Button;
         _loc16_.name = BTN_ALL_GET;
         _loc16_.setTextOffset(0,-1);
         _loc16_.x = this._receiveTimes.x + this._receiveTimes.textWidth + 135;
         _loc16_.y = -3;
         var _loc17_:Label = addChild(new Label(param6,TextFormatLib.format_0xFFB932_14px)) as Label;
         _loc17_.x = width - _loc17_.textWidth - 30;
         _loc13_.x = _loc17_.x - _loc13_.width - 30;
         _loc13_.y = _loc17_.y = 385;
      }
      
      public function updateNowStars(param1:String) : void
      {
         this._nowStars.text = param1;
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
         this._pageNav = this._colBox[1].addChild(new PageNavigator()) as PageNavigator;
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
      
      public function updateMemberInfo(param1:TeamVO, param2:int, param3:Boolean) : void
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

