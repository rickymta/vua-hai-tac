package MVC.view.component
{
   import MVC.model.ArenaMainDataProxy;
   import MVC.model.GameArenaProxy;
   import MVC.view.component.challenge.ChallengeHeroList;
   import MVC.view.component.history.ArenaBattleHistoryUI;
   import MVC.view.component.topListUI.ArenaLuckListWindow;
   import arenaConst.ArenaConst;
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
      
      public var wodePaiMingLabel:Label;
      
      public var wodePaiMingValue:Label;
      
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
         this.backSkin0 = UIManager.getUISkin("headSlot");
         this.backSkin0.x = -1;
         this.backSkin0.y = 6;
         this.backSkin0.width = 555;
         this.backSkin0.height = 200;
         this.addChild(this.backSkin0);
         this.backSkin1 = UIManager.getUISkin("headSlot");
         this.backSkin1.x = 0;
         this.backSkin1.y = 220;
         this.backSkin1.width = 555;
         this.backSkin1.height = 132;
         this.addChild(this.backSkin1);
         this.backSkin3 = UIManager.getUISkin("split_line");
         this.backSkin3.x = 7;
         this.backSkin3.y = 165;
         this.backSkin3.width = 530;
         this.addChild(this.backSkin3);
         this.shengyucishuLabel = new Label(Globalization.getString("arena.37"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.shengyucishuLabel.x = 204;
         this.shengyucishuLabel.y = -22;
         this.addChild(this.shengyucishuLabel);
         this.shengyucishuValue = new Label("",TextFormatLib.format_Verdana_white_18px,[FilterLib.glow_0x272727]);
         this.shengyucishuValue.x = 287;
         this.shengyucishuValue.y = -26;
         this.addChild(this.shengyucishuValue);
         this.leftTimeLabel = new Label(Globalization.getString("hero.41"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.leftTimeLabel.x = 320;
         this.leftTimeLabel.y = -22;
         this.addChild(this.leftTimeLabel);
         this.buyPlayTime = new Button(Globalization.getString("arena.38"),null,120,UIManager.getMultiUISkin("btn_topMenu"));
         this.buyPlayTime.x = 20;
         this.buyPlayTime.y = 177;
         this.buyPlayTime.width = 65;
         this.buyPlayTime.height = 20;
         this.buyPlayTime.setTextOffset(0,-2);
         this.addChild(this.buyPlayTime);
         this.buyPlayTime.addEventListener(MouseEvent.CLICK,this.onBuyPlayTimeButtonClick);
         this.refreshPlayerList = new Button(Globalization.getString("Gl.71"),null,120,UIManager.getMultiUISkin("btn_topMenu"));
         this.refreshPlayerList.x = 95;
         this.refreshPlayerList.y = 177;
         this.refreshPlayerList.width = 55;
         this.refreshPlayerList.height = 20;
         this.refreshPlayerList.setTextOffset(0,-2);
         this.addChild(this.refreshPlayerList);
         this.refreshPlayerList.addEventListener(MouseEvent.CLICK,this.onRefreshPlayerListClick);
         if(!this.battleCDInfo)
         {
            this.battleCDInfo = new ArenaBattleCDTimerUI();
         }
         this.battleCDInfo.x = 227;
         this.battleCDInfo.y = 175;
         if(!this.battleCDInfo.parent)
         {
            this.addChild(this.battleCDInfo);
         }
         this.battleCDInfo.setLeftTime(0);
         this.clearPlayCDTime = this.battleCDInfo.clearPlayCDTime;
         this.clearPlayCDTime.addEventListener(MouseEvent.CLICK,this.onClickClearCDButton);
         this.wodePaiMingLabel = new Label(Globalization.getString("arena.39"),TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         this.wodePaiMingLabel.x = 324;
         this.wodePaiMingLabel.y = 175;
         this.addChild(this.wodePaiMingLabel);
         this.wodePaiMingValue = new Label("",TextFormatLib.format_Verdana_white_18px,[FilterLib.glow_0x272727]);
         this.wodePaiMingValue.x = 379;
         this.wodePaiMingValue.y = 172;
         this.addChild(this.wodePaiMingValue);
         this.showLuckList = new Button(Globalization.getString("arena.33"),null,120,UIManager.getMultiUISkin("btn_topMenu"));
         this.showLuckList.x = 445;
         this.showLuckList.y = 175;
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
         this.history.x = 12;
         this.history.y = 225;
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
         var _loc2_:uint = 0;
         var _loc1_:ArenaMainDataProxy = AppFacade.instance.retrieveProxy(ArenaMainDataProxy.NAME) as ArenaMainDataProxy;
         if(_loc1_)
         {
            _loc2_ = _loc1_.arenaModel.currentPosition;
            this.shengyucishuValue.text = _loc1_.arenaModel.playNum.toString();
            this.wodePaiMingValue.text = _loc1_.arenaModel.currentPosition.toString();
            this.challengeList.refresh();
            _loc1_.arenaModel.refreshCD();
            this.battleCDInfo.setLeftTime(_loc1_.arenaModel.coolDownTime * 1000);
            this.history.update();
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

