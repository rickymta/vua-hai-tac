package card.mediators
{
   import card.view.BankWindow;
   import card.view.CardWindow;
   import card.view.GoldCompeteWindow;
   import card.view.WagerWindow;
   import card.view.ui.CardEffectList;
   import card.view.ui.TujianWindow;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.battle.BattleModuleParams;
   import game.manager.XmlManager;
   import game.modules.activity.view.win.help.CardShopIntroWin;
   import game.modules.card.commands.CardCommand;
   import game.modules.card.manager.CardManager;
   import game.modules.card.manager.GamesterStates;
   import game.modules.card.proxys.CardBetType;
   import game.modules.card.proxys.CardProxy;
   import game.modules.shopBuy.ShopBuyTypeConfig;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.net.BabelTimeSocket;
   import game.xmlParsers.activity.Activity;
   import game.xmlParsers.activity.ActivityManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   import util.openModule;
   
   public class CardMediator extends PirateMediator
   {
      
      public static const NAME:String = "CardMediator";
      
      private var _viewComponent:CardWindow;
      
      private var timer:Timer;
      
      private var countdown:int;
      
      private var goldCompeteWindow:GoldCompeteWindow;
      
      private var wagerWindow:WagerWindow;
      
      private var tujianWindow:TujianWindow;
      
      public function CardMediator(param1:CardWindow = null)
      {
         this._viewComponent = param1;
         super(NAME,this._viewComponent);
         this._viewComponent.exitBtn.addEventListener(MouseEvent.CLICK,this.onExitBtnClickHandler);
         this._viewComponent.savingBtn.addEventListener(MouseEvent.CLICK,this.onSavingBtnClickHandler);
         this._viewComponent.takeBtn.addEventListener(MouseEvent.CLICK,this.onTakeBtnClickHandler);
         this._viewComponent.buyBtn.addEventListener(MouseEvent.CLICK,this.onBuyBtnClickHandler);
         this._viewComponent.genzhuBtn.addEventListener(MouseEvent.CLICK,this.onGenzhuClickHandler);
         this._viewComponent.jiazhuBtn.addEventListener(MouseEvent.CLICK,this.onJiazhuClickHandler);
         this._viewComponent.rangpaiBtn.addEventListener(MouseEvent.CLICK,this.onRangpaiClickHandler);
         this._viewComponent.kaipaiBtn.addEventListener(MouseEvent.CLICK,this.onRangpaiClickHandler);
         this._viewComponent.quanxiaBtn.addEventListener(MouseEvent.CLICK,this.onQuanxiaClickHandler);
         this._viewComponent.fangqiBtn.addEventListener(MouseEvent.CLICK,this.onFangqiClickHandler);
         this._viewComponent.matchingBtn.addEventListener(MouseEvent.CLICK,this.onMatchingClickHandler);
         this._viewComponent.myPrepareBtn.addEventListener(MouseEvent.CLICK,this.onPerpareClickHandler);
         this._viewComponent.cancelMatchBtn.addEventListener(MouseEvent.CLICK,this.onCancelMatchClickHandler);
         this._viewComponent.helpBtn.addEventListener(MouseEvent.CLICK,this.onHelpClickHandler);
         this._viewComponent.tujian.addEventListener(MouseEvent.CLICK,this.onTujianClickHandler);
         this.timer = new Timer(1000);
         this.timer.addEventListener(TimerEvent.TIMER,this.onTimerHandler);
         this._viewComponent.showHandler = this.showHandler;
         this._viewComponent.closeHandler = this.closeHandler;
      }
      
      private function onTujianClickHandler(param1:MouseEvent) : void
      {
         this.tujianWindow = new TujianWindow();
         PopUpCenter.addPopUp(TujianWindow.NAME,this.tujianWindow,true,true);
      }
      
      private function onHelpClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:CardShopIntroWin = new CardShopIntroWin();
         PopUpCenter.addPopUp(CardShopIntroWin.NAME,_loc2_,true,true);
      }
      
      private function onCancelMatchClickHandler(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_CARD_CANCELMATCH);
      }
      
      private function onPerpareClickHandler(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CARD_PERPARE_USER);
      }
      
      private function onTimerHandler(param1:TimerEvent) : void
      {
         --this.countdown;
         if(this.countdown <= 0)
         {
            this.timer.reset();
            AppFacade.instance.sendNotification(NoticeConst.SC_CARD_MATCHING_OK);
         }
      }
      
      private function onBuyBtnClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:ModuleParams = null;
         if(MainData.getInstance().userData.vip >= XmlManager.cardXML.card_config.@buyVipLevel)
         {
            _loc2_ = new ModuleParams(ModuleName.KONG_BELLY_SHOP_MODULE,ModuleParams.act_Open,ShopBuyTypeConfig.BUY_CARD_WIN,true,true);
            AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("activity.80"),XmlManager.cardXML.card_config.@buyVipLevel),
               "textFormat":TextFormatLib.format_0xFF0000_14px,
               "runTime":2
            });
         }
      }
      
      private function onGenzhuClickHandler(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CARD_WAGER,[CardBetType.GENZHU]);
      }
      
      private function onJiazhuClickHandler(param1:MouseEvent) : void
      {
         this.wagerWindow = new WagerWindow();
         PopUpCenter.addPopUp(WagerWindow.NAME,this.wagerWindow,true,true);
      }
      
      private function onRangpaiClickHandler(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CARD_WAGER,[CardBetType.RANGPAI]);
      }
      
      private function onQuanxiaClickHandler(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CARD_WAGER,[CardBetType.QUANXIA]);
      }
      
      private function onFangqiClickHandler(param1:MouseEvent) : void
      {
         var event:MouseEvent = param1;
         PopUpCenter.confirmWin(Globalization.getString("card.71"),function():void
         {
            AppFacade.instance.sendNotification(NoticeConst.CARD_WAGER,[CardBetType.FANGQI]);
         },null,0,true);
      }
      
      private function onMatchingClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:Activity = ActivityManager.getActivityByID(10);
         if(_loc2_.checkCardIsCanMatch())
         {
            AppFacade.instance.sendNotification(NoticeConst.CARD_MATCHING);
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("card.6")});
         }
      }
      
      private function showHandler(param1:Object) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.PLAY_BGM,{"name":50});
         AppFacade.instance.sendNotification(NoticeConst.CARD_GETPROCESSINFO);
         CardManager.getInstance().myself.bindSetter("bankChip",this._viewComponent.userInfoPanel.updateUserInfo);
         CardManager.getInstance().myself.bindSetter("bankGold",this._viewComponent.userInfoPanel.updateUserInfo);
      }
      
      private function onExitBtnClickHandler(param1:MouseEvent) : void
      {
         this.closeHandler();
      }
      
      private function closeHandler() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.EXIT_CARD_HORN);
         GameScene.closeScene(GameScene.CARD);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).close();
         var _loc1_:ModuleParams = new ModuleParams(ModuleName.CARDHEROINFO);
         _loc1_.action = ModuleParams.act_Close;
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc1_);
         _loc1_ = new ModuleParams(ModuleName.CARDFORMATION);
         _loc1_.action = ModuleParams.act_Close;
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc1_);
         CardManager.getInstance().myself.unBindSetter("bankChip",this._viewComponent.userInfoPanel.updateUserInfo);
         CardManager.getInstance().myself.unBindSetter("bankGold",this._viewComponent.userInfoPanel.updateUserInfo);
      }
      
      private function onSavingBtnClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:BankWindow = new BankWindow(true);
         PopUpCenter.addPopUp(BankWindow.NAME,_loc2_,true,true);
      }
      
      private function onTakeBtnClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:BankWindow = new BankWindow(false);
         PopUpCenter.addPopUp(BankWindow.NAME,_loc2_,true,true);
      }
      
      override public function onRegister() : void
      {
         if(!facade.hasProxy(CardProxy.NAME))
         {
            facade.registerProxy(new CardProxy());
         }
         var _loc1_:CardProxy = facade.retrieveProxy(CardProxy.NAME) as CardProxy;
         facade.registerCommand(NoticeConst.CARD_PERPARE_USER,CardCommand);
         facade.registerCommand(NoticeConst.CARD_MATCHING,CardCommand);
         facade.registerCommand(NoticeConst.CARD_WAGER,CardCommand);
         facade.registerCommand(NoticeConst.CARD_FREEZECDEND,CardCommand);
         facade.registerCommand(NoticeConst.CARD_GETPROCESSINFO,CardCommand);
         facade.registerCommand(NoticeConst.CARD_COMPETEPRICE,CardCommand);
         facade.registerCommand(NoticeConst.CARD_COMPETE_OK,CardCommand);
         facade.registerCommand(NoticeConst.CARD_BILL2POKER,CardCommand);
         facade.registerCommand(NoticeConst.CARD_BILL2GAME,CardCommand);
         facade.registerCommand(NoticeConst.CS_CARD_CANCELMATCH,CardCommand);
         facade.registerCommand(NoticeConst.CARD_GETTODAYFREEREWARD,CardCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CARD_PERPARE_USER);
         facade.removeCommand(NoticeConst.CARD_MATCHING);
         facade.removeCommand(NoticeConst.CARD_WAGER);
         facade.removeCommand(NoticeConst.CARD_FREEZECDEND);
         facade.removeCommand(NoticeConst.CARD_GETPROCESSINFO);
         facade.removeCommand(NoticeConst.CARD_COMPETEPRICE);
         facade.removeCommand(NoticeConst.CARD_COMPETE_OK);
         facade.removeCommand(NoticeConst.CARD_BILL2POKER);
         facade.removeCommand(NoticeConst.CARD_BILL2GAME);
         facade.removeCommand(NoticeConst.CS_CARD_CANCELMATCH);
         facade.removeCommand(NoticeConst.CARD_GETTODAYFREEREWARD);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.CARD_SETPERPARE,NoticeConst.SC_CARD_MATCHING,undefined,NoticeConst.SC_BUY_KONGDAOBEI,NoticeConst.SC_CARD_MATCHING_OK,NoticeConst.CARD_CANCELMATCH,NoticeConst.CARD_SETCARD,NoticeConst.CARD_USERLOGOFF,NoticeConst.CARD_BETOPEN,NoticeConst.CARD_UPDATE_COMPETEPRICE,NoticeConst.CARD_UPDATE_INFO,NoticeConst.CARD_UPDATE_BATTLE,NoticeConst.CARD_BETOPERATION,NoticeConst.CS_CARD_BATTLEFINISH,NoticeConst.BATTLE_PLAY_END_INFO,NoticeConst.CARD_FORMATION,NoticeConst.STAGE_RESIZE];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var data:Object = null;
         var module:ModuleParams = null;
         var module2:ModuleParams = null;
         var bm:BattleModuleParams = null;
         var cardproxy:CardProxy = null;
         var notification:INotification = param1;
         data = notification.getBody();
         switch(notification.getName())
         {
            case NoticeConst.CARD_SETPERPARE:
               if(CardManager.getInstance().myself.currentState == GamesterStates.BEGIN)
               {
                  this._viewComponent.myPrepareBtn.visible = false;
                  this._viewComponent.myPrepareSK.visible = true;
               }
               if(CardManager.getInstance().opponent.currentState == GamesterStates.BEGIN)
               {
                  this._viewComponent.noPrepareSK.visible = false;
                  this._viewComponent.prepareSK.visible = true;
               }
               break;
            case NoticeConst.SC_CARD_MATCHING:
               this._viewComponent.mathingMC.gotoAndPlay(1);
               this._viewComponent.mathingMC.visible = true;
               this._viewComponent.matchingBtn.visible = false;
               this._viewComponent.opponentSK.visible = false;
               this._viewComponent.takeBtn.enabled = false;
               this._viewComponent.buyBtn.enabled = false;
               this._viewComponent.savingBtn.enabled = false;
               this._viewComponent.exitBtn.enabled = false;
               this._viewComponent.maskSP.visible = true;
               break;
            case NoticeConst.SC_CARD_MATCHING_OK:
               this._viewComponent.maskSP.visible = false;
               this._viewComponent.setOpponent();
               break;
            case NoticeConst.CARD_CANCELMATCH:
               this._viewComponent.mathingMC.stop();
               this._viewComponent.mathingMC.visible = false;
               this._viewComponent.matchingBtn.visible = true;
               this._viewComponent.maskSP.visible = false;
               this._viewComponent.opponentSK.visible = true;
               this._viewComponent.takeBtn.enabled = true;
               this._viewComponent.buyBtn.enabled = true;
               this._viewComponent.savingBtn.enabled = true;
               this._viewComponent.exitBtn.enabled = true;
               break;
            case NoticeConst.CARD_SETCARD:
               this._viewComponent.exitBtn.enabled = false;
               this._viewComponent.myBodySK.visible = false;
               this._viewComponent.vsSK.visible = false;
               this._viewComponent.myPrepareBtn.visible = false;
               this._viewComponent.noPrepareSK.visible = false;
               this._viewComponent.myPrepareSK.visible = false;
               this._viewComponent.prepareSK.visible = false;
               this._viewComponent.opponentSK.visible = false;
               this._viewComponent.opponentNameTF.visible = false;
               this._viewComponent.opponentBGSK.visible = false;
               this._viewComponent.mathingMC.visible = false;
               this._viewComponent.setEffectAndPlay(CardEffectList.startStep,function():void
               {
                  _viewComponent.setCardInfo();
               });
               break;
            case NoticeConst.CARD_USERLOGOFF:
               this._viewComponent.stopEffect();
               module = new ModuleParams(ModuleName.CARDHEROINFO);
               module.action = ModuleParams.act_Close;
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,module);
               module = new ModuleParams(ModuleName.CARDFORMATION);
               module.action = ModuleParams.act_Close;
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,module);
               PopUpCenter.removePopUp(GoldCompeteWindow.NAME);
               this._viewComponent.mathingMC.stop();
               this._viewComponent.mathingMC.visible = false;
               this._viewComponent.userLogOff();
               PopUpCenter.removePopUp(WagerWindow.NAME);
               break;
            case NoticeConst.CARD_BETOPEN:
               PopUpCenter.closeAllWindow();
               this._viewComponent.setCountDown(-1);
               this._viewComponent.setWaitCountDown(-1);
               this._viewComponent.jiazhuBtn.visible = false;
               this._viewComponent.genzhuBtn.visible = false;
               this._viewComponent.rangpaiBtn.visible = false;
               this._viewComponent.kaipaiBtn.visible = false;
               this._viewComponent.quanxiaBtn.visible = false;
               this._viewComponent.fangqiBtn.visible = false;
               this._viewComponent.anteBtnBG.visible = false;
               this.goldCompeteWindow = new GoldCompeteWindow();
               this._viewComponent.setEffectAndPlay(CardEffectList.competeStep,function():void
               {
                  PopUpCenter.addPopUp(GoldCompeteWindow.NAME,goldCompeteWindow,true);
               });
               PopUpCenter.removePopUp(WagerWindow.NAME);
               break;
            case NoticeConst.CARD_UPDATE_COMPETEPRICE:
               this.goldCompeteWindow.setDate([CardManager.getInstance().opponent.compete,CardManager.getInstance().myself.compete,Number(data)]);
               break;
            case NoticeConst.CARD_UPDATE_INFO:
               this._viewComponent.battleInfo.addInfoText(Number(data[0]),data[1]);
               break;
            case NoticeConst.CARD_UPDATE_BATTLE:
               this._viewComponent.battleInfo.addBattleText(Number(data[0]),data[1],data[2],data[3]);
               break;
            case NoticeConst.CARD_BETOPERATION:
               PopUpCenter.removePopUp(WagerWindow.NAME);
               this._viewComponent.betOperation(int(data[0]),int(data[1]),int(data[2]),Number(data[3]));
               break;
            case NoticeConst.SC_BUY_KONGDAOBEI:
               CardManager.getInstance().myself.bankChip = CardManager.getInstance().myself.bankChip + data[0];
               CardManager.getInstance().myself.bankGold = CardManager.getInstance().myself.bankGold - data[1];
               break;
            case NoticeConst.CS_CARD_BATTLEFINISH:
               PopUpCenter.closeAllWindow();
               PopUpCenter.removePopUp(WagerWindow.NAME);
               module2 = new ModuleParams(ModuleName.CARDHEROINFO);
               module2.action = ModuleParams.act_Close;
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,module2);
               module2 = new ModuleParams(ModuleName.CARDFORMATION);
               module2.action = ModuleParams.act_Close;
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,module2);
               PopUpCenter.removePopUp(GoldCompeteWindow.NAME);
               this._viewComponent.mathingMC.stop();
               this._viewComponent.mathingMC.visible = false;
               this._viewComponent.userLogOff();
               break;
            case NoticeConst.BATTLE_PLAY_END_INFO:
               AppFacade.instance.sendNotification(NoticeConst.PLAY_BGM,{"name":50});
               bm = data as BattleModuleParams;
               cardproxy = facade.retrieveProxy(CardProxy.NAME) as CardProxy;
               if(cardproxy.brid == bm.brid)
               {
                  this._viewComponent.userLogOff();
                  cardproxy.brid = "";
                  PopUpCenter.confirmWin2(cardproxy.getBattleFinishString(),function():void
                  {
                     AppFacade.instance.sendNotification(NoticeConst.CARD_MATCHING);
                  },null,Globalization.getString("Gl.180"),Globalization.getString("Gl.181"),true);
               }
               break;
            case NoticeConst.CARD_FORMATION:
               PopUpCenter.closeAllWindow();
               PopUpCenter.removePopUp("GoldCompeteWindow");
               this._viewComponent.setEffectAndPlay(CardEffectList.formationStep,function():void
               {
                  openModule(ModuleName.CARDFORMATION,true,{
                     "heroes":CardManager.getInstance().getHtidByCid(CardManager.getInstance().commonCard),
                     "formationHeroes":CardManager.getInstance().getHtidByCid(CardManager.getInstance().myself.cardList),
                     "prepareTime":data[0],
                     "first":data[1]
                  });
               });
               break;
            case NoticeConst.STAGE_RESIZE:
               this._viewComponent.resize();
               break;
            default:
               throw new Error("don\'t found [" + notification.getName() + "] function");
         }
      }
   }
}

