package application.view
{
   import application.model.BattleDataProxy;
   import application.model.BattlePreLoadProxy;
   import application.view.cehua.GroupSelectorUI;
   import application.view.window.AbstractWindow;
   import application.view.window.BattleConfigQuicklyWindow;
   import application.view.window.BattleDataConfigWindow;
   import application.view.window.BattlePlayWindow;
   import battleConfig.BattleConfiger;
   import battleConfig.BattleNotificationsNames;
   import display.PlayerRole;
   import display.RenderManager;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import game.core.scene.GameScene;
   import game.modules.battle.BattleConst;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.roleHeroTransfor.NumberHelper;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.CheckBox;
   import mmo.ui.control.infoMC.IconInfoMC;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.WindowModel;
   import mmo.ui.event.ButtonEvent;
   import model.PlayerListModel;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import sourceManager.SourceManager;
   import util.DisplayHelper;
   
   public class BattleMediator extends Mediator implements IMediator
   {
      
      public static const NAME:String = "application.view.BattleMediator";
      
      private var _currentWindow:AbstractWindow;
      
      private var _mainContainer:Sprite;
      
      private var _showBlood:CheckBox;
      
      private var _maskSkin:UISprite;
      
      private var _maskAnimation:MovieClip;
      
      private var _showRoleStand:CheckBox;
      
      private var _talkid:uint;
      
      private var _pirateArenaBattleId:String;
      
      public function BattleMediator(param1:Object = null)
      {
         super(NAME,param1);
         if(!this._mainContainer)
         {
            this._mainContainer = new Sprite();
         }
         if(!this._mainContainer.parent)
         {
            this.parent.addChild(this._mainContainer);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [BattleNotificationsNames.BATTLE_JUMP_TO_BATTTEL,BattleNotificationsNames.BATTLE_JUMP_TO_CONFIG_BATTTEL,BattleNotificationsNames.BATTLE_REQUEST_QUIT,BattleNotificationsNames.BATTLE_PRELOAD_COMPLETE,BattleNotificationsNames.BATTLE_REQUEST_REPLAY,BattleNotificationsNames.BATTLE_ANIMATION_END,NoticeConst.TALKEND_TOBATTLE,BattleNotificationsNames.BATTLE_ONE_HERO_ROUND_END,NoticeConst.STAGE_RESIZE,NoticeConst.CS_EXIT_PIRATE_ARENA_BATTLE];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var dataProxy:BattleDataProxy = null;
         var window:BattlePlayWindow = null;
         var g:GroupSelectorUI = null;
         var label:Label = null;
         var s:BattleConfigQuicklyWindow = null;
         var dx:int = 0;
         var dy:int = 0;
         var lastRound:int = 0;
         var round:uint = 0;
         var iconLayer:UISprite = null;
         var dataProxy1:BattleDataProxy = null;
         var mainData:BattleDataProxy = null;
         var pro:BattlePreLoadProxy = null;
         var win:WindowModel = null;
         var notification:INotification = param1;
         switch(notification.getName())
         {
            case NoticeConst.STAGE_RESIZE:
               if(Boolean(SourceManager.instance.warLayer) && Boolean(SourceManager.instance.animationCanvas) && Boolean(SourceManager.instance.magicLayer))
               {
                  if(Core.stgW > Core.baseStgW)
                  {
                     SourceManager.instance.warLayer.x = 0;
                     SourceManager.instance.warLayer.y = 0;
                     SourceManager.instance.animationCanvas.x = 0;
                     SourceManager.instance.animationCanvas.y = 0;
                     SourceManager.instance.magicLayer.x = 0;
                     SourceManager.instance.magicLayer.y = 0;
                  }
                  else
                  {
                     dx = Core.stgW / 2 - Core.baseStgW / 2;
                     dy = Core.stgH / 2 - Core.baseStgH / 2;
                     if(dx < -230)
                     {
                        dx = -230;
                     }
                     if(dy < -360)
                     {
                        dy = -360;
                     }
                     SourceManager.instance.warLayer.x = dx;
                     SourceManager.instance.warLayer.y = dy;
                     SourceManager.instance.animationCanvas.x = dx;
                     SourceManager.instance.animationCanvas.y = dy;
                     SourceManager.instance.magicLayer.x = dx;
                     SourceManager.instance.magicLayer.y = dy;
                  }
                  if(Boolean(this._currentWindow) && this._currentWindow is BattlePlayWindow)
                  {
                     (this._currentWindow as BattlePlayWindow).refreshUIPosition();
                  }
               }
               break;
            case NoticeConst.TALKEND_TOBATTLE:
               if(this._talkid > 0)
               {
                  if(BattleConfiger.getInstance().battlePara.hasTalkid(this._talkid))
                  {
                     if(Boolean(this._currentWindow) && this._currentWindow is BattlePlayWindow)
                     {
                        (this._currentWindow as BattlePlayWindow).runNextAction();
                     }
                  }
                  else if(BattleConfiger.getInstance().battlePara.endTalkid == this._talkid)
                  {
                     if(!AppFacade.instance.hasMediator(BattleOverMediator.NAME))
                     {
                        AppFacade.instance.registerMediator(new BattleOverMediator());
                     }
                     this.sendNotification(BattleNotificationsNames.BATTLE_SHOW_GAME_OVER_UI);
                  }
               }
               break;
            case BattleNotificationsNames.BATTLE_ONE_HERO_ROUND_END:
               if(Boolean(this._currentWindow) && this._currentWindow is BattlePlayWindow)
               {
                  lastRound = (this._currentWindow as BattlePlayWindow).commandData.round;
                  (this._currentWindow as BattlePlayWindow).generateNextAction();
                  round = uint((this._currentWindow as BattlePlayWindow).commandData.round);
                  if(!BattleConfiger.getInstance().battlePara.isChallenged && Boolean(BattleConfiger.getInstance().battlePara.isRoundHasTalk(round)) && lastRound != round)
                  {
                     this.sendTalkNotifacation(BattleConfiger.getInstance().battlePara.getTalkidWithRound(round));
                  }
                  else
                  {
                     (this._currentWindow as BattlePlayWindow).runNextAction();
                  }
               }
               break;
            case BattleNotificationsNames.BATTLE_PRELOAD_COMPLETE:
               if(!Core.mainView)
               {
                  Core.mainView = new UISprite();
                  this.parent.addChild(Core.mainView);
                  PopUpCenter.init(this.parent);
                  if(SourceManager.mode == SourceManager.MODE_RECORD)
                  {
                     iconLayer = new UISprite();
                     this.parent.addChild(iconLayer);
                     IconInfoMC.setBase(iconLayer);
                  }
               }
               if(!facade.hasProxy(BattleDataProxy.NAME))
               {
                  facade.registerProxy(new BattleDataProxy());
               }
               break;
            case BattleNotificationsNames.BATTLE_JUMP_TO_BATTTEL:
               this.removeCurrentWindow();
               dataProxy = facade.retrieveProxy(BattleDataProxy.NAME) as BattleDataProxy;
               dataProxy.iniBattleData();
               window = new BattlePlayWindow();
               this._mainContainer.addChild(window);
               window.battleData = notification.getBody();
               window.show();
               this._currentWindow = window;
               if(!facade.hasMediator(BattleInfoMediator.NAME))
               {
                  facade.registerMediator(new BattleInfoMediator());
               }
               sendNotification(BattleNotificationsNames.BATTLE_SHOW_INFO_UI);
               sendNotification(BattleNotificationsNames.BATTLE_REMOVE_GAME_OVER_UI);
               this.playShowBgEffect();
               break;
            case BattleNotificationsNames.BATTLE_JUMP_TO_CONFIG_BATTTEL:
               this.removeCurrentWindow();
               if(facade.hasMediator(BattleOverMediator.NAME))
               {
                  facade.removeMediator(BattleOverMediator.NAME);
               }
               if(facade.hasMediator(BattleInfoMediator.NAME))
               {
                  facade.removeMediator(BattleInfoMediator.NAME);
               }
               this._currentWindow = new BattleDataConfigWindow();
               this._mainContainer.addChild(this._currentWindow);
               g = new GroupSelectorUI();
               this._mainContainer.addChild(g);
               g.show();
               g.x = 102;
               g.y = 260;
               label = new Label("模型缩放比:");
               this._mainContainer.addChild(label);
               label.x = 102;
               label.y = 240;
               this._showBlood = new CheckBox("显示英雄血条");
               this._mainContainer.addChild(this._showBlood);
               this._showBlood.x = 102;
               this._showBlood.y = 280;
               this._showBlood.isCheck = false;
               this._showBlood.addEventListener(ButtonEvent.Button_Update,this.handleShowBloodBarChange);
               this._showRoleStand = new CheckBox("显示玩家站立");
               this._mainContainer.addChild(this._showRoleStand);
               this._showRoleStand.x = 102;
               this._showRoleStand.y = 300;
               this._showRoleStand.isCheck = false;
               this._showRoleStand.addEventListener(ButtonEvent.Button_Update,this.handleShowRoleChange);
               this._currentWindow.show();
               sendNotification(BattleNotificationsNames.BATTLE_REMOVE_INFO_UI);
               sendNotification(BattleNotificationsNames.BATTLE_REMOVE_GAME_OVER_UI);
               s = new BattleConfigQuicklyWindow();
               this._mainContainer.addChild(s);
               s.x = 100;
               s.show();
               break;
            case BattleNotificationsNames.BATTLE_REQUEST_REPLAY:
               SourceManager.instance.round = 0;
               if(facade.hasProxy(BattleDataProxy.NAME))
               {
                  RenderManager.instance.removeAll();
                  if(SourceManager.instance.collection)
                  {
                     SourceManager.instance.collection.dispose();
                     SourceManager.instance.magicLayer.dispose();
                     SourceManager.instance.animationCanvas.dispose();
                     SourceManager.instance.warLayer.dispose();
                  }
                  PlayerListModel.instance.empty();
                  dataProxy1 = facade.retrieveProxy(BattleDataProxy.NAME) as BattleDataProxy;
                  if(Boolean(dataProxy1) && this._currentWindow is BattlePlayWindow)
                  {
                     dataProxy1.iniBattleData();
                     BattlePlayWindow(this._currentWindow).battleData = dataProxy1.regetBattleData();
                     (this._currentWindow as BattlePlayWindow).replay();
                     sendNotification(BattleNotificationsNames.BATTLE_REMOVE_INFO_UI);
                     sendNotification(BattleNotificationsNames.BATTLE_SHOW_INFO_UI);
                  }
               }
               break;
            case BattleNotificationsNames.BATTLE_ANIMATION_END:
               mainData = facade.retrieveProxy(BattleDataProxy.NAME) as BattleDataProxy;
               if(Boolean(!BattleConfiger.getInstance().battlePara.isChallenged && mainData && mainData.gameResult) && Boolean(mainData.gameResult.isWin) && BattleConfiger.getInstance().battlePara.endTalkid > 0)
               {
                  this.sendTalkNotifacation(BattleConfiger.getInstance().battlePara.endTalkid);
               }
               else
               {
                  if(!facade.hasMediator(BattleOverMediator.NAME))
                  {
                     facade.registerMediator(new BattleOverMediator());
                  }
                  sendNotification(BattleNotificationsNames.BATTLE_SHOW_GAME_OVER_UI);
               }
               break;
            case BattleNotificationsNames.BATTLE_REQUEST_QUIT:
               SourceManager.instance.round = 0;
               this.removeCurrentWindow();
               if(SourceManager.mode == SourceManager.MODE_ONLINE)
               {
                  pro = facade.retrieveProxy(BattlePreLoadProxy.NAME) as BattlePreLoadProxy;
                  if(pro)
                  {
                     pro.dispose();
                  }
                  AppFacade.instance.sendNotification(BattleNotificationsNames.BATTLE_REMOVE_INFO_UI);
                  AppFacade.instance.removeProxy(BattlePreLoadProxy.NAME);
                  AppFacade.instance.removeCommand(BattleNotificationsNames.BATTLE_START_PRELOAD);
                  PlayerListModel.instance.empty();
               }
               this.viewComponent as Battle && (this.viewComponent as Battle).dispose();
               AppFacade.instance.removeMediator(BattleMediator.NAME);
               if(SourceManager.instance.collection)
               {
                  SourceManager.instance.collection.dispose();
               }
               BattleConst.isBattle = false;
               sendNotification(NoticeConst.STOP_BGM);
               try
               {
                  GameScene.closeScene(GameScene.BATTLE);
               }
               catch(e:*)
               {
               }
               sendNotification(NoticeConst.EXIT_BATTLE);
               sendNotification(NoticeConst.BATTLE_PLAY_END,this._pirateArenaBattleId);
               break;
            case NoticeConst.CS_EXIT_PIRATE_ARENA_BATTLE:
               this._pirateArenaBattleId = notification.getBody() as String;
               if(PopUpCenter.containsWin(BattleOverMediator.WINDOW_NAME_OF_BATTLE))
               {
                  win = PopUpCenter.getWinByName(BattleOverMediator.WINDOW_NAME_OF_BATTLE);
                  win.close();
               }
               else
               {
                  sendNotification(BattleNotificationsNames.BATTLE_REQUEST_QUIT);
               }
         }
      }
      
      private function sendTalkNotifacation(param1:uint) : void
      {
         this._talkid = param1;
         AppFacade.instance.sendNotification(NoticeConst.START_TALK,this._talkid);
      }
      
      private function playShowBgEffect() : void
      {
         var _loc1_:int = int(NumberHelper.getRandomInt(1,3));
         var _loc2_:String = "battleShowEff_" + _loc1_;
         if(!this._maskSkin)
         {
            this._maskSkin = new UISprite();
            this._maskSkin.graphics.beginFill(0,1);
            this._maskSkin.graphics.drawRect(0,0,Core.stgW,Core.stgH);
            this._maskSkin.graphics.endFill();
            SourceManager.instance.mainContainer.addChild(this._maskSkin);
         }
         if(!this._maskAnimation)
         {
            this._maskAnimation = SourceManager.instance.getMovieClipAnimation(_loc2_,true);
            this._maskAnimation.stop();
            SourceManager.instance.mainContainer.addChild(this._maskAnimation);
         }
         this._maskSkin.mask = this._maskAnimation;
         this._maskAnimation.addFrameScript(this._maskAnimation.totalFrames - 1,this.onShowEffEnd);
         this._maskAnimation.gotoAndPlay(1);
      }
      
      private function onShowEffEnd() : void
      {
         this._maskAnimation.stop();
         this._maskAnimation.addFrameScript(this._maskAnimation.totalFrames - 1,null);
         DisplayHelper.removeFromStage(this._maskAnimation);
         this._maskAnimation = null;
         DisplayHelper.removeFromStage(this._maskSkin);
         this._maskSkin = null;
         (this._currentWindow as BattlePlayWindow).generateNextAction();
         var _loc1_:int = (this._currentWindow as BattlePlayWindow).commandData.round;
         if(!BattleConfiger.getInstance().battlePara.isChallenged && Boolean(BattleConfiger.getInstance().battlePara.isRoundHasTalk(_loc1_)))
         {
            this.sendTalkNotifacation(BattleConfiger.getInstance().battlePara.getTalkidWithRound(_loc1_));
         }
         else
         {
            (this._currentWindow as BattlePlayWindow).runNextAction();
         }
      }
      
      protected function handleShowRoleChange(param1:Event) : void
      {
         BattleConfiger.showRoleStand = this._showRoleStand.isCheck;
      }
      
      protected function handleShowBloodBarChange(param1:Event) : void
      {
         PlayerRole.showBloodBar = this._showBlood.isCheck;
      }
      
      private function removeCurrentWindow() : void
      {
         if(this._currentWindow)
         {
            this._currentWindow.dispose();
            this._currentWindow.parent && this._currentWindow.parent.removeChild(this._currentWindow);
            this._currentWindow = null;
         }
      }
      
      override public function onRemove() : void
      {
         this.removeCurrentWindow();
         AppFacade.instance.removeProxy(BattleDataProxy.NAME);
         AppFacade.instance.removeMediator(BattleInfoMediator.NAME);
         AppFacade.instance.removeMediator(BattleOverMediator.NAME);
         this._currentWindow = null;
         this.viewComponent = null;
      }
      
      protected function get parent() : Sprite
      {
         return this.viewComponent as Sprite;
      }
   }
}

