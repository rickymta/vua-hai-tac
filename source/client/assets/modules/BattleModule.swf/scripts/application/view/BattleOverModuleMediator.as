package application.view
{
   import application.model.BattleDataProxy;
   import application.view.battleHelp.BattleHelpWindow;
   import application.view.battleResult.BattleResultPanel;
   import application.view.battleResult.StrongWorldResultPanel;
   import application.view.battleResult.TwelveMountainResultPanel;
   import application.view.battleResult.window.DuoRenZuDui;
   import application.view.battleResult.window.FanKang;
   import application.view.battleResult.window.GangKouGongDa;
   import application.view.battleResult.window.GongHuiZhan;
   import application.view.battleResult.window.GongHuiZhan1V1;
   import application.view.battleResult.window.GuildDefendBattle;
   import application.view.battleResult.window.JingJiChang;
   import application.view.battleResult.window.LeiTaiSai;
   import application.view.battleResult.window.LueDuoWindow;
   import application.view.battleResult.window.PushTowerResult;
   import application.view.battleResult.window.ShenYuanFuBen;
   import application.view.battleResult.window.ShiJieBoss;
   import application.view.battleResult.window.TuiJinCheng;
   import application.view.battleResult.window.XunBaoDaJie;
   import application.view.battleResult.window.ZhengFuXiaShu;
   import application.view.battleResult.window.ZiYuanZhan;
   import battleConfig.BattleConfiger;
   import battleConfig.BattleNotificationsNames;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.battle.BattleModuleParams;
   import game.manager.XmlManager;
   import game.modules.guide.view.GuideArrow;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.slot.SlotItem;
   import mmo.ui.control.window.WindowModel;
   import model.GameResultModel;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import sourceManager.SourceManager;
   import util.Globalization;
   
   public class BattleOverModuleMediator extends Mediator
   {
      
      public static const NAME:String = "BattleOverModuleMediator";
      
      public static const WINDOW_NAME_OF_BATTLE:String = "WINDOW_NAME_OF_BATTLE";
      
      private var _type:uint;
      
      private var _clickedExitButton:Boolean;
      
      private var _clickReplay:Boolean;
      
      private var chooseHard:int;
      
      private var diffcult:int;
      
      public function BattleOverModuleMediator()
      {
         super(NAME);
      }
      
      override public function getViewComponent() : Object
      {
         if(!this.viewComponent)
         {
            this.viewComponent = this.generateGamOverWindow();
         }
         return this.viewComponent;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [BattleNotificationsNames.BATTLE_REQUEST_REPLAY,BattleNotificationsNames.BATTLE_SHOW_GAME_OVER_UI,BattleNotificationsNames.BATTLE_REMOVE_GAME_OVER_UI,BattleNotificationsNames.BATTLE_CLOSE_RESULT_WINDOW];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:WindowModel = null;
         switch(param1.getName())
         {
            case BattleNotificationsNames.BATTLE_CLOSE_RESULT_WINDOW:
               this._clickReplay = false;
               if(BattleConfiger.getInstance().battlePara.isFirstFight)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this.viewComponent);
               }
               this._clickedExitButton = true;
               (this.getViewComponent() as WindowModel).close();
               break;
            case BattleNotificationsNames.BATTLE_SHOW_GAME_OVER_UI:
               BattleConfiger.getInstance().battlePara.isChallenged = true;
               BattleConfiger.getInstance().battlePara.isRecord = true;
               if(this.viewComponent)
               {
                  if((this.viewComponent as DisplayObject).parent)
                  {
                     PopUpCenter.removePopUp(WINDOW_NAME_OF_BATTLE);
                     this.setViewComponent(null);
                  }
               }
               _loc2_ = this.getViewComponent() as WindowModel;
               if(!_loc2_.parent)
               {
                  PopUpCenter.addPopUp(WINDOW_NAME_OF_BATTLE,_loc2_,true,true);
               }
               break;
            case BattleNotificationsNames.BATTLE_REQUEST_REPLAY:
            case BattleNotificationsNames.BATTLE_REMOVE_GAME_OVER_UI:
               _loc2_ = this.getViewComponent() as WindowModel;
               if(Boolean(_loc2_) && Boolean(_loc2_.parent))
               {
                  PopUpCenter.removePopUp(WINDOW_NAME_OF_BATTLE);
               }
               this.viewComponent = null;
         }
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
         var _loc1_:WindowModel = this.getViewComponent() as WindowModel;
         if(Boolean(_loc1_) && Boolean(_loc1_.parent))
         {
            PopUpCenter.removePopUp(WINDOW_NAME_OF_BATTLE);
         }
         _loc1_ = null;
      }
      
      private function getResultString(param1:String) : int
      {
         if(param1.toLowerCase() == "f")
         {
            return -1;
         }
         if(param1.toLowerCase() == "e")
         {
            return 0;
         }
         return 1;
      }
      
      private function generateGamOverWindow() : WindowModel
      {
         var pro:BattleDataProxy;
         var ui:WindowModel = null;
         var gameResult:GameResultModel = null;
         var result:int = 0;
         var tempUi:StrongWorldResultPanel = null;
         var resultUI:TwelveMountainResultPanel = null;
         var item:Array = null;
         var slotItem:SlotItem = null;
         var item1:Array = null;
         var slotItem1:SlotItem = null;
         var xmls:XMLList = null;
         var ratio:Number = NaN;
         var num:int = 0;
         var i:int = 0;
         this._clickedExitButton = false;
         pro = facade.retrieveProxy(BattleDataProxy.NAME) as BattleDataProxy;
         if(pro)
         {
            gameResult = pro.gameResult;
            result = this.getResultString(gameResult.appraisal);
            switch(gameResult.type)
            {
               case GameResultModel.TYPE_TOWER_FIGHT:
                  ui = new TuiJinCheng();
                  (ui as TuiJinCheng).resultImage.bitmapData = SourceManager.instance.getGameResultBitmap(gameResult.appraisal.toLowerCase());
                  (ui as TuiJinCheng).resultImage.y = -(ui as TuiJinCheng).resultImage.height / 2 + 5;
                  (ui as TuiJinCheng).roundValue.text = gameResult.round.toString();
                  (ui as TuiJinCheng).replayeButton.addEventListener(MouseEvent.CLICK,this.replayHandler);
                  (ui as TuiJinCheng).quitButton.addEventListener(MouseEvent.CLICK,this.exitHandler);
                  (ui as TuiJinCheng).getBellyValue.text = gameResult.money.toString();
                  (ui as TuiJinCheng).getExpValue.text = gameResult.teamExp.toString();
                  (ui as TuiJinCheng).getElementStoneValue.text = gameResult.getElementStone.toString();
                  (ui as TuiJinCheng).getEnergyStoneValue.text = gameResult.getEnergyStone.toString();
                  (ui as TuiJinCheng).getDevilSonValue.text = gameResult.devilSonValue.toString();
                  if(result == 0 || result == -1)
                  {
                     (ui as TuiJinCheng).info.htmlText = StringUtil.substitute(Globalization.getString("battle.67"),gameResult.team1Name,gameResult.team2Name);
                  }
                  else
                  {
                     (ui as TuiJinCheng).info.htmlText = StringUtil.substitute(Globalization.getString("battle.66"),gameResult.team1Name,gameResult.team2Name);
                  }
                  item = gameResult.equip;
                  if(Boolean(item) && item.length > 0)
                  {
                     if(item[0])
                     {
                        slotItem = new SlotItem();
                        slotItem.item = item[0];
                        (ui as TuiJinCheng).getItem1.setItem(slotItem,false,false,false);
                     }
                     if(item[1])
                     {
                        slotItem = new SlotItem();
                        slotItem.item = item[1];
                        (ui as TuiJinCheng).getItem2.setItem(slotItem,false,false,false);
                     }
                  }
                  break;
               case GameResultModel.TYPE_SHENYUANZUDUI:
                  ui = new ShenYuanFuBen();
                  (ui as ShenYuanFuBen).resultImage.bitmapData = SourceManager.instance.getGameResultBitmap(gameResult.appraisal.toLowerCase());
                  (ui as ShenYuanFuBen).resultImage.y = -(ui as ShenYuanFuBen).resultImage.height / 2 + 5;
                  (ui as ShenYuanFuBen).roundValue.text = gameResult.round.toString();
                  (ui as ShenYuanFuBen).replayeButton.addEventListener(MouseEvent.CLICK,this.replayHandler);
                  (ui as ShenYuanFuBen).quitButton.addEventListener(MouseEvent.CLICK,this.exitHandler);
                  (ui as ShenYuanFuBen).attackLostValue.htmlText = Globalization.getString("battle.69") + "-" + gameResult.lostBattleTime + " " + Globalization.getString("battle.70") + "-" + gameResult.lostJingLi;
                  (ui as ShenYuanFuBen).defenseLostValue.htmlText = gameResult.teamBHpCost.toString();
                  if(gameResult.getJingLi > 0)
                  {
                     (ui as ShenYuanFuBen).getInfoValue.htmlText = Globalization.getString("battle.70") + "+" + gameResult.getJingLi;
                  }
                  else
                  {
                     (ui as ShenYuanFuBen).stateToTwoLine();
                  }
                  if(result == 0 || result == -1)
                  {
                     (ui as ShenYuanFuBen).info.text = StringUtil.substitute(Globalization.getString("battle.67"),gameResult.team1Name,gameResult.team2Name);
                     (ui as ShenYuanFuBen).info.htmlText = StringUtil.substitute(Globalization.getString("battle.67"),gameResult.team1Name,gameResult.team2Name);
                  }
                  else
                  {
                     StringUtil.substitute(Globalization.getString("battle.66"),gameResult.team1Name,gameResult.team2Name);
                     (ui as ShenYuanFuBen).info.htmlText = StringUtil.substitute(Globalization.getString("battle.66"),gameResult.team1Name,gameResult.team2Name);
                  }
                  break;
               case GameResultModel.TYPE_ARENA:
                  ui = new JingJiChang();
                  (ui as JingJiChang).resultImage.bitmapData = SourceManager.instance.getGameResultBitmap(gameResult.appraisal.toLowerCase());
                  (ui as JingJiChang).resultImage.y = -(ui as JingJiChang).resultImage.height / 2 + 5;
                  (ui as JingJiChang).attackerNameValue.text = gameResult.team1Name;
                  (ui as JingJiChang).underAttackerNameValue.text = gameResult.team2Name;
                  (ui as JingJiChang).gainExperienceValue.text = gameResult.teamExp.toString();
                  (ui as JingJiChang).gainWeiWangValue.text = gameResult.teamPrestige.toString();
                  (ui as JingJiChang).roundValue.text = gameResult.round.toString();
                  (ui as JingJiChang).replayeButton.addEventListener(MouseEvent.CLICK,this.replayHandler);
                  (ui as JingJiChang).quitButton.addEventListener(MouseEvent.CLICK,this.exitHandler);
                  (ui as JingJiChang).attacktip.text = Globalization.getString("battle.12");
                  if(result == 0)
                  {
                     (ui as JingJiChang).resultValue.text = Globalization.getString("battle.13");
                  }
                  else if(result == -1)
                  {
                     (ui as JingJiChang).resultValue.text = Globalization.getString("battle.13");
                  }
                  else
                  {
                     (ui as JingJiChang).resultValue.text = Globalization.getString("battle.14");
                  }
                  break;
               case GameResultModel.TYPE_BOSS:
                  ui = new ShiJieBoss();
                  (ui as ShiJieBoss).resultImage.bitmapData = SourceManager.instance.getGameResultBitmap(gameResult.appraisal.toLowerCase());
                  (ui as ShiJieBoss).resultImage.y = -(ui as ShiJieBoss).resultImage.height / 2 + 5;
                  (ui as ShiJieBoss).attackerNameValue.text = gameResult.team1Name;
                  (ui as ShiJieBoss).underAttackerNameValue.text = gameResult.team2Name;
                  (ui as ShiJieBoss).roundValue.text = gameResult.round.toString();
                  (ui as ShiJieBoss).gainExperienceValue.text = gameResult.teamExp.toString();
                  (ui as ShiJieBoss).gainWeiWangValue.text = gameResult.teamPrestige.toString();
                  (ui as ShiJieBoss).replayeButton.addEventListener(MouseEvent.CLICK,this.replayHandler);
                  (ui as ShiJieBoss).quitButton.addEventListener(MouseEvent.CLICK,this.exitHandler);
                  if(result == 0)
                  {
                     (ui as ShiJieBoss).resultValue.text = Globalization.getString("battle.13");
                  }
                  else if(result == -1)
                  {
                     (ui as ShiJieBoss).resultValue.text = Globalization.getString("battle.13");
                  }
                  else
                  {
                     (ui as ShiJieBoss).resultValue.text = Globalization.getString("battle.15");
                  }
                  break;
               case 0:
               case GameResultModel.TYPE_COPY:
                  ui = new BattleResultPanel();
                  if(BattleConfiger.getInstance().battlePara.isFirstFight)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.LEFT,ui,Globalization.getString("battle.16"),[380,377]]);
                  }
                  (ui as BattleResultPanel).exit.addEventListener(MouseEvent.CLICK,this.exitHandler);
                  (ui as BattleResultPanel).replay.addEventListener(MouseEvent.CLICK,this.replayHandler);
                  if(!gameResult.isWin)
                  {
                     (ui as BattleResultPanel).helpButton.visible = true;
                     (ui as BattleResultPanel).helpButton.addEventListener(MouseEvent.CLICK,this.showHelpMenu);
                  }
                  else
                  {
                     (ui as BattleResultPanel).helpButton.visible = false;
                     (ui as BattleResultPanel).helpButton.removeEventListener(MouseEvent.CLICK,this.showHelpMenu);
                  }
                  break;
               case GameResultModel.TYPE_GUILD_SINGLE:
                  ui = new GongHuiZhan1V1();
                  (ui as GongHuiZhan1V1).resultImage.bitmapData = SourceManager.instance.getGameResultBitmap(gameResult.appraisal.toLowerCase());
                  (ui as GongHuiZhan1V1).resultImage.y = -(ui as GongHuiZhan1V1).resultImage.height / 2 + 5;
                  (ui as GongHuiZhan1V1).attackerNameValue.text = gameResult.team1Name;
                  (ui as GongHuiZhan1V1).underAttackerNameValue.text = gameResult.team2Name;
                  (ui as GongHuiZhan1V1).roundValue.text = gameResult.round.toString();
                  (ui as GongHuiZhan1V1).replayeButton.addEventListener(MouseEvent.CLICK,this.replayHandler);
                  (ui as GongHuiZhan1V1).quitButton.addEventListener(MouseEvent.CLICK,this.exitHandler);
                  (ui as GongHuiZhan1V1).attacktip.text = Globalization.getString("battle.17");
                  if(result == 0)
                  {
                     (ui as GongHuiZhan1V1).resultValue.text = Globalization.getString("battle.13");
                  }
                  else if(result == -1)
                  {
                     (ui as GongHuiZhan1V1).resultValue.text = Globalization.getString("battle.13");
                  }
                  else
                  {
                     (ui as GongHuiZhan1V1).resultValue.text = Globalization.getString("battle.14");
                  }
                  break;
               case GameResultModel.TYPE_GUILD_TOTAL:
                  ui = new GongHuiZhan();
                  (ui as GongHuiZhan).resultImage.bitmapData = SourceManager.instance.getGameResultBitmap(gameResult.appraisal.toLowerCase());
                  (ui as GongHuiZhan).resultImage.y = -(ui as GongHuiZhan).resultImage.height / 2 + 5;
                  (ui as GongHuiZhan).attackerNameValue.text = gameResult.team1Name;
                  (ui as GongHuiZhan).underAttackerNameValue.text = gameResult.team2Name;
                  (ui as GongHuiZhan).gainGongXianValue.text = gameResult.gainGongXian.toString();
                  (ui as GongHuiZhan).gainWeiWangValue.text = gameResult.teamPrestige.toString();
                  (ui as GongHuiZhan).roundValue.text = gameResult.round.toString();
                  (ui as GongHuiZhan).replayeButton.addEventListener(MouseEvent.CLICK,this.replayHandler);
                  (ui as GongHuiZhan).quitButton.addEventListener(MouseEvent.CLICK,this.exitHandler);
                  (ui as GongHuiZhan).attacktip.text = Globalization.getString("battle.17");
                  if(result == 0)
                  {
                     (ui as GongHuiZhan).resultValue.text = Globalization.getString("battle.13");
                  }
                  else if(result == -1)
                  {
                     (ui as GongHuiZhan).resultValue.text = Globalization.getString("battle.13");
                  }
                  else
                  {
                     (ui as GongHuiZhan).resultValue.text = Globalization.getString("battle.14");
                  }
                  break;
               case GameResultModel.TYPE_TUANDUIZHAN:
                  ui = new GangKouGongDa();
                  (ui as GangKouGongDa).resultImage.bitmapData = SourceManager.instance.getGameResultBitmap(gameResult.appraisal.toLowerCase());
                  (ui as GangKouGongDa).resultImage.y = -(ui as GangKouGongDa).resultImage.height / 2 + 5;
                  (ui as GangKouGongDa).attackerNameValue.text = gameResult.team1Name;
                  (ui as GangKouGongDa).underAttackerNameValue.text = gameResult.team2Name;
                  (ui as GangKouGongDa).attackerLostValue.text = gameResult.teamAHpCost.toString();
                  (ui as GangKouGongDa).defenderLostValue.text = gameResult.teamBHpCost.toString();
                  (ui as GangKouGongDa).gainWeiWangValue.visible = false;
                  (ui as GangKouGongDa).gainWeiWangLabel.visible = false;
                  (ui as GangKouGongDa).gainWeiWangSkin.visible = false;
                  (ui as GangKouGongDa).roundValue.text = gameResult.round.toString();
                  (ui as GangKouGongDa).replayeButton.addEventListener(MouseEvent.CLICK,this.replayHandler);
                  (ui as GangKouGongDa).quitButton.addEventListener(MouseEvent.CLICK,this.exitHandler);
                  (ui as GangKouGongDa).attacktip.text = Globalization.getString("battle.17");
                  if(result == 0)
                  {
                     (ui as GangKouGongDa).resultValue.text = Globalization.getString("battle.13");
                  }
                  else if(result == -1)
                  {
                     (ui as GangKouGongDa).resultValue.text = Globalization.getString("battle.13");
                  }
                  else
                  {
                     (ui as GangKouGongDa).resultValue.text = Globalization.getString("battle.14");
                  }
                  break;
               case GameResultModel.TYPE_HARBOR:
                  ui = new GangKouGongDa();
                  (ui as GangKouGongDa).resultImage.bitmapData = SourceManager.instance.getGameResultBitmap(gameResult.appraisal.toLowerCase());
                  (ui as GangKouGongDa).resultImage.y = -(ui as GangKouGongDa).resultImage.height / 2 + 5;
                  (ui as GangKouGongDa).attackerNameValue.text = gameResult.team1Name;
                  (ui as GangKouGongDa).underAttackerNameValue.text = gameResult.team2Name;
                  (ui as GangKouGongDa).attackerLostValue.text = gameResult.teamAHpCost.toString();
                  (ui as GangKouGongDa).defenderLostValue.text = gameResult.teamBHpCost.toString();
                  (ui as GangKouGongDa).gainWeiWangValue.text = gameResult.teamPrestige.toString();
                  (ui as GangKouGongDa).roundValue.text = gameResult.round.toString();
                  (ui as GangKouGongDa).replayeButton.addEventListener(MouseEvent.CLICK,this.replayHandler);
                  (ui as GangKouGongDa).quitButton.addEventListener(MouseEvent.CLICK,this.exitHandler);
                  (ui as GangKouGongDa).attacktip.text = Globalization.getString("battle.17");
                  if(result == 0)
                  {
                     (ui as GangKouGongDa).resultValue.text = Globalization.getString("battle.13");
                  }
                  else if(result == -1)
                  {
                     (ui as GangKouGongDa).resultValue.text = Globalization.getString("battle.13");
                  }
                  else
                  {
                     (ui as GangKouGongDa).resultValue.text = Globalization.getString("battle.14");
                  }
                  break;
               case GameResultModel.TYPE_RESOURCE:
                  ui = new ZiYuanZhan();
                  (ui as ZiYuanZhan).resultImage.bitmapData = SourceManager.instance.getGameResultBitmap(gameResult.appraisal.toLowerCase());
                  (ui as ZiYuanZhan).resultImage.y = -(ui as ZiYuanZhan).resultImage.height / 2 + 5;
                  (ui as ZiYuanZhan).attackerNameValue.text = gameResult.team1Name;
                  (ui as ZiYuanZhan).underAttackerNameValue.text = gameResult.team2Name;
                  (ui as ZiYuanZhan).attackerLostValue.text = gameResult.teamAHpCost.toString();
                  (ui as ZiYuanZhan).defenderLostValue.text = gameResult.teamBHpCost.toString();
                  (ui as ZiYuanZhan).underAttackerNameValue2.text = gameResult.team2Name;
                  (ui as ZiYuanZhan).roundValue.text = gameResult.round.toString();
                  (ui as ZiYuanZhan).replayeButton.addEventListener(MouseEvent.CLICK,this.replayHandler);
                  (ui as ZiYuanZhan).quitButton.addEventListener(MouseEvent.CLICK,this.exitHandler);
                  if(result != 1)
                  {
                     (ui as ZiYuanZhan).resultValue.text = Globalization.getString("battle.18");
                     (ui as ZiYuanZhan).resultValue2.text = Globalization.getString("Globalization.61");
                     (ui as ZiYuanZhan).endTip.text = Globalization.getString("battle.19");
                  }
                  else
                  {
                     (ui as ZiYuanZhan).resultValue.text = Globalization.getString("battle.14");
                     (ui as ZiYuanZhan).resultValue2.text = Globalization.getString("battle.20");
                     (ui as ZiYuanZhan).endTip.text = Globalization.getString("battle.14");
                  }
                  break;
               case GameResultModel.TYPE_TEAM:
                  ui = new DuoRenZuDui();
                  (ui as DuoRenZuDui).resultImage.bitmapData = SourceManager.instance.getGameResultBitmap(gameResult.appraisal.toLowerCase());
                  (ui as DuoRenZuDui).resultImage.y = -(ui as DuoRenZuDui).resultImage.height / 2 + 5;
                  (ui as DuoRenZuDui).attackerNameValue.text = gameResult.team1Name;
                  (ui as DuoRenZuDui).underAttackerNameValue.text = gameResult.team2Name;
                  (ui as DuoRenZuDui).attackerLostValue.text = gameResult.teamAHpCost.toString();
                  (ui as DuoRenZuDui).gainExperienceValue.text = gameResult.teamPrestige.toString();
                  (ui as DuoRenZuDui).roundValue.text = gameResult.round.toString();
                  (ui as DuoRenZuDui).replayeButton.addEventListener(MouseEvent.CLICK,this.replayHandler);
                  (ui as DuoRenZuDui).quitButton.addEventListener(MouseEvent.CLICK,this.exitHandler);
                  (ui as DuoRenZuDui).attacktip.text = Globalization.getString("battle.17");
                  if(result == 0)
                  {
                     (ui as DuoRenZuDui).resultValue.text = Globalization.getString("battle.13");
                  }
                  else if(result == -1)
                  {
                     (ui as DuoRenZuDui).resultValue.text = Globalization.getString("battle.13");
                  }
                  else
                  {
                     (ui as DuoRenZuDui).resultValue.text = Globalization.getString("battle.14");
                  }
                  item1 = gameResult.equip;
                  if(Boolean(item1) && item1.length > 0)
                  {
                     if(item1[0])
                     {
                        slotItem1 = new SlotItem();
                        slotItem1.item = item1[0];
                        (ui as DuoRenZuDui).item1.setItem(slotItem1,false,false,false);
                     }
                     if(item1[1])
                     {
                        slotItem1 = new SlotItem();
                        slotItem1.item = item1[1];
                        (ui as DuoRenZuDui).item2.setItem(slotItem1,false,false,false);
                     }
                     if(item1[2])
                     {
                        slotItem1 = new SlotItem();
                        slotItem1.item = item1[2];
                        (ui as DuoRenZuDui).item3.setItem(slotItem1,false,false,false);
                     }
                  }
                  break;
               case GameResultModel.TYPE_TREASURE:
                  ui = new XunBaoDaJie();
                  (ui as XunBaoDaJie).resultImage.bitmapData = SourceManager.instance.getGameResultBitmap(gameResult.appraisal.toLowerCase());
                  (ui as XunBaoDaJie).resultImage.y = -(ui as XunBaoDaJie).resultImage.height / 2 + 5;
                  (ui as XunBaoDaJie).attackerNameValue.text = gameResult.team1Name;
                  (ui as XunBaoDaJie).underAttackerNameValue.text = gameResult.team2Name;
                  (ui as XunBaoDaJie).gainMoneyValue.text = gameResult.money.toString();
                  (ui as XunBaoDaJie).gainWeiWangValue.text = gameResult.teamPrestige.toString();
                  (ui as XunBaoDaJie).roundValue.text = gameResult.round.toString();
                  (ui as XunBaoDaJie).attacktip.text = Globalization.getString("battle.21");
                  (ui as XunBaoDaJie).replayeButton.addEventListener(MouseEvent.CLICK,this.replayHandler);
                  (ui as XunBaoDaJie).quitButton.addEventListener(MouseEvent.CLICK,this.exitHandler);
                  if(result == 0)
                  {
                     (ui as XunBaoDaJie).resultValue.text = Globalization.getString("battle.13");
                  }
                  else if(result == -1)
                  {
                     (ui as XunBaoDaJie).resultValue.text = Globalization.getString("battle.13");
                  }
                  else
                  {
                     (ui as XunBaoDaJie).resultValue.text = Globalization.getString("battle.15");
                  }
                  break;
               case GameResultModel.TYPE_VASSAL:
                  ui = new ZhengFuXiaShu();
                  (ui as ZhengFuXiaShu).resultImage.bitmapData = SourceManager.instance.getGameResultBitmap(gameResult.appraisal.toLowerCase());
                  (ui as ZhengFuXiaShu).resultImage.y = -(ui as ZhengFuXiaShu).resultImage.height / 2 + 5;
                  (ui as ZhengFuXiaShu).attackerNameValue.text = gameResult.team1Name;
                  (ui as ZhengFuXiaShu).underAttackerNameValue.text = gameResult.team2Name;
                  (ui as ZhengFuXiaShu).attackerNameValue2.text = gameResult.team1Name;
                  (ui as ZhengFuXiaShu).underAttackerNameValue2.text = gameResult.team2Name;
                  (ui as ZhengFuXiaShu).roundValue.text = gameResult.round.toString();
                  (ui as ZhengFuXiaShu).replayeButton.addEventListener(MouseEvent.CLICK,this.replayHandler);
                  (ui as ZhengFuXiaShu).quitButton.addEventListener(MouseEvent.CLICK,this.exitHandler);
                  (ui as ZhengFuXiaShu).attackLabel.text = Globalization.getString("battle.22");
                  if(result != 1)
                  {
                     (ui as ZhengFuXiaShu).resultValue.text = Globalization.getString("battle.13");
                     (ui as ZhengFuXiaShu).tip1.visible = false;
                     (ui as ZhengFuXiaShu).endLabel.visible = false;
                     (ui as ZhengFuXiaShu).attackerNameValue2.visible = false;
                     (ui as ZhengFuXiaShu).underAttackerNameValue2.visible = false;
                  }
                  else
                  {
                     (ui as ZhengFuXiaShu).resultValue.text = Globalization.getString("battle.15");
                     (ui as ZhengFuXiaShu).tip1.visible = true;
                     (ui as ZhengFuXiaShu).tip1.text = Globalization.getString("battle.23");
                     (ui as ZhengFuXiaShu).endLabel.visible = true;
                     (ui as ZhengFuXiaShu).endLabel.text = Globalization.getString("battle.24");
                  }
                  break;
               case GameResultModel.TYPE_FANKANG:
                  ui = new FanKang();
                  (ui as FanKang).resultImage.bitmapData = SourceManager.instance.getGameResultBitmap(gameResult.appraisal.toLowerCase());
                  (ui as FanKang).resultImage.y = -(ui as FanKang).resultImage.height / 2 + 5;
                  (ui as FanKang).attackerNameValue.text = gameResult.team1Name;
                  (ui as FanKang).underAttackerNameValue.text = gameResult.team2Name;
                  (ui as FanKang).roundValue.text = gameResult.round.toString();
                  (ui as FanKang).replayeButton.addEventListener(MouseEvent.CLICK,this.replayHandler);
                  (ui as FanKang).quitButton.addEventListener(MouseEvent.CLICK,this.exitHandler);
                  (ui as FanKang).attacktip.text = Globalization.getString("battle.25");
                  if(result != 1)
                  {
                     (ui as FanKang).resultValue.text = Globalization.getString("battle.13");
                  }
                  else
                  {
                     (ui as FanKang).resultValue.text = Globalization.getString("battle.15");
                  }
                  break;
               case GameResultModel.TYPE_LEITAISAI:
                  ui = new LeiTaiSai();
                  (ui as LeiTaiSai).resultImage.bitmapData = SourceManager.instance.getGameResultBitmap(gameResult.appraisal.toLowerCase());
                  (ui as LeiTaiSai).resultImage.y = -(ui as LeiTaiSai).resultImage.height / 2 + 5;
                  (ui as LeiTaiSai).attackerNameValue.text = gameResult.team1Name;
                  (ui as LeiTaiSai).underAttackerNameValue.text = gameResult.team2Name;
                  (ui as LeiTaiSai).roundValue.text = gameResult.round.toString();
                  (ui as LeiTaiSai).replayeButton.addEventListener(MouseEvent.CLICK,this.replayHandler);
                  (ui as LeiTaiSai).quitButton.addEventListener(MouseEvent.CLICK,this.exitHandler);
                  if(result != 1)
                  {
                     (ui as LeiTaiSai).resultValue.text = Globalization.getString("battle.13");
                  }
                  else
                  {
                     (ui as LeiTaiSai).resultValue.text = Globalization.getString("battle.15");
                  }
                  break;
               case GameResultModel.TYPE_LUEDUO:
                  ui = new LueDuoWindow();
                  (ui as LueDuoWindow).resultImage.bitmapData = SourceManager.instance.getGameResultBitmap(gameResult.appraisal.toLowerCase());
                  (ui as LueDuoWindow).resultImage.y = -(ui as LueDuoWindow).resultImage.height / 2 + 5;
                  (ui as LueDuoWindow).attackerNameValue.text = gameResult.team1Name;
                  (ui as LueDuoWindow).underAttackerNameValue.text = gameResult.team2Name;
                  (ui as LueDuoWindow).roundValue.text = gameResult.round.toString();
                  (ui as LueDuoWindow).replayeButton.addEventListener(MouseEvent.CLICK,this.replayHandler);
                  (ui as LueDuoWindow).quitButton.addEventListener(MouseEvent.CLICK,this.exitHandler);
                  (ui as LueDuoWindow).attacktip.text = Globalization.getString("battle.65");
                  if(result == 0)
                  {
                     (ui as LueDuoWindow).resultValue.text = Globalization.getString("battle.13");
                  }
                  else if(result == -1)
                  {
                     (ui as LueDuoWindow).resultValue.text = Globalization.getString("battle.13");
                  }
                  else
                  {
                     (ui as LueDuoWindow).resultValue.text = Globalization.getString("battle.14");
                  }
                  break;
               case GameResultModel.PUSH_TOWER:
                  ui = new PushTowerResult();
                  (ui as PushTowerResult).resultImage.bitmapData = SourceManager.instance.getGameResultBitmap(gameResult.appraisal.toLowerCase());
                  (ui as PushTowerResult).resultImage.y = -(ui as PushTowerResult).resultImage.height / 2 + 5;
                  (ui as PushTowerResult).attackerNameValue.text = gameResult.team1Name;
                  (ui as PushTowerResult).underAttackerNameValue.text = gameResult.team2Name;
                  (ui as PushTowerResult).attackerLostValue.text = gameResult.teamAHpCost.toString();
                  (ui as PushTowerResult).defenderLostValue.text = gameResult.teamBHpCost.toString();
                  (ui as PushTowerResult).underAttackerNameValue2.text = gameResult.team2Name;
                  (ui as PushTowerResult).roundValue.text = gameResult.round.toString();
                  (ui as PushTowerResult).replayeButton.addEventListener(MouseEvent.CLICK,this.replayHandler);
                  (ui as PushTowerResult).quitButton.addEventListener(MouseEvent.CLICK,this.exitHandler);
                  if(result != 1)
                  {
                     (ui as PushTowerResult).resultValue.text = Globalization.getString("battle.18");
                     (ui as PushTowerResult).resultValue2.text = Globalization.getString("Globalization.61");
                     (ui as PushTowerResult).endTip.text = Globalization.getString("battle.19");
                  }
                  else
                  {
                     (ui as PushTowerResult).resultValue.text = Globalization.getString("battle.14");
                     (ui as PushTowerResult).resultValue2.text = Globalization.getString("battle.20");
                     (ui as PushTowerResult).endTip.text = Globalization.getString("battle.44");
                  }
                  (ui as PushTowerResult).level.text = "Lv." + gameResult.data.reward.level;
                  (ui as PushTowerResult).expUpinfo.text = "+" + gameResult.data.reward.exp;
                  xmls = XmlManager.tuitu_fightLevel.elements().(@level == int(gameResult.data.reward.level + 1));
                  if(Boolean(xmls) && xmls.length() > 0)
                  {
                     ratio = gameResult.data.reward.exp / Number(xmls[0].@exp);
                     (ui as PushTowerResult).proBar.updateProgress(ratio,true);
                  }
                  else
                  {
                     (ui as PushTowerResult).proBar.updateProgress(1,true);
                  }
                  if(result == 0 || result == -1)
                  {
                     (ui as PushTowerResult).refreshCountLab.visible = (ui as PushTowerResult).refreshCount.visible = (ui as PushTowerResult).failCountLab.visible = (ui as PushTowerResult).failCount.visible = false;
                     (ui as PushTowerResult).height -= 140;
                     (ui as PushTowerResult).replayeButton.y -= 120;
                     (ui as PushTowerResult).quitButton.y -= 120;
                     (ui as PushTowerResult).itemBackSkin.visible = (ui as PushTowerResult).gainEquip.visible = (ui as PushTowerResult).labelItemSkin.visible = (ui as PushTowerResult).labelOfItem.visible = false;
                  }
                  else
                  {
                     (ui as PushTowerResult).refreshCount.text = "+" + gameResult.data.reward.refresh;
                     (ui as PushTowerResult).failCount.text = "+" + gameResult.data.reward.fail;
                     if(gameResult.data.reward.refresh == 0 && gameResult.data.reward.fail == 0)
                     {
                        (ui as PushTowerResult).refreshCountLab.visible = (ui as PushTowerResult).refreshCount.visible = (ui as PushTowerResult).failCountLab.visible = (ui as PushTowerResult).failCount.visible = false;
                     }
                  }
                  if((ui as PushTowerResult).gainEquip != null)
                  {
                     if(Boolean(gameResult.equip) && gameResult.equip.length > 0)
                     {
                        num = int(gameResult.equip.length);
                        i = 0;
                        while(i < num)
                        {
                           (ui as PushTowerResult).gainEquip.addItem(gameResult.equip[i]);
                           i++;
                        }
                     }
                  }
                  break;
               case GameResultModel.GUILD_DEFEND:
                  ui = new GuildDefendBattle();
                  (ui as GuildDefendBattle).setResultData(gameResult,result);
                  (ui as GuildDefendBattle).setGainEquip(gameResult);
                  (ui as GuildDefendBattle).replayeButton.addEventListener(MouseEvent.CLICK,this.replayHandler);
                  (ui as GuildDefendBattle).quitButton.addEventListener(MouseEvent.CLICK,this.exitHandler);
                  break;
               case GameResultModel.STRONG_WORLD_FIGHT:
                  ui = new StrongWorldResultPanel();
                  tempUi = ui as StrongWorldResultPanel;
                  tempUi.exit.addEventListener(MouseEvent.CLICK,this.exitHandler);
                  tempUi.replay.addEventListener(MouseEvent.CLICK,this.replayHandler);
                  if(!gameResult.isWin)
                  {
                     tempUi.helpButton.visible = false;
                  }
                  else
                  {
                     tempUi.helpButton.visible = false;
                  }
                  tempUi.leftFightNumLb.htmlText = StringUtil.substitute(Globalization.getString("StrongWorldFight.10"),int(gameResult.data.reward.retry));
                  if(gameResult.data.reward.retry >= 1)
                  {
                     tempUi.againFightBtn.x = 260;
                     tempUi.exit.x = 170;
                     tempUi.replay.x = 80;
                     tempUi.againFightBtn.visible = true;
                     tempUi.againFightBtn.addEventListener(MouseEvent.CLICK,this.againFightHandler);
                  }
                  else
                  {
                     tempUi.againFightBtn.visible = false;
                     tempUi.againFightBtn.removeEventListener(MouseEvent.CLICK,this.againFightHandler);
                  }
                  if(gameResult.data.reward.prize == 1)
                  {
                     tempUi.replay.x = 80;
                     tempUi.exit.x = 170;
                     if(gameResult.data.reward.retry >= 1)
                     {
                        tempUi.getRewardBtn.x = 350;
                     }
                     else
                     {
                        tempUi.getRewardBtn.x = 260;
                     }
                     tempUi.getRewardBtn.visible = true;
                     tempUi.getRewardBtn.addEventListener(MouseEvent.CLICK,this.getRewardHandler);
                  }
                  else
                  {
                     tempUi.getRewardBtn.visible = false;
                     tempUi.getRewardBtn.removeEventListener(MouseEvent.CLICK,this.getRewardHandler);
                  }
                  if(gameResult.data.reward.uid != MainData.getInstance().userData.uid)
                  {
                     tempUi.againFightBtn.visible = false;
                     tempUi.getRewardBtn.visible = false;
                  }
                  tempUi.helpButton.visible = false;
                  break;
               case GameResultModel.TWELVE_MODULE_FIGHT:
                  resultUI = new TwelveMountainResultPanel();
                  resultUI.exit.addEventListener(MouseEvent.CLICK,this.exitHandler);
                  resultUI.replay.addEventListener(MouseEvent.CLICK,this.replayHandler);
                  resultUI.helpButton.visible = false;
                  if(gameResult.isWin)
                  {
                     resultUI.replay.x = 80;
                     resultUI.exit.x = 170;
                     resultUI.getRewardBtn.x = 260;
                     resultUI.getDoubleRewardBtn.x = 350;
                     resultUI.getRewardBtn.visible = true;
                     resultUI.getDoubleRewardBtn.visible = true;
                     this.chooseHard = gameResult.data.reward.checkpoint_id;
                     this.diffcult = gameResult.data.reward.difficult;
                     resultUI.getRewardBtn.addEventListener(MouseEvent.CLICK,this.getTwelveRewardHandler);
                     resultUI.getDoubleRewardBtn.addEventListener(MouseEvent.CLICK,this.getTwelveDoubleRewardHandler);
                  }
                  else
                  {
                     resultUI.getRewardBtn.visible = false;
                     resultUI.getDoubleRewardBtn.visible = false;
                     resultUI.getRewardBtn.removeEventListener(MouseEvent.CLICK,this.getTwelveRewardHandler);
                     resultUI.getDoubleRewardBtn.removeEventListener(MouseEvent.CLICK,this.getTwelveDoubleRewardHandler);
                  }
                  if(gameResult.data.reward.uid != MainData.getInstance().userData.uid)
                  {
                     resultUI.getDoubleRewardBtn.visible = false;
                     resultUI.getRewardBtn.visible = false;
                  }
                  resultUI.helpButton.visible = false;
                  if(resultUI)
                  {
                     resultUI.closeHander = this.closeHandler;
                  }
                  return resultUI;
               default:
                  ui = new BattleResultPanel();
            }
         }
         if(ui)
         {
            ui.closeHander = this.closeHandler;
         }
         return ui;
      }
      
      private function closeHandler() : void
      {
         this._clickedExitButton = false;
         this._clickReplay = false;
         this.sendQuit();
      }
      
      protected function showHelpMenu(param1:MouseEvent) : void
      {
         PopUpCenter.addPopUp(BattleHelpWindow.NAME,new BattleHelpWindow(),true,true);
      }
      
      protected function exitHandler(param1:MouseEvent) : void
      {
         this._clickReplay = false;
         if(BattleConfiger.getInstance().battlePara.isFirstFight)
         {
            AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this.viewComponent);
         }
         this._clickedExitButton = true;
         (this.getViewComponent() as WindowModel).close();
         this.sendQuit();
      }
      
      protected function replayHandler(param1:MouseEvent) : void
      {
         this._clickReplay = true;
         this._clickedExitButton = false;
         (this.getViewComponent() as WindowModel).close();
         this.sendQuit();
         var _loc2_:BattleModuleParams = BattleConfiger.getInstance().battlePara;
         sendNotification(NoticeConst.ENTER_BATTLE,_loc2_);
      }
      
      private function sendQuit() : void
      {
         this._clickedExitButton = false;
         this._clickReplay = false;
         var _loc1_:ModuleParams = new ModuleParams(ModuleName.module_battle_result,ModuleParams.act_Close);
         sendNotification(NoticeConst.HANDLE_MODULE,_loc1_);
         sendNotification(NoticeConst.BATTLE_PLAY_END_INFO,BattleConfiger.getInstance().battlePara);
      }
      
      private function againFightHandler(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.STRONG_WORLD_BATTLE_FIGHTAGAIN);
         this.exitHandler(null);
      }
      
      private function getRewardHandler(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.STRONG_WORLD_BATTLE_GETREWARD);
         this.exitHandler(null);
      }
      
      private function getTwelveRewardHandler(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.SC_PEAKEDNESS_GETLEVELAWRD,{
            "type":this.chooseHard - 1,
            "difficult":this.diffcult,
            "isDouble":false
         });
         this.exitHandler(null);
      }
      
      private function getTwelveDoubleRewardHandler(param1:MouseEvent) : void
      {
         var str:String;
         var okfun:Function = null;
         var e:MouseEvent = param1;
         okfun = function():void
         {
            AppFacade.instance.sendNotification(NoticeConst.SC_PEAKEDNESS_GETLEVELAWRD,{
               "type":chooseHard - 1,
               "difficult":diffcult,
               "isDouble":true
            });
            exitHandler(null);
         };
         var goldStr:String = XmlManager.mountain_challengeXml.children().attribute("goldlRewordCost");
         var goldArr:Array = goldStr.split(",");
         var goldCostArr:Array = String(goldArr[this.chooseHard - 1]).split("|");
         var goldIndex:int = this.diffcult - 1;
         var goldCost:int = int(goldCostArr[goldIndex]);
         if(MainData.getInstance().userData.gold_num < goldCost)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("hireHero.60"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         str = StringUtil.substitute(Globalization.getString("hireHero.6"),goldCost);
         PopUpCenter.confirmWin(str,okfun,null,0,true);
      }
   }
}

