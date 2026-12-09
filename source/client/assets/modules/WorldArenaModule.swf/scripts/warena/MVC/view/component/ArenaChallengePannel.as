package warena.MVC.view.component
{
   import flash.events.MouseEvent;
   import game.Environment;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   import warena.MVC.model.ArenaMainDataProxy;
   import warena.MVC.model.GameArenaProxy;
   import warena.MVC.view.component.challenge.ChallengeHeroList;
   import warena.MVC.view.component.history.ArenaBattleHistoryUI;
   import warena.MVC.view.component.topListUI.ArenaLuckListWindow;
   import warena.arenaConst.ArenaConst;
   
   public class ArenaChallengePannel extends UISprite
   {
      
      public static const NAME:String = "ArenaChallengePannel";
      
      public var challengeList:ChallengeHeroList;
      
      public var battleCDInfo:ArenaBattleCDTimerUI;
      
      public var history:ArenaBattleHistoryUI;
      
      public var exitButton:Button;
      
      public var backSkin2:UISkin;
      
      public var backSkin0:UISkin;
      
      public var backSkin1:UISkin;
      
      public var backSkin3:UISkin;
      
      public var shengyucishuLabel:Label;
      
      public var shengyucishuValue:Label;
      
      public var leftTimeLabel:Label;
      
      public var buyPlayTime:Button;
      
      public var refreshPlayerList:Button;
      
      public var clearPlayCDTime:Button;
      
      public var rankingLabel:Label;
      
      public var rankingValue:Label;
      
      public var showLuckList:Button;
      
      private const DEF_WIDTH:uint = 750;
      
      private const DEF_HEIGHT:uint = 520;
      
      private var luckTopWindow:ArenaLuckListWindow;
      
      public function ArenaChallengePannel()
      {
         super();
         this.addUIBack();
      }
      
      private function addUIBack() : void
      {
         this.shengyucishuLabel = new Label(Globalization.getString("arena.37"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.shengyucishuLabel.x = 204 - 52;
         this.shengyucishuLabel.y = -22 + 6;
         this.addChild(this.shengyucishuLabel);
         this.shengyucishuValue = new Label("",TextFormatLib.format_Verdana_white_18px,[FilterLib.glow_0x272727]);
         this.shengyucishuValue.x = 287 - 52;
         this.shengyucishuValue.y = -22 + 6;
         this.addChild(this.shengyucishuValue);
         this.leftTimeLabel = new Label(Globalization.getString("hero.41"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.leftTimeLabel.x = 320 - 52;
         this.leftTimeLabel.y = -22 + 6;
         this.addChild(this.leftTimeLabel);
         this.buyPlayTime = new Button(Globalization.getString("arena.38"),null,120,UIManager.getMultiUISkin("btn_topMenu"));
         this.buyPlayTime.x = 20 + 332 - 52;
         this.buyPlayTime.y = 177 - 189 - 3;
         this.buyPlayTime.width = 65;
         this.buyPlayTime.height = 20;
         this.buyPlayTime.setTextOffset(0,-2);
         this.addChild(this.buyPlayTime);
         this.buyPlayTime.addEventListener(MouseEvent.CLICK,this.onBuyPlayTimeButtonClick);
         this.refreshPlayerList = new Button(Globalization.getString("Gl.71"),null,120,UIManager.getMultiUISkin("btn_topMenu"));
         this.refreshPlayerList.x = 95 + 332 - 52;
         this.refreshPlayerList.y = 177 - 189 - 3;
         this.refreshPlayerList.width = 55;
         this.refreshPlayerList.height = 20;
         this.refreshPlayerList.setTextOffset(0,-2);
         this.addChild(this.refreshPlayerList);
         this.refreshPlayerList.addEventListener(MouseEvent.CLICK,this.onRefreshPlayerListClick);
         if(!this.battleCDInfo)
         {
            this.battleCDInfo = new ArenaBattleCDTimerUI();
         }
         this.battleCDInfo.x = 227 + 231;
         this.battleCDInfo.y = 175 - 191;
         if(!this.battleCDInfo.parent)
         {
            this.addChild(this.battleCDInfo);
         }
         this.battleCDInfo.setLeftTime(0);
         this.clearPlayCDTime = this.battleCDInfo.clearPlayCDTime;
         this.clearPlayCDTime.addEventListener(MouseEvent.CLICK,this.onClickClearCDButton);
         this.rankingLabel = new Label(Globalization.getString("worldarena.3"),TextFormatLib.format_0xFFFF00_35px_s,[FilterLib.glow_0x272727]);
         this.rankingLabel.x = 324 - 200;
         this.rankingLabel.y = 175 - 341;
         this.addChild(this.rankingLabel);
         this.rankingValue = new Label("",TextFormatLib.format_Verdana_white_18px,[FilterLib.glow_0x272727]);
         this.rankingValue.x = 379 - 95;
         this.rankingValue.y = 172 - 325;
         this.addChild(this.rankingValue);
         this.showLuckList = new Button(Globalization.getString("worldarena.4"),null,120,UIManager.getMultiUISkin("btn_topMenu"));
         this.showLuckList.x = 445 + 283;
         this.showLuckList.y = 175 + 23;
         this.showLuckList.width = 90;
         this.showLuckList.height = 20;
         this.showLuckList.setTextOffset(0,-2);
         this.addChild(this.showLuckList);
         this.showLuckList.addEventListener(MouseEvent.CLICK,this.handleShowLuckList);
         if(!this.challengeList)
         {
            this.challengeList = new ChallengeHeroList();
         }
         this.challengeList.x = 35;
         this.challengeList.y = 32;
         if(!this.challengeList.parent)
         {
            this.addChild(this.challengeList);
         }
         if(!this.history)
         {
            this.history = new ArenaBattleHistoryUI();
         }
         this.history.x = 22;
         this.history.y = 225 - 40;
         if(!this.history.parent)
         {
            this.addChild(this.history);
         }
      }
      
      protected function handleExitClick(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(ArenaConst.ARENA_REQUEST_QUIT);
      }
      
      protected function onClickClearCDButton(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(ArenaConst.SHOW_UI_ARENA_CD_TIME_ASK_WINDOW);
      }
      
      protected function onRefreshPlayerListClick(param1:MouseEvent) : void
      {
         var event:MouseEvent = param1;
         event.stopImmediatePropagation();
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("arena.60"),Environment.REFRESH_ARENA_PLAYERLIST_PRICE.toString()),function ok():void
         {
            var _loc1_:GameArenaProxy = null;
            if(MainData.getInstance().userData.gold_num < Environment.REFRESH_ARENA_PLAYERLIST_PRICE)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("Globalization.385"),
                  "textFormat":TextFormatLib.red_14px
               });
            }
            else
            {
               _loc1_ = AppFacade.instance.retrieveProxy(GameArenaProxy.NAME) as GameArenaProxy;
               _loc1_.requestRefreshArenaPLayerList();
            }
         },null,0,true);
      }
      
      protected function onBuyPlayTimeButtonClick(param1:MouseEvent) : void
      {
         var _loc2_:ArenaMainDataProxy = AppFacade.instance.retrieveProxy(ArenaMainDataProxy.NAME) as ArenaMainDataProxy;
         if(_loc2_)
         {
            if(_loc2_.arenaModel.canBugNum <= 0)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("arena.40"),
                  "textFormat":TextFormatLib.red_14px
               });
            }
            else if(MainData.getInstance().userData.gold_num < 10)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("Globalization.385"),
                  "textFormat":TextFormatLib.red_14px
               });
            }
            else
            {
               AppFacade.instance.sendNotification(ArenaConst.SHOW_UI_BUY_ARENA_BATTLE_NUMBER);
            }
         }
      }
      
      protected function handleShowLuckList(param1:MouseEvent) : void
      {
         var _loc2_:GameArenaProxy = AppFacade.instance.retrieveProxy(GameArenaProxy.NAME) as GameArenaProxy;
         if(_loc2_ != null)
         {
            _loc2_.getLuckyList();
         }
      }
      
      private function removeUI() : void
      {
      }
      
      public function refresh() : void
      {
         var _loc1_:uint = 0;
         var _loc2_:ArenaMainDataProxy = AppFacade.instance.retrieveProxy(ArenaMainDataProxy.NAME) as ArenaMainDataProxy;
         if(_loc2_)
         {
            _loc1_ = _loc2_.arenaModel.currentPosition;
            this.shengyucishuValue.text = _loc2_.arenaModel.playNum.toString();
            this.rankingValue.text = _loc2_.arenaModel.currentPosition.toString();
            this.challengeList.refresh();
            _loc2_.arenaModel.refreshCD();
            this.battleCDInfo.setLeftTime(_loc2_.arenaModel.coolDownTime * 1000);
            this.history.update();
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

