package crossTeamModule.crossdeploy.mvc.view.components
{
   import crossTeamModule.crossdeploy.mvc.controller.StartupCommand;
   import crossTeamModule.crossdeploy.mvc.model.DataProxy;
   import crossTeamModule.crossdeploy.mvc.model.ServiceProxy;
   import crossTeamModule.crossdeploy.mvc.view.CrossServerDeployMediator;
   import crossTeamModule.utils.GL;
   import crossTeamModule.utils.Texture;
   import crossTeamModule.vo.MemberVO;
   import flash.events.Event;
   import flash.text.TextFieldAutoSize;
   import game.data.group.HeroDetailData;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class CrossServerDeployComp extends PopUpWindow
   {
      
      public static const NAME:String = "crossTeamModule.crossdeploy.mvc.view.components.CrossServerDeployComp";
      
      public static const EVENT_DISMISS:String = "eventDismiss";
      
      public static const BTN_FORMATION:String = "btnFormation";
      
      public static const BTN_READY:String = "btnReady";
      
      public static const BTN_CANCEL_READY:String = "btnCancelReady";
      
      public static const BTN_CHANGE_HERO:String = "btnChange";
      
      public static const BTN_ENTER:String = "btnEnter";
      
      private var _facade:AppFacade;
      
      public var firstOpen:Boolean = true;
      
      public var closeTip:String;
      
      private var _myHeroComp:MyHeroComp;
      
      private var _deployBox:UISprite;
      
      private var _readyHeroComp:Vector.<ReadyHeroComp>;
      
      private var _formationComp:FormationComp;
      
      private var _btnFormation:Button;
      
      private var _btnChange:Button;
      
      private var _btnEnter:ImgButton;
      
      private var _btnReady:Button;
      
      private var _btnCancelReady:Button;
      
      private var _inFormation:UISkin;
      
      private var _inFormationLabel:Label;
      
      public var deployTip:Label;
      
      public function CrossServerDeployComp()
      {
         super(630,450);
         isLive = false;
         this._setup();
      }
      
      override public function close() : void
      {
         if(this.firstOpen)
         {
            PopUpCenter.confirmWin(GL.FORMATION_LEAVE,function():void
            {
               dispatchEvent(new Event(EVENT_DISMISS));
            },null,0,true);
         }
         else if(this.closeTip)
         {
            PopUpCenter.confirmWin(this.closeTip,this._superClose,null,0,true);
         }
         else
         {
            this._superClose();
         }
      }
      
      private function _superClose() : void
      {
         super.close();
      }
      
      override public function dispose() : void
      {
         this.kill();
         super.dispose();
      }
      
      public function kill() : void
      {
         this._facade.removeMultiCommand(NoticeConst.CROSSTEAM_BATTLE_PREPARE_DEPLOY_STARTUP);
         this._facade.removeProxy(ServiceProxy.NAME);
         this._facade.removeProxy(DataProxy.NAME);
         this._facade.removeMediator(CrossServerDeployMediator.NAME);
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
         this._facade.registerCommand(NoticeConst.CROSSTEAM_BATTLE_PREPARE_DEPLOY_STARTUP,StartupCommand);
      }
      
      private function _startup() : void
      {
         this._facade.sendNotification(NoticeConst.CROSSTEAM_BATTLE_PREPARE_DEPLOY_STARTUP,this);
      }
      
      private function _initStage(param1:Event = null) : void
      {
         if(param1)
         {
            removeEventListener(Event.ADDED_TO_STAGE,this._initStage);
         }
         setTitleImageData(UIManager.getUISkin(Texture.TITLE_FORMATION).bitmapData);
         this._myHeroComp = addChild(new MyHeroComp()) as MyHeroComp;
         this._myHeroComp.x = 15;
         this._myHeroComp.y = 46;
         this._deployBox = addChild(new UISprite()) as UISprite;
         this._deployBox.x = 160;
         this._deployBox.y = 46;
         var _loc2_:UISkin = this._deployBox.addChild(UIManager.getUISkin(Texture.PANE_BG)) as UISkin;
         _loc2_.setSize(454,378);
         var _loc3_:Label = this._deployBox.addChild(new Label(GL.HERO_FORMATION,TextFormatLib.format_0xebce82_12px)) as Label;
         _loc3_.x = 25;
         _loc3_.y = 2;
         _loc3_.autoSize = TextFieldAutoSize.CENTER;
         _loc3_.width = 400;
         _loc3_.height = 18;
         this._formationComp = this._deployBox.addChild(new FormationComp()) as FormationComp;
         this._formationComp.x = 179;
         this._formationComp.y = 26;
         this.deployTip = this._deployBox.addChild(new Label("",TextFormatLib.format_0x00A8FF_12px)) as Label;
         this.deployTip.x = 179;
         this.deployTip.y = 273;
         this.deployTip.width = 263;
         this.deployTip.wordWrap = true;
         this.deployTip.htmlText = GL.DEPLOY_NEED_TIP;
         this._initMVC();
      }
      
      public function initReadyHero(param1:Vector.<MemberVO>, param2:Vector.<HeroDetailData>) : void
      {
         var _loc3_:int = int(param1.length);
         this._readyHeroComp = new Vector.<ReadyHeroComp>(_loc3_,true);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            this._readyHeroComp[_loc4_] = this._deployBox.addChild(new ReadyHeroComp(param1[_loc4_],Boolean(_loc3_ == 1))) as ReadyHeroComp;
            this._readyHeroComp[_loc4_].x = 12;
            this._readyHeroComp[_loc4_].y = 27 + (this._readyHeroComp[_loc4_].height + 4) * _loc4_;
            if(param1[_loc4_].isSelf && Boolean(param2.length))
            {
               this._readyHeroComp[_loc4_].updateReadyHero(param2,true,true);
            }
            _loc4_++;
         }
      }
      
      public function updateReadyHero(param1:Vector.<MemberVO>, param2:Boolean = true) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:* = int(param1.length - 1);
         while(_loc4_ > -1)
         {
            _loc3_ = !Boolean(param1[_loc4_].heros);
            if(param1[_loc4_].isSelf)
            {
               if(param2)
               {
                  this._myHeroComp.updateEnable(_loc3_);
               }
               else
               {
                  this._myHeroComp.updateEnable(true);
               }
               if(this._btnReady)
               {
                  this._btnReady.visible = _loc3_;
               }
               if(this._btnCancelReady)
               {
                  this._btnCancelReady.visible = !_loc3_;
               }
               if(param1.length > 1 && Boolean(this._btnFormation))
               {
                  this._btnFormation.visible = !_loc3_;
               }
            }
            if(param2)
            {
               this._readyHeroComp[_loc4_].updateReadyHero(param1[_loc4_].heros,param1[_loc4_].isSelf);
            }
            else
            {
               this._readyHeroComp[_loc4_].updateReadyHero(param1[_loc4_].heros,param1[_loc4_].isSelf,false,false);
            }
            _loc4_--;
         }
      }
      
      public function upBTN(param1:Boolean) : void
      {
         var _loc2_:Number = 60;
         var _loc3_:Number = 340;
         if(param1)
         {
            this._btnFormation.enabled = false;
            this._btnCancelReady.enabled = false;
            this._btnFormation.visible = false;
            this._btnCancelReady.visible = false;
            this.deployTip.htmlText = Globalization.getString("crossServerTeam.6");
         }
         else
         {
            this.deployTip.htmlText = Globalization.getString("crossServerTeam.7");
         }
         if(this._btnChange == null)
         {
            this._btnChange = this._deployBox.addChild(new Button(GL.CHANGE_HERO,null,70,UIManager.getMultiUISkin(Texture.BUTTON_BIG))) as Button;
            this._btnChange.name = BTN_CHANGE_HERO;
            this._btnChange.x = _loc2_;
            this._btnChange.y = _loc3_;
         }
         this._btnChange.visible = true;
         this._btnChange.enabled = true;
      }
      
      public function initBTN(param1:Boolean, param2:Boolean) : void
      {
         var _loc3_:Number = 60;
         var _loc4_:Number = 340;
         if(param1)
         {
            this._btnFormation = this._deployBox.addChild(new Button(GL.FORMATION,null,70,UIManager.getMultiUISkin(Texture.BUTTON_BIG))) as Button;
            this._btnFormation.name = BTN_FORMATION;
            this._btnChange = this._deployBox.addChild(new Button(GL.CHANGE_HERO,null,70,UIManager.getMultiUISkin(Texture.BUTTON_BIG))) as Button;
            this._btnChange.name = BTN_CHANGE_HERO;
            this._btnChange.x = _loc3_;
            this._btnChange.y = _loc4_;
            if(param2)
            {
               this._btnReady = this._deployBox.addChild(new Button(GL.READY_HERO,null,70,UIManager.getMultiUISkin(Texture.BUTTON_BIG))) as Button;
               this._btnReady.name = BTN_READY;
               this._btnCancelReady = this._deployBox.addChild(new Button(GL.CANCEL_READY_HERO,null,70,UIManager.getMultiUISkin(Texture.BUTTON_BIG))) as Button;
               this._btnCancelReady.name = BTN_CANCEL_READY;
               this._btnReady.x = _loc3_;
               this._btnCancelReady.x = 20;
               this._btnFormation.x = 98;
               this._btnReady.y = this._btnCancelReady.y = this._btnFormation.y = _loc4_;
               this._btnReady.visible = true;
               this._btnCancelReady.visible = false;
               this._btnFormation.visible = false;
            }
            else
            {
               this._btnFormation.x = _loc3_;
               this._btnFormation.y = _loc4_;
               this._btnFormation.visible = true;
            }
            this._btnChange.visible = false;
            this._btnEnter = this._deployBox.addChild(new ImgButton(UIManager.getMultiUISkin(Texture.ENTER_LEVEL_BTN))) as ImgButton;
            this._btnEnter.x = 225;
            this._btnEnter.y = 309;
            this._btnEnter.name = BTN_ENTER;
            this._btnEnter.visible = false;
         }
         else
         {
            this._btnReady = this._deployBox.addChild(new Button(GL.READY_HERO,null,70,UIManager.getMultiUISkin(Texture.BUTTON_BIG))) as Button;
            this._btnReady.name = BTN_READY;
            this._btnCancelReady = this._deployBox.addChild(new Button(GL.CANCEL_READY_HERO,null,70,UIManager.getMultiUISkin(Texture.BUTTON_BIG))) as Button;
            this._btnCancelReady.name = BTN_CANCEL_READY;
            this._btnReady.x = this._btnCancelReady.x = _loc3_;
            this._btnReady.y = this._btnCancelReady.y = _loc4_;
            this._btnReady.visible = true;
            this._btnCancelReady.visible = false;
            this._inFormation = this._deployBox.addChild(UIManager.getUISkin(Texture.IN_FORMATION)) as UISkin;
            this._inFormation.x = 240;
            this._inFormation.y = 320;
            this._inFormation.visible = false;
         }
         this._inFormationLabel = this._deployBox.addChild(new Label("",TextFormatLib.format_0x00A8FF_12px)) as Label;
         this._inFormationLabel.x = 179;
         this._inFormationLabel.y = 310;
         this._inFormationLabel.width = 263;
         this._inFormationLabel.wordWrap = true;
         this._inFormationLabel.htmlText = GL.DEPLOY_NEED_TIP_1;
         this._inFormationLabel.visible = false;
         if(this.firstOpen)
         {
         }
      }
      
      public function updateFormationState(param1:Boolean, param2:Boolean) : void
      {
         if(param1)
         {
            if(param2)
            {
               if(this.firstOpen)
               {
                  this._btnEnter.visible = true;
               }
               this._btnFormation.visible = false;
               if(this._btnCancelReady)
               {
                  this._btnCancelReady.visible = false;
               }
               this._btnChange.visible = true;
            }
            else
            {
               this._btnEnter.visible = false;
               this._btnFormation.visible = true;
               if(this._btnCancelReady)
               {
                  this._btnCancelReady.visible = true;
               }
               this._btnCancelReady.enabled = true;
               this._btnChange.visible = false;
            }
         }
         else if(param2)
         {
            this._inFormation.visible = this.firstOpen;
            this._btnCancelReady.enabled = false;
         }
         else
         {
            this._inFormation.visible = false;
            this._btnCancelReady.enabled = true;
         }
      }
      
      public function updateFormation() : void
      {
         if(this._inFormationLabel)
         {
            this._inFormationLabel.visible = !this.firstOpen;
         }
         if(Boolean(this._inFormation) && !this.firstOpen)
         {
            this._inFormation.visible = false;
         }
      }
      
      public function get myHeroComp() : MyHeroComp
      {
         return this._myHeroComp;
      }
      
      public function get readyHeroComp() : Vector.<ReadyHeroComp>
      {
         return this._readyHeroComp;
      }
      
      public function get formationComp() : FormationComp
      {
         return this._formationComp;
      }
      
      public function get btnEnter() : ImgButton
      {
         return this._btnEnter;
      }
   }
}

