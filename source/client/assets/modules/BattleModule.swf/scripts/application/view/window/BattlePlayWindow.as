package application.view.window
{
   import application.model.BattleDataProxy;
   import application.view.BattleInfoMediator;
   import application.view.components.AlertInfo;
   import application.view.components.BattleButton;
   import battleConfig.BattleConfiger;
   import battleConfig.BattleNotificationsNames;
   import controler.ActionFactory;
   import controler.FightCommandParser;
   import controler.animation.EVENT_NAME;
   import controler.animation.baseAction.IAction;
   import controler.animation.control.AbActionRunner;
   import display.BenchMovieClip;
   import display.DelayCall;
   import display.PlayerRole;
   import display.RenderManager;
   import display.UserInfoToolTip;
   import display.grid.BattleGrid;
   import display.grid.Parallelogram;
   import flash.display.Bitmap;
   import flash.events.Event;
   import flash.events.IEventDispatcher;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.system.System;
   import game.data.*;
   import game.manager.ParaEvent;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.Config;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import model.GameResultModel;
   import model.PlayerListModel;
   import model.PlayerModel;
   import mx.utils.StringUtil;
   import sourceManager.SourceManager;
   import util.DisplayHelper;
   import util.Globalization;
   
   public final class BattlePlayWindow extends AbstractWindow
   {
      
      private var _commandData:FightCommandParser = new FightCommandParser();
      
      private var _battleData:Object;
      
      private var _playerToolTip:UserInfoToolTip;
      
      private var _grid:BattleGrid;
      
      private var _underAnimationCanvas:UISprite;
      
      private var _warCanvas:UISprite;
      
      private var _animationCanvas:UISprite;
      
      private var _magicCanvas:UISprite;
      
      private var _userInfoCanvas:UISprite;
      
      private var _backImg:UISprite;
      
      private var _killBarLayer:UISprite;
      
      private var _gridLayer:UISprite;
      
      private var _button:BattleButton;
      
      private var _speedUpButton:BattleButton;
      
      private var _showGridButton:BattleButton;
      
      private var _effectControlButton:BattleButton;
      
      private var _switchBg:BattleButton;
      
      private var _jumpToGameOver:BattleButton;
      
      private var _copyBattleRUL:BattleButton;
      
      private var _sendBattleToChatBtn:BattleButton;
      
      private var _debugButton:BattleButton;
      
      private var _readyToExit:Boolean;
      
      private var _running:Boolean;
      
      private var _showGrid:Boolean;
      
      private var _img:uint = 0;
      
      private var _battlePlayEnd:Boolean;
      
      private var _useViewRound:Boolean = false;
      
      private var _isNormalSpeed:Boolean = true;
      
      private var _frameRateChanged:Boolean;
      
      private var _currentAction:IAction;
      
      private var _viewRound:int = 2;
      
      private var _secondBornNum:int = 0;
      
      public function BattlePlayWindow()
      {
         super();
         Core.stg.addEventListener("battleRound",this.onRound);
      }
      
      protected function onRound(param1:Event) : void
      {
         this._useViewRound = true;
         this._viewRound = int(param1["para"]);
      }
      
      override public function show() : void
      {
         this._battlePlayEnd = false;
         this.build();
         this._backImg = new UISprite();
         this._backImg.mouseChildren = false;
         this._backImg.mouseEnabled = false;
         this.addChild(this._backImg);
         SourceManager.instance.backGroundCanvas = this._backImg;
         if(Boolean(SourceManager.instance.imgManager) && SourceManager.instance.imgManager.backGround != null)
         {
            this._backImg.dispose();
            this._backImg.addChild(new Bitmap(SourceManager.instance.imgManager.backGround));
         }
         else
         {
            this.addBackGroundWithIndex();
         }
         this._gridLayer = new UISprite();
         this._gridLayer.mouseChildren = false;
         this._gridLayer.mouseEnabled = false;
         this.addChild(this._gridLayer);
         this._grid = SourceManager.instance.grid;
         this._underAnimationCanvas = new UISprite();
         this._warCanvas = new UISprite();
         this._killBarLayer = new UISprite();
         this._magicCanvas = new UISprite();
         this._userInfoCanvas = new UISprite();
         this._animationCanvas = new UISprite();
         this.addChild(this._underAnimationCanvas);
         this.addChild(this._warCanvas);
         this.addChild(this._animationCanvas);
         this.addChild(this._magicCanvas);
         this.addChild(this._userInfoCanvas);
         this.addChild(this._killBarLayer);
         this._underAnimationCanvas.mouseChildren = false;
         this._underAnimationCanvas.mouseEnabled = false;
         this._magicCanvas.mouseChildren = false;
         this._magicCanvas.mouseEnabled = false;
         this._killBarLayer.mouseChildren = false;
         this._killBarLayer.mouseEnabled = false;
         this._animationCanvas.mouseChildren = false;
         this._animationCanvas.mouseEnabled = false;
         SourceManager.instance.commandData = this._commandData;
         SourceManager.instance.underAnimationLayer = this._underAnimationCanvas;
         SourceManager.instance.warLayer = this._warCanvas;
         SourceManager.instance.killBarLayer = this._killBarLayer;
         SourceManager.instance.magicLayer = this._magicCanvas;
         SourceManager.instance.userInfoLayer = this._userInfoCanvas;
         SourceManager.instance.animationCanvas = this._animationCanvas;
         this.onBuffComplete();
         if(Boolean(this._switchBg && SourceManager.instance.debug == true) || Boolean(SourceManager.onLineDebug) || Boolean(Config.battelDebug))
         {
            this._switchBg.visible = true;
         }
         else
         {
            this._switchBg.visible = false;
         }
         this.setUI();
         this.refreshUIPosition();
         AppFacade.instance.sendNotification(NoticeConst.STAGE_RESIZE);
      }
      
      private function build() : void
      {
         var _loc1_:BattleDataProxy = AppFacade.instance.retrieveProxy(BattleDataProxy.NAME) as BattleDataProxy;
         if(_loc1_)
         {
            if(_loc1_.musicid > 0)
            {
               AppFacade.instance.sendNotification(NoticeConst.PLAY_BGM,{"name":_loc1_.musicid});
            }
         }
      }
      
      private function onBuffComplete(param1:Event = null) : void
      {
         this._effectControlButton = new BattleButton(Globalization.getString("battle.26"),90);
         this.addChild(this._effectControlButton);
         this._effectControlButton.addEventListener(MouseEvent.CLICK,this.handleEffectChontrol);
         this._effectControlButton.x = Core.stgW - 100;
         this._effectControlButton.y = Core.stgH - 30;
         this._speedUpButton = new BattleButton(Globalization.getString("battle.27"),80);
         this.addChild(this._speedUpButton);
         this._speedUpButton.addEventListener(MouseEvent.CLICK,this.handleSpeedUp);
         this._speedUpButton.x = this._effectControlButton.x - this._speedUpButton.width - 10;
         this._speedUpButton.y = Core.stgH - 30;
         this._jumpToGameOver = new BattleButton(Globalization.getString("battle.28"),80);
         this.addChild(this._jumpToGameOver);
         this._jumpToGameOver.addEventListener(MouseEvent.CLICK,this.onJumpToGameOver);
         this._jumpToGameOver.x = this._speedUpButton.x - this._jumpToGameOver.width - 10;
         this._jumpToGameOver.y = Core.stgH - 30;
         this._sendBattleToChatBtn = new BattleButton(Globalization.getString("battle.29"),90);
         this.addChild(this._sendBattleToChatBtn);
         this._sendBattleToChatBtn.x = Core.stgW * 0.59;
         this._sendBattleToChatBtn.y = Core.stgH - 30;
         this._sendBattleToChatBtn.addEventListener(MouseEvent.CLICK,this.onSendBattleToChat);
         this._copyBattleRUL = new BattleButton(Globalization.getString("battle.30"),90);
         this.addChild(this._copyBattleRUL);
         this._copyBattleRUL.x = this._sendBattleToChatBtn.x - this._sendBattleToChatBtn.width - 10;
         this._copyBattleRUL.y = Core.stgH - 30;
         this._copyBattleRUL.addEventListener(MouseEvent.CLICK,this.onCopyURLClick);
         this._switchBg = new BattleButton("切换背景",80);
         this.addChild(this._switchBg);
         this._switchBg.addEventListener(MouseEvent.CLICK,this.handleSwichBG);
         this._switchBg.x = this._copyBattleRUL.x - this._copyBattleRUL.width - 10;
         this._switchBg.y = Core.stgH - 30;
         this._showGridButton = new BattleButton("显示网格",80);
         this.addChild(this._showGridButton);
         this._showGridButton.addEventListener(MouseEvent.CLICK,this.handleShowGrid);
         this._showGridButton.x = 0;
         this._showGridButton.y = Core.stgH - 30;
         this._showGridButton.visible = false;
         this._button = new BattleButton("退出战斗测试",90);
         this.addChild(this._button);
         this._button.addEventListener(MouseEvent.CLICK,this.onExit);
         this._button.x = this._switchBg.x - this._switchBg.width - 10;
         this._button.y = Core.stgH - 30;
         this._button.visible = false;
         this._debugButton = new BattleButton(Globalization.getString("battle.31"),90);
         this.addChild(this._debugButton);
         this._debugButton.x = this._sendBattleToChatBtn.x + this._sendBattleToChatBtn.width + 10;
         this._debugButton.y = this._sendBattleToChatBtn.y;
         this._debugButton.addEventListener(MouseEvent.CLICK,this.onClipBoard);
         this.addPlayersUI(this._battleData);
         AppFacade.instance.registerMediator(new BattlePlayWindowMediator(this));
         this.envisable();
      }
      
      private function addPlayersUI(param1:Object) : void
      {
         var _loc2_:Vector.<PlayerModel> = null;
         var _loc3_:uint = 0;
         var _loc4_:uint = 0;
         var _loc5_:PlayerRole = null;
         if(param1)
         {
            param1 && (this._battleData = param1);
            this._commandData.battleData = this._battleData.battle as Array;
            _loc2_ = PlayerListModel.instance.playerList;
            _loc3_ = _loc2_.length;
            _loc2_.sort(this.sortFunction);
            PlayerListModel.instance.startListen();
            _loc4_ = 0;
            while(_loc4_ < _loc3_)
            {
               if(!(_loc2_[_loc4_] as PlayerModel).isBench)
               {
                  _loc5_ = _loc2_[_loc4_].playerUI;
                  this._warCanvas.addChild(_loc5_);
                  _loc5_.position.deepStart = this._warCanvas.getChildIndex(_loc5_);
                  RenderManager.instance.addToRenderList(_loc5_);
               }
               _loc4_++;
            }
            if(this._playerToolTip)
            {
               this._playerToolTip.dispose();
               this._playerToolTip = null;
            }
            this._isNormalSpeed = !BattleConfiger.isdoubleSpeed;
            if(BattleConfiger.isdoubleSpeed)
            {
               this._speedUpButton.text = Globalization.getString("battle.33");
               RenderManager.instance.speedUp = true;
            }
            else
            {
               this._speedUpButton.text = Globalization.getString("battle.34");
               RenderManager.instance.speedUp = false;
            }
            RenderManager.instance.startRender();
            if(BattleConfiger.showAnimation)
            {
               this._effectControlButton.text = Globalization.getString("battle.26");
            }
            else
            {
               this._effectControlButton.text = Globalization.getString("battle.32");
            }
            this._playerToolTip = new UserInfoToolTip();
            this._playerToolTip.start();
            return;
         }
         PopUpCenter.addPopUp("alertInfo",new AlertInfo("socket data Error"),true,true);
         throw new Error("socket data Error!!");
      }
      
      private function sortFunction(param1:PlayerModel, param2:PlayerModel) : int
      {
         if(param1.playerUI.position.deep >= param2.playerUI.position.deep)
         {
            return -1;
         }
         return 1;
      }
      
      private function setUI() : void
      {
         if(!(Boolean(Config.battelDebug) || SourceManager.onLineDebug))
         {
            this._button.visible = false;
            this._debugButton.visible = false;
            this._showGridButton.visible = false;
            if(!BattleConfiger.getInstance().battlePara.isChallenged)
            {
               this._jumpToGameOver.visible = false;
            }
            else
            {
               this._jumpToGameOver.visible = true;
               this._switchBg.visible = false;
            }
         }
         var _loc1_:BattleDataProxy = AppFacade.instance.retrieveProxy(BattleDataProxy.NAME) as BattleDataProxy;
         if(Boolean(BattleConfiger.getInstance().battlePara.isRecord) && Boolean(_loc1_) && _loc1_.gameResult.type == GameResultModel.TYPE_ARENA)
         {
            this._jumpToGameOver.visible = true;
         }
         if(_loc1_.gameResult.type == GameResultModel.TYPE_COPY)
         {
            this._jumpToGameOver.visible = true;
         }
         if(_loc1_.gameResult.type == GameResultModel.TYPE_KA_PAI)
         {
            this._sendBattleToChatBtn.visible = false;
         }
         if(_loc1_.gameResult.type == GameResultModel.TYPE_FANKANG || _loc1_.gameResult.type == GameResultModel.TYPE_HARBOR || _loc1_.gameResult.type == GameResultModel.TYPE_RESOURCE || _loc1_.gameResult.type == GameResultModel.TYPE_TREASURE || _loc1_.gameResult.type == GameResultModel.TYPE_VASSAL || _loc1_.gameResult.type == GameResultModel.STRONG_WORLD_FIGHT)
         {
            this._jumpToGameOver.visible = true;
         }
         if(SourceManager.record == true)
         {
            this._jumpToGameOver.visible = true;
            this._switchBg.visible = false;
            this._copyBattleRUL.visible = false;
            this._sendBattleToChatBtn.visible = false;
         }
      }
      
      private function envisable() : void
      {
      }
      
      protected function onCopyURLClick(param1:MouseEvent) : void
      {
         var _loc2_:BattleDataProxy = AppFacade.instance.retrieveProxy(BattleDataProxy.NAME) as BattleDataProxy;
         if(Boolean(_loc2_) && Boolean(_loc2_.gameResult) && _loc2_.gameResult.type == GameResultModel.PUSH_TOWER)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("push.13"),
               "point":new Point((Core.stgW >> 1) - 40,Core.stgH >> 1)
            });
            return;
         }
         if(_loc2_ != null && !SourceManager.record)
         {
            System.setClipboard(_loc2_.battleRecordURL);
         }
      }
      
      protected function onSendBattleToChat(param1:MouseEvent) : void
      {
         var _loc3_:String = null;
         var _loc2_:BattleDataProxy = AppFacade.instance.retrieveProxy(BattleDataProxy.NAME) as BattleDataProxy;
         if(Boolean(_loc2_) && Boolean(_loc2_.gameResult) && _loc2_.gameResult.type == GameResultModel.PUSH_TOWER)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("push.14"),
               "point":new Point((Core.stgW >> 1) - 40,Core.stgH >> 1)
            });
            return;
         }
         if(_loc2_)
         {
            _loc3_ = BattleConfiger.getInstance().battlePara.brid;
            AppFacade.instance.sendNotification(NoticeConst.CHAT_SHOWBATTLE,{
               "id":_loc3_,
               "src":_loc2_.playerTeamModel.teamName,
               "target":_loc2_.armyTeamModel.teamName
            });
         }
      }
      
      protected function onClipBoard(param1:MouseEvent) : void
      {
         var _loc2_:BattleDataProxy = AppFacade.instance.retrieveProxy(BattleDataProxy.NAME) as BattleDataProxy;
         if(_loc2_)
         {
            System.setClipboard(BattleConfiger.getInstance().battlePara.traceInfo());
         }
      }
      
      protected function handleSwichBG(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         this.addBackGroundWithIndex();
      }
      
      private function addBackGroundWithIndex() : void
      {
         this._img %= SourceManager.instance.imgManager.totalimgNumber;
         var _loc1_:Bitmap = new Bitmap(SourceManager.instance.imgManager.indexBitmapData(this._img));
         while(this._backImg.numChildren > 0)
         {
            this._backImg.removeChildAt(0);
         }
         this._backImg.addChild(_loc1_);
         ++this._img;
      }
      
      protected function handleEffectChontrol(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         BattleConfiger.showAnimation = !BattleConfiger.showAnimation;
         if(BattleConfiger.showAnimation)
         {
            this._effectControlButton.text = Globalization.getString("battle.26");
         }
         else
         {
            this._effectControlButton.text = Globalization.getString("battle.32");
         }
      }
      
      protected function handleShowGrid(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         if(!this._showGrid)
         {
            this._grid.showGrid(this._gridLayer);
            this._showGridButton.text = "隐藏网格";
         }
         else
         {
            this._gridLayer.graphics.clear();
            while(this._gridLayer.numChildren > 0)
            {
               this._gridLayer.removeChildAt(0);
            }
            this._showGridButton.text = "显示网格";
         }
         this._showGrid = !this._showGrid;
      }
      
      protected function handleSpeedUp(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         this._frameRateChanged = true;
         if(!RenderManager.instance.speedUp)
         {
            this._isNormalSpeed = !this._isNormalSpeed;
            RenderManager.instance.speedUp = true;
            RenderManager.instance.startRender();
            this._speedUpButton.text = Globalization.getString("battle.33");
         }
         else
         {
            this._isNormalSpeed = !this._isNormalSpeed;
            this._speedUpButton.text = Globalization.getString("battle.34");
            RenderManager.instance.speedUp = false;
            RenderManager.instance.startRender();
         }
         BattleConfiger.isdoubleSpeed = !this._isNormalSpeed;
      }
      
      protected function onJumpToGameOver(param1:MouseEvent) : void
      {
         var curBattleInfo:BattleInfoMediator = null;
         var roundLimit:int = 0;
         var roundL:int = 0;
         var vipStr:String = null;
         var event:MouseEvent = param1;
         var proxy:BattleDataProxy = AppFacade.instance.retrieveProxy(BattleDataProxy.NAME) as BattleDataProxy;
         if(proxy.gameResult.type == GameResultModel.TYPE_COPY)
         {
            if(BattleConfiger.getInstance().battlePara.isChallenged)
            {
               this.sendEndBattleEvent();
               return;
            }
            curBattleInfo = AppFacade.instance.retrieveMediator(BattleInfoMediator.NAME) as BattleInfoMediator;
            roundLimit = int(XmlManager.vipConfing.vip.(@level == MainData.getInstance().userData.vip)[0].@skipCopy);
            if(curBattleInfo)
            {
               if(curBattleInfo.curRoundNum >= roundLimit)
               {
                  this.sendEndBattleEvent();
                  return;
               }
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":StringUtil.substitute(Globalization.getString("townTeamFight.9"),roundLimit),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
         }
         else if(proxy.gameResult.type == GameResultModel.STRONG_WORLD_FIGHT)
         {
            if(!BattleConfiger.getInstance().battlePara.isChallenged)
            {
               roundL = int(XmlManager.vipConfing.vip.(@level == MainData.getInstance().userData.vip)[0].@strongskip);
               vipStr = XmlManager.strongWorldXml.children()[0].@hint;
               if(roundL == 0)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":vipStr,
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               this.sendEndBattleEvent();
               return;
            }
            this.sendEndBattleEvent();
            return;
         }
         this.sendEndBattleEvent();
      }
      
      private function sendEndBattleEvent() : void
      {
         RenderManager.instance.stopRender();
         this._battlePlayEnd = true;
         var _loc1_:BattlePlayWindowMediator = AppFacade.instance.retrieveMediator(BattlePlayWindowMediator.NAME) as BattlePlayWindowMediator;
         if(_loc1_)
         {
            _loc1_.sendNotification(BattleNotificationsNames.BATTLE_ANIMATION_END);
         }
      }
      
      protected function onExit(param1:MouseEvent) : void
      {
         if(!this._running)
         {
            this.dispose();
         }
         if(this._currentAction)
         {
            (this._currentAction as AbActionRunner).removeEventListener(EVENT_NAME.BASE_ACTION_END,this.oneActionPlayEnd);
            this._currentAction.dispose();
            this.jumpToBattleConfigPage();
         }
         this._readyToExit = true;
      }
      
      private function battleAnimationEnd() : void
      {
         var _loc1_:BattlePlayWindowMediator = null;
         if(!this._battlePlayEnd)
         {
            this._battlePlayEnd = true;
            _loc1_ = AppFacade.instance.retrieveMediator(BattlePlayWindowMediator.NAME) as BattlePlayWindowMediator;
            if(_loc1_)
            {
               _loc1_.sendNotification(BattleNotificationsNames.BATTLE_ANIMATION_END);
            }
         }
      }
      
      private function jumpToBattleConfigPage() : void
      {
         var _loc1_:BattlePlayWindowMediator = AppFacade.instance.retrieveMediator(BattlePlayWindowMediator.NAME) as BattlePlayWindowMediator;
         if(_loc1_)
         {
            _loc1_.sendNotification(BattleNotificationsNames.BATTLE_JUMP_TO_CONFIG_BATTTEL);
         }
      }
      
      private function oneActionPlayEnd(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Array = null;
         var _loc4_:Array = null;
         var _loc5_:DelayCall = null;
         if(!this._readyToExit)
         {
            this._running = false;
            (param1.target as AbActionRunner).dispose();
            (param1.target as AbActionRunner).removeEventListener(EVENT_NAME.BASE_ACTION_END,this.oneActionPlayEnd);
            this._secondBornNum = 0;
            _loc2_ = false;
            _loc3_ = this._commandData.getBenchInfo();
            if(_loc3_)
            {
               this._secondBornNum += _loc3_.length;
               _loc2_ = true;
               this.addBenchPlayer(_loc3_);
            }
            _loc4_ = this._commandData.getRebornInfo();
            if(_loc4_)
            {
               this._secondBornNum += _loc4_.length;
               _loc2_ = true;
               this.addRebornPlayer(_loc4_);
            }
            if(_loc2_)
            {
               return;
            }
            AppFacade.instance.sendNotification(BattleNotificationsNames.BATTLE_ONE_HERO_ROUND_END);
         }
         else
         {
            _loc5_ = new DelayCall();
            _loc5_.setItem(15,this.battleAnimationEnd);
            RenderManager.instance.addToRenderList(_loc5_);
         }
      }
      
      protected function secondBornPreEnd(param1:Event) : void
      {
         var _loc4_:int = 0;
         var _loc2_:BenchMovieClip = param1.target as BenchMovieClip;
         var _loc3_:PlayerRole = _loc2_.toPlayerUI;
         if(_loc3_)
         {
            _loc3_.visible = true;
            _loc4_ = int(_loc3_.position.deepStart);
            if(this._warCanvas.numChildren <= _loc4_)
            {
               this._warCanvas.addChild(_loc3_);
            }
            else
            {
               this._warCanvas.addChildAt(_loc3_,_loc4_);
            }
            RenderManager.instance.addToRenderList(_loc3_);
         }
      }
      
      private function secondBornComplete(param1:Event) : void
      {
         --this._secondBornNum;
         param1.stopImmediatePropagation();
         var _loc2_:BenchMovieClip = param1.target as BenchMovieClip;
         var _loc3_:PlayerRole = _loc2_.toPlayerUI;
         if(_loc2_)
         {
            RenderManager.instance.removeFromRenderList(_loc2_);
            _loc2_.removeEventListener(_loc2_.EVENT_PRE_END,this.secondBornPreEnd);
            _loc2_.removeEventListener(_loc2_.EVENT_END,this.secondBornComplete);
            if(_loc2_.parent)
            {
               _loc2_.parent.removeChild(_loc2_);
            }
            _loc2_.dispose();
            _loc2_ = null;
         }
         AppFacade.instance.sendNotification(BattleNotificationsNames.ADD_BENCH_TO_FORMATION,_loc3_.uid);
         if(this._secondBornNum <= 0)
         {
            AppFacade.instance.sendNotification(BattleNotificationsNames.BATTLE_ONE_HERO_ROUND_END);
         }
      }
      
      public function replay() : void
      {
         this._battlePlayEnd = false;
         SourceManager.instance.round = 1;
         if(this._currentAction)
         {
            (this._currentAction as AbActionRunner).removeEventListener(EVENT_NAME.BASE_ACTION_END,this.oneActionPlayEnd);
            this._currentAction.dispose();
            this._currentAction = null;
         }
         this._jumpToGameOver.visible = true;
         this.addPlayersUI(this._battleData);
         this._running = false;
         this._readyToExit = false;
         AppFacade.instance.sendNotification(BattleNotificationsNames.BATTLE_ONE_HERO_ROUND_END);
      }
      
      public function refreshUIPosition() : void
      {
         if(Core.stgW <= Core.baseStgW)
         {
            this._effectControlButton.x = Core.stgW - 100;
            this._effectControlButton.y = Core.stgH - 30;
            this._speedUpButton.x = this._effectControlButton.x - this._speedUpButton.width - 10;
            this._speedUpButton.y = Core.stgH - 30;
            this._jumpToGameOver.x = this._speedUpButton.x - this._jumpToGameOver.width - 10;
            this._jumpToGameOver.y = Core.stgH - 30;
            this._sendBattleToChatBtn.x = Core.stgW * 0.59;
            this._sendBattleToChatBtn.y = Core.stgH - 30;
            this._showGridButton.x = 0;
            this._showGridButton.y = Core.stgH - 30;
            this._switchBg.x = this._showGridButton.x + this._showGridButton.width + 10;
            this._switchBg.y = Core.stgH - 30;
            this._debugButton.x = this._sendBattleToChatBtn.x + this._sendBattleToChatBtn.width + 10;
            this._debugButton.y = this._sendBattleToChatBtn.y;
            this._copyBattleRUL.x = this._sendBattleToChatBtn.x - this._sendBattleToChatBtn.width - 10;
            this._copyBattleRUL.y = Core.stgH - 30;
         }
         else
         {
            this._effectControlButton.x = Core.stgW - 90 - 10;
            this._effectControlButton.y = Core.stgH - 25;
            this._speedUpButton.x = this._effectControlButton.x - this._speedUpButton.width - 10;
            this._speedUpButton.y = Core.stgH - 25;
            this._jumpToGameOver.x = this._speedUpButton.x - this._jumpToGameOver.width - 10;
            this._jumpToGameOver.y = Core.stgH - 25;
            this._sendBattleToChatBtn.x = Core.stgW * 0.59;
            this._sendBattleToChatBtn.y = Core.stgH - 25;
            this._showGridButton.x = 0;
            this._showGridButton.y = Core.stgH - 25;
            this._switchBg.x = this._copyBattleRUL.x - this._copyBattleRUL.width - 10;
            this._switchBg.y = Core.stgH - 25;
            this._debugButton.x = this._sendBattleToChatBtn.x + this._sendBattleToChatBtn.width + 10;
            this._debugButton.y = this._sendBattleToChatBtn.y;
            this._copyBattleRUL.x = this._sendBattleToChatBtn.x - this._sendBattleToChatBtn.width - 10;
            this._copyBattleRUL.y = Core.stgH - 25;
         }
      }
      
      public function generateNextAction() : void
      {
         var _loc1_:ParaEvent = null;
         if(!this._running && !this._readyToExit)
         {
            if(Boolean(this._useViewRound) && Boolean(this._commandData) && this._commandData.next >= this._viewRound)
            {
               while(!this._commandData.finished)
               {
                  this._commandData.startParse();
               }
            }
            if(Boolean(this._commandData) && !this._commandData.finished)
            {
               if(this._useViewRound)
               {
                  while(this._commandData.next != this._viewRound)
                  {
                     this._commandData.startParse();
                  }
               }
               else
               {
                  this._commandData.startParse();
               }
               _loc1_ = new ParaEvent("onBattleRound",this._commandData.next + "/" + this._commandData.battleData.length);
               Core.stg.dispatchEvent(_loc1_);
               this._currentAction = ActionFactory.instance.generateActions(this._commandData.attADT,this._commandData.defenseADTList);
            }
            else
            {
               this._currentAction = null;
            }
            AppFacade.instance.sendNotification(BattleNotificationsNames.BATTLE_ROUND_CHANGE,this._commandData.round);
            if(this._commandData)
            {
               SourceManager.instance.round = this._commandData.round;
            }
         }
      }
      
      public function runNextAction() : void
      {
         var _loc1_:DelayCall = null;
         if(!this._running && !this._readyToExit)
         {
            if(Boolean(this._commandData) && Boolean(this._currentAction))
            {
               this._running = true;
               (this._currentAction as IEventDispatcher).addEventListener(EVENT_NAME.BASE_ACTION_END,this.oneActionPlayEnd);
               this._currentAction.start();
            }
            else
            {
               _loc1_ = new DelayCall();
               _loc1_.setItem(15,this.battleAnimationEnd);
               RenderManager.instance.addToRenderList(_loc1_);
            }
         }
      }
      
      public function addBenchPlayer(param1:Array) : void
      {
         var _loc2_:Object = null;
         var _loc3_:PlayerModel = null;
         var _loc5_:Array = null;
         var _loc6_:int = 0;
         var _loc7_:Parallelogram = null;
         var _loc8_:BenchMovieClip = null;
         var _loc9_:PlayerRole = null;
         var _loc10_:int = 0;
         if(!param1)
         {
            return;
         }
         var _loc4_:Vector.<PlayerModel> = new Vector.<PlayerModel>();
         for each(_loc2_ in param1)
         {
            _loc3_ = PlayerListModel.instance.indexPlayer(_loc2_.id);
            if(_loc3_)
            {
               _loc3_.indexInTeam = _loc2_.pos;
               _loc5_ = PlayerListModel.instance.teamAList;
               _loc6_ = _loc5_.indexOf(_loc2_.id) != -1 ? 1 : 2;
               if(_loc6_ == 1)
               {
                  _loc7_ = this._grid.indexTeamAInfo(_loc2_.pos);
               }
               else
               {
                  _loc7_ = this._grid.indexTeamBInfo(_loc2_.pos);
               }
               _loc7_.playerID = _loc2_.id;
               _loc3_.postion = _loc7_;
               _loc4_.push(_loc3_);
            }
         }
         for each(_loc3_ in _loc4_)
         {
            _loc8_ = _loc3_.benchBornEffect;
            if(_loc8_)
            {
               _loc8_.addEventListener(_loc8_.EVENT_PRE_END,this.secondBornPreEnd);
               _loc8_.addEventListener(_loc8_.EVENT_END,this.secondBornComplete);
               _loc9_ = _loc3_.playerUI;
               _loc8_.toPlayerUI = _loc9_;
               _loc10_ = int(_loc9_.position.deepStart);
               if(this._warCanvas.numChildren <= _loc10_)
               {
                  this._warCanvas.addChild(_loc8_);
               }
               else
               {
                  this._warCanvas.addChildAt(_loc8_,_loc10_);
               }
               RenderManager.instance.addToRenderList(_loc8_);
            }
         }
      }
      
      public function addRebornPlayer(param1:Array) : void
      {
         var _loc2_:Object = null;
         var _loc3_:PlayerModel = null;
         var _loc4_:PlayerRole = null;
         var _loc5_:int = 0;
         var _loc6_:BenchMovieClip = null;
         if(!param1)
         {
            return;
         }
         for each(_loc2_ in param1)
         {
            _loc3_ = PlayerListModel.instance.indexPlayer(_loc2_.id);
            if(_loc3_)
            {
               _loc3_.setRebornEffect();
               _loc3_.currentHP = _loc2_.hp;
               _loc4_ = _loc3_.playerUI;
               if(Boolean(MainData.getInstance().manlyData.judeAfterTwoManlyHero(_loc4_.curHeroHtid)) || Boolean(MainData.getInstance().manlyData.judeHeroInPushTower(_loc4_.curHeroHtid)))
               {
                  _loc4_.strongBloodBar.updateValue(_loc3_.currentHP,_loc3_.maxHP,true);
               }
               else
               {
                  _loc4_.bloodBar.updateProgressByVal(_loc3_.currentHP,_loc3_.maxHP,true);
               }
               _loc5_ = int(_loc4_.position.deepStart);
               _loc6_ = _loc3_.reBornEffect;
               _loc6_.addEventListener(_loc6_.EVENT_PRE_END,this.secondBornPreEnd);
               _loc6_.addEventListener(_loc6_.EVENT_END,this.secondBornComplete);
               if(this._warCanvas.numChildren <= _loc5_)
               {
                  this._warCanvas.addChild(_loc6_);
               }
               else
               {
                  this._warCanvas.addChildAt(_loc6_,_loc5_);
               }
               RenderManager.instance.addToRenderList(_loc6_);
            }
         }
      }
      
      override public function close() : void
      {
         this._battlePlayEnd = false;
         super.close();
         this.dispose();
         AppFacade.instance.removeMediator(BattlePlayWindowMediator.NAME);
      }
      
      override public function dispose() : void
      {
         this._battlePlayEnd = false;
         RenderManager.instance.stopRender();
         if(this._currentAction)
         {
            (this._currentAction as AbActionRunner).removeEventListener(EVENT_NAME.BASE_ACTION_END,this.oneActionPlayEnd);
            this._currentAction.dispose();
         }
         if(this._playerToolTip)
         {
            this._playerToolTip.dispose();
            this._playerToolTip = null;
         }
         if(this._button)
         {
            this._button.parent && this._button.parent.removeChild(this._button);
            this._button.removeEventListener(MouseEvent.CLICK,this.onExit);
            this._button.dispose();
            this._button = null;
         }
         if(this._warCanvas)
         {
            this._warCanvas.parent && this._warCanvas.parent.removeChild(this._warCanvas);
            this._warCanvas = null;
         }
         if(this._animationCanvas)
         {
            this._animationCanvas.parent && this._animationCanvas.parent.removeChild(this._animationCanvas);
            this._animationCanvas = null;
         }
         if(this._magicCanvas)
         {
            this._magicCanvas.parent && this._magicCanvas.parent.removeChild(this._magicCanvas);
            this._magicCanvas = null;
         }
         if(this._userInfoCanvas)
         {
            this._userInfoCanvas.parent && this._userInfoCanvas.parent.removeChild(this._userInfoCanvas);
            this._userInfoCanvas = null;
         }
         if(this._commandData)
         {
            this._commandData.dispose();
            this._commandData = null;
         }
         if(this._backImg)
         {
            while(this._backImg.numChildren > 0)
            {
               this._backImg.removeChildAt(0);
            }
            DisplayHelper.removeFromStage(this._backImg);
            this._backImg = null;
            SourceManager.instance.backGroundCanvas = null;
         }
         PlayerListModel.instance.release();
         SourceManager.instance.releaseSource();
         AppFacade.instance.removeMediator(BattlePlayWindowMediator.NAME);
         PlayerListModel.instance.stopListen();
         RenderManager.instance.removeAll();
         this._grid = null;
         super.dispose();
      }
      
      public function set battleData(param1:Object) : void
      {
         this._battleData = param1;
      }
      
      public function get commandData() : FightCommandParser
      {
         return this._commandData;
      }
   }
}

