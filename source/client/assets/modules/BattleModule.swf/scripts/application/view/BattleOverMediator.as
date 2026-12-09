package application.view
{
   import application.model.BattleDataProxy;
   import application.view.battleHelp.BattleHelpWindow;
   import application.view.battleResult.BattleResultPanel;
   import application.view.battleResult.BloodWarResultPanel;
   import application.view.battleResult.PartnertrialResultPanel;
   import application.view.battleResult.StrongWorldResultPanel;
   import application.view.battleResult.TwelveMountainResultPanel;
   import application.view.battleResult.window.DuoRenZuDui;
   import application.view.battleResult.window.FanKang;
   import application.view.battleResult.window.GangKouGongDa;
   import application.view.battleResult.window.GongHuiZhan;
   import application.view.battleResult.window.GongHuiZhan1V1;
   import application.view.battleResult.window.GuildDefendBattle;
   import application.view.battleResult.window.JingJiChang;
   import application.view.battleResult.window.KaPaiZhanDou;
   import application.view.battleResult.window.LeiTaiSai;
   import application.view.battleResult.window.LueDuoWindow;
   import application.view.battleResult.window.PirateArenaResult;
   import application.view.battleResult.window.PushTowerResult;
   import application.view.battleResult.window.RandomBossResultWindown;
   import application.view.battleResult.window.ShenYuanFuBen;
   import application.view.battleResult.window.ShiJieBoss;
   import application.view.battleResult.window.TeamConquestResult;
   import application.view.battleResult.window.TuiJinCheng;
   import application.view.battleResult.window.XunBaoDaJie;
   import application.view.battleResult.window.ZhengFuXiaShu;
   import application.view.battleResult.window.ZiYuanZhan;
   import battleConfig.BattleConfiger;
   import battleConfig.BattleNotificationsNames;
   import flash.display.DisplayObject;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.manager.XmlManager;
   import game.modules.guide.view.GuideArrow;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.Core;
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
   
   public class BattleOverMediator extends Mediator
   {
      
      public static const NAME:String = "BattleOverMediator";
      
      public static const WINDOW_NAME_OF_BATTLE:String = "WINDOW_NAME_OF_BATTLE";
      
      private var _clickReplay:Boolean;
      
      private var _clickedExitButton:Boolean;
      
      private var chooseHard:int;
      
      private var diffcult:int;
      
      public function BattleOverMediator()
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
                  sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this.viewComponent);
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
         var resultUI:WindowModel = null;
         var gameResult:GameResultModel = null;
         var result:int = 0;
         var pushXml1:XML = null;
         var xmls:XMLList = null;
         var pushOld:int = 0;
         var ratio:Number = NaN;
         var num2:int = 0;
         var i2:int = 0;
         var num3:int = 0;
         var i3:int = 0;
         var item2:Array = null;
         var slotItem2:SlotItem = null;
         var numn3:int = 0;
         var ii3:int = 0;
         this._clickedExitButton = false;
         pro = facade.retrieveProxy(BattleDataProxy.NAME) as BattleDataProxy;
         if(pro)
         {
            if(pro.gameResult == null)
            {
               pro.iniGameResultModel();
            }
            gameResult = pro.gameResult;
            result = this.getResultString(gameResult.appraisal);
            switch(gameResult.type)
            {
               case GameResultModel.TYPE_KA_PAI:
                  resultUI = new KaPaiZhanDou();
                  (resultUI as KaPaiZhanDou).setResultData(gameResult,result);
                  (resultUI as KaPaiZhanDou).replayeButton.addEventListener(MouseEvent.CLICK,this.replayHandler);
                  (resultUI as KaPaiZhanDou).quitButton.addEventListener(MouseEvent.CLICK,this.exitHandler);
                  break;
               case GameResultModel.TYPE_TOWER_FIGHT:
                  resultUI = new TuiJinCheng();
                  (resultUI as TuiJinCheng).setResultData(gameResult,result);
                  (resultUI as TuiJinCheng).replayeButton.addEventListener(MouseEvent.CLICK,this.replayHandler);
                  (resultUI as TuiJinCheng).quitButton.addEventListener(MouseEvent.CLICK,this.exitHandler);
                  break;
               case GameResultModel.RANDOM_BOSS:
                  resultUI = new RandomBossResultWindown();
                  (resultUI as ShenYuanFuBen).setResultData(gameResult,result,GameResultModel.RANDOM_BOSS);
                  (resultUI as ShenYuanFuBen).replayeButton.addEventListener(MouseEvent.CLICK,this.replayHandler);
                  (resultUI as ShenYuanFuBen).quitButton.addEventListener(MouseEvent.CLICK,this.exitHandler);
                  (resultUI as RandomBossResultWindown).setAward(gameResult.data.reward);
                  (resultUI as RandomBossResultWindown).setGainEquip(gameResult);
                  break;
               case GameResultModel.TYPE_SHENYUANZUDUI:
                  resultUI = new ShenYuanFuBen();
                  (resultUI as ShenYuanFuBen).setResultData(gameResult,result);
                  (resultUI as ShenYuanFuBen).replayeButton.addEventListener(MouseEvent.CLICK,this.replayHandler);
                  (resultUI as ShenYuanFuBen).quitButton.addEventListener(MouseEvent.CLICK,this.exitHandler);
                  break;
               case GameResultModel.TYPE_ARENA:
                  resultUI = new JingJiChang();
                  (resultUI as JingJiChang).setResultData(gameResult,result);
                  (resultUI as JingJiChang).initEquip(gameResult.equip);
                  (resultUI as JingJiChang).replayeButton.addEventListener(MouseEvent.CLICK,this.replayHandler);
                  (resultUI as JingJiChang).quitButton.addEventListener(MouseEvent.CLICK,this.exitHandler);
                  break;
               case GameResultModel.GUILD_DEFEND:
                  resultUI = new GuildDefendBattle();
                  (resultUI as GuildDefendBattle).setResultData(gameResult,result);
                  (resultUI as GuildDefendBattle).setGainEquip(gameResult);
                  (resultUI as GuildDefendBattle).replayeButton.addEventListener(MouseEvent.CLICK,this.replayHandler);
                  (resultUI as GuildDefendBattle).quitButton.addEventListener(MouseEvent.CLICK,this.exitHandler);
                  break;
               case GameResultModel.TYPE_BOSS:
                  resultUI = new ShiJieBoss();
                  (resultUI as ShiJieBoss).setResultData(gameResult,result);
                  (resultUI as ShiJieBoss).replayeButton.addEventListener(MouseEvent.CLICK,this.replayHandler);
                  (resultUI as ShiJieBoss).quitButton.addEventListener(MouseEvent.CLICK,this.exitHandler);
                  break;
               case 0:
               case GameResultModel.BLOOD_WAR:
                  resultUI = new BloodWarResultPanel();
                  if(BattleConfiger.getInstance().battlePara.isFirstFight)
                  {
                     sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.LEFT,resultUI,Globalization.getString("battle.16"),[380,377]]);
                  }
                  (resultUI as BattleResultPanel).exit.addEventListener(MouseEvent.CLICK,this.exitHandler);
                  (resultUI as BattleResultPanel).replay.addEventListener(MouseEvent.CLICK,this.replayHandler);
                  if(!gameResult.isWin)
                  {
                     (resultUI as BattleResultPanel).helpButton.visible = true;
                     (resultUI as BattleResultPanel).helpButton.addEventListener(MouseEvent.CLICK,this.showHelpMenu);
                  }
                  else
                  {
                     (resultUI as BattleResultPanel).helpButton.visible = false;
                     (resultUI as BattleResultPanel).helpButton.removeEventListener(MouseEvent.CLICK,this.showHelpMenu);
                  }
                  (resultUI as BloodWarResultPanel).formatInfo(gameResult.data.reward.blood_level,gameResult.data.reward.blood_armyid,gameResult.data.reward.blood_hardlv,gameResult.data.reward.blood_star,gameResult.appraisal);
                  (resultUI as BattleResultPanel).helpButton.visible = false;
                  break;
               case GameResultModel.PUSH_TOWER:
                  resultUI = new PushTowerResult();
                  (resultUI as PushTowerResult).resultImage.bitmapData = SourceManager.instance.getGameResultBitmap(gameResult.appraisal.toLowerCase());
                  (resultUI as PushTowerResult).resultImage.y = -(resultUI as PushTowerResult).resultImage.height / 2 + 5;
                  (resultUI as PushTowerResult).attackerNameValue.text = gameResult.team1Name;
                  (resultUI as PushTowerResult).underAttackerNameValue.text = gameResult.team2Name;
                  (resultUI as PushTowerResult).attackerLostValue.text = gameResult.teamAHpCost.toString();
                  (resultUI as PushTowerResult).defenderLostValue.text = gameResult.teamBHpCost.toString();
                  (resultUI as PushTowerResult).underAttackerNameValue2.text = gameResult.team2Name;
                  (resultUI as PushTowerResult).roundValue.text = gameResult.round.toString();
                  (resultUI as PushTowerResult).replayeButton.addEventListener(MouseEvent.CLICK,this.replayHandler);
                  (resultUI as PushTowerResult).quitButton.addEventListener(MouseEvent.CLICK,this.exitHandler);
                  if(result != 1)
                  {
                     (resultUI as PushTowerResult).resultValue.text = Globalization.getString("battle.18");
                     (resultUI as PushTowerResult).resultValue2.text = Globalization.getString("Globalization.61");
                     (resultUI as PushTowerResult).endTip.text = Globalization.getString("battle.19");
                  }
                  else
                  {
                     (resultUI as PushTowerResult).resultValue.text = Globalization.getString("battle.14");
                     (resultUI as PushTowerResult).resultValue2.text = Globalization.getString("battle.20");
                     (resultUI as PushTowerResult).endTip.text = Globalization.getString("battle.44");
                  }
                  (resultUI as PushTowerResult).level.text = "Lv." + gameResult.data.reward.level;
                  (resultUI as PushTowerResult).expUpinfo.text = "+" + gameResult.data.reward.exp;
                  pushXml1 = XmlManager.tuitu_fightLevel.elements().(@level == int(gameResult.data.reward.level))[0];
                  xmls = XmlManager.tuitu_fightLevel.elements().(@level == int(gameResult.data.reward.level + 1));
                  if(Boolean(xmls) && xmls.length() > 0)
                  {
                     (resultUI as PushTowerResult).proBar.max = Number(xmls[0].@exp) - pushOld;
                     pushOld = int(pushXml1.@exp);
                     ratio = (gameResult.data.reward.allexp - pushOld) / (Number(xmls[0].@exp) - pushOld);
                     ratio = Math.max(ratio,0.001);
                     (resultUI as PushTowerResult).proBar.updateProgress(ratio,true);
                  }
                  else
                  {
                     (resultUI as PushTowerResult).proBar.updateProgress(1,true);
                  }
                  if(result == 0 || result == -1)
                  {
                     (resultUI as PushTowerResult).refreshCountLab.visible = (resultUI as PushTowerResult).refreshCount.visible = (resultUI as PushTowerResult).failCountLab.visible = (resultUI as PushTowerResult).failCount.visible = false;
                     (resultUI as PushTowerResult).height -= 140;
                     (resultUI as PushTowerResult).replayeButton.y -= 120;
                     (resultUI as PushTowerResult).quitButton.y -= 120;
                     (resultUI as PushTowerResult).itemBackSkin.visible = (resultUI as PushTowerResult).gainEquip.visible = (resultUI as PushTowerResult).labelItemSkin.visible = (resultUI as PushTowerResult).labelOfItem.visible = false;
                  }
                  else
                  {
                     (resultUI as PushTowerResult).refreshCount.text = "+" + gameResult.data.reward.refresh;
                     (resultUI as PushTowerResult).failCount.text = "+" + gameResult.data.reward.fail;
                     if(gameResult.data.reward.refresh == 0 && gameResult.data.reward.fail == 0)
                     {
                        (resultUI as PushTowerResult).refreshCountLab.visible = (resultUI as PushTowerResult).refreshCount.visible = (resultUI as PushTowerResult).failCountLab.visible = (resultUI as PushTowerResult).failCount.visible = false;
                     }
                  }
                  if((resultUI as PushTowerResult).gainEquip != null)
                  {
                     if(Boolean(gameResult.equip) && gameResult.equip.length > 0)
                     {
                        num2 = int(gameResult.equip.length);
                        i2 = 0;
                        while(i2 < num2)
                        {
                           (resultUI as PushTowerResult).gainEquip.addItem(gameResult.equip[i2]);
                           i2++;
                        }
                     }
                  }
                  break;
               case GameResultModel.TYPE_COPY:
                  resultUI = new BattleResultPanel();
                  if(BattleConfiger.getInstance().battlePara.isFirstFight)
                  {
                     sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.LEFT,resultUI,Globalization.getString("battle.16"),[380,377]]);
                  }
                  (resultUI as BattleResultPanel).exit.addEventListener(MouseEvent.CLICK,this.exitHandler);
                  (resultUI as BattleResultPanel).replay.addEventListener(MouseEvent.CLICK,this.replayHandler);
                  if(!gameResult.isWin)
                  {
                     (resultUI as BattleResultPanel).helpButton.visible = true;
                     (resultUI as BattleResultPanel).helpButton.addEventListener(MouseEvent.CLICK,this.showHelpMenu);
                  }
                  else
                  {
                     (resultUI as BattleResultPanel).helpButton.visible = false;
                     (resultUI as BattleResultPanel).helpButton.removeEventListener(MouseEvent.CLICK,this.showHelpMenu);
                  }
                  break;
               case GameResultModel.TYPE_GUILD_SINGLE:
                  resultUI = new GongHuiZhan1V1();
                  (resultUI as GongHuiZhan1V1).resultImage.bitmapData = SourceManager.instance.getGameResultBitmap(gameResult.appraisal.toLowerCase());
                  (resultUI as GongHuiZhan1V1).resultImage.y = -(resultUI as GongHuiZhan1V1).resultImage.height / 2 + 5;
                  (resultUI as GongHuiZhan1V1).attackerNameValue.text = gameResult.team1Name;
                  (resultUI as GongHuiZhan1V1).underAttackerNameValue.text = gameResult.team2Name;
                  (resultUI as GongHuiZhan1V1).roundValue.text = gameResult.round.toString();
                  (resultUI as GongHuiZhan1V1).replayeButton.addEventListener(MouseEvent.CLICK,this.replayHandler);
                  (resultUI as GongHuiZhan1V1).quitButton.addEventListener(MouseEvent.CLICK,this.exitHandler);
                  (resultUI as GongHuiZhan1V1).attacktip.text = Globalization.getString("battle.17");
                  if(result == 0)
                  {
                     (resultUI as GongHuiZhan1V1).resultValue.text = Globalization.getString("battle.13");
                  }
                  else if(result == -1)
                  {
                     (resultUI as GongHuiZhan1V1).resultValue.text = Globalization.getString("battle.13");
                  }
                  else
                  {
                     (resultUI as GongHuiZhan1V1).resultValue.text = Globalization.getString("battle.14");
                  }
                  break;
               case GameResultModel.TYPE_GUILD_TOTAL:
                  resultUI = new GongHuiZhan();
                  (resultUI as GongHuiZhan).resultImage.bitmapData = SourceManager.instance.getGameResultBitmap(gameResult.appraisal.toLowerCase());
                  (resultUI as GongHuiZhan).resultImage.y = -(resultUI as GongHuiZhan).resultImage.height / 2 + 5;
                  (resultUI as GongHuiZhan).attackerNameValue.text = gameResult.team1Name;
                  (resultUI as GongHuiZhan).underAttackerNameValue.text = gameResult.team2Name;
                  (resultUI as GongHuiZhan).gainGongXianValue.text = gameResult.gainGongXian.toString();
                  (resultUI as GongHuiZhan).gainWeiWangValue.text = gameResult.teamPrestige.toString();
                  (resultUI as GongHuiZhan).roundValue.text = gameResult.round.toString();
                  (resultUI as GongHuiZhan).replayeButton.addEventListener(MouseEvent.CLICK,this.replayHandler);
                  (resultUI as GongHuiZhan).quitButton.addEventListener(MouseEvent.CLICK,this.exitHandler);
                  (resultUI as GongHuiZhan).attacktip.text = Globalization.getString("battle.17");
                  if(result == 0)
                  {
                     (resultUI as GongHuiZhan).resultValue.text = Globalization.getString("battle.13");
                  }
                  else if(result == -1)
                  {
                     (resultUI as GongHuiZhan).resultValue.text = Globalization.getString("battle.13");
                  }
                  else
                  {
                     (resultUI as GongHuiZhan).resultValue.text = Globalization.getString("battle.14");
                  }
                  break;
               case GameResultModel.TYPE_TUANDUIZHAN:
                  resultUI = new GangKouGongDa();
                  (resultUI as GangKouGongDa).resultImage.bitmapData = SourceManager.instance.getGameResultBitmap(gameResult.appraisal.toLowerCase());
                  (resultUI as GangKouGongDa).resultImage.y = -(resultUI as GangKouGongDa).resultImage.height / 2 + 5;
                  (resultUI as GangKouGongDa).attackerNameValue.text = gameResult.team1Name;
                  (resultUI as GangKouGongDa).underAttackerNameValue.text = gameResult.team2Name;
                  (resultUI as GangKouGongDa).attackerLostValue.text = gameResult.teamAHpCost.toString();
                  (resultUI as GangKouGongDa).defenderLostValue.text = gameResult.teamBHpCost.toString();
                  (resultUI as GangKouGongDa).gainWeiWangValue.visible = false;
                  (resultUI as GangKouGongDa).gainWeiWangLabel.visible = false;
                  (resultUI as GangKouGongDa).gainWeiWangSkin.visible = false;
                  (resultUI as GangKouGongDa).roundValue.text = gameResult.round.toString();
                  (resultUI as GangKouGongDa).replayeButton.addEventListener(MouseEvent.CLICK,this.replayHandler);
                  (resultUI as GangKouGongDa).quitButton.addEventListener(MouseEvent.CLICK,this.exitHandler);
                  (resultUI as GangKouGongDa).attacktip.text = Globalization.getString("battle.17");
                  if(result == 0)
                  {
                     (resultUI as GangKouGongDa).resultValue.text = Globalization.getString("battle.13");
                  }
                  else if(result == -1)
                  {
                     (resultUI as GangKouGongDa).resultValue.text = Globalization.getString("battle.13");
                  }
                  else
                  {
                     (resultUI as GangKouGongDa).resultValue.text = Globalization.getString("battle.14");
                  }
                  break;
               case GameResultModel.TYPE_HARBOR:
                  resultUI = new GangKouGongDa();
                  (resultUI as GangKouGongDa).resultImage.bitmapData = SourceManager.instance.getGameResultBitmap(gameResult.appraisal.toLowerCase());
                  (resultUI as GangKouGongDa).resultImage.y = -(resultUI as GangKouGongDa).resultImage.height / 2 + 5;
                  (resultUI as GangKouGongDa).attackerNameValue.text = gameResult.team1Name;
                  (resultUI as GangKouGongDa).underAttackerNameValue.text = gameResult.team2Name;
                  (resultUI as GangKouGongDa).attackerLostValue.text = gameResult.teamAHpCost.toString();
                  (resultUI as GangKouGongDa).defenderLostValue.text = gameResult.teamBHpCost.toString();
                  (resultUI as GangKouGongDa).gainWeiWangValue.text = gameResult.teamPrestige.toString();
                  (resultUI as GangKouGongDa).roundValue.text = gameResult.round.toString();
                  (resultUI as GangKouGongDa).replayeButton.addEventListener(MouseEvent.CLICK,this.replayHandler);
                  (resultUI as GangKouGongDa).quitButton.addEventListener(MouseEvent.CLICK,this.exitHandler);
                  (resultUI as GangKouGongDa).attacktip.text = Globalization.getString("battle.17");
                  if(result == 0)
                  {
                     (resultUI as GangKouGongDa).resultValue.text = Globalization.getString("battle.13");
                  }
                  else if(result == -1)
                  {
                     (resultUI as GangKouGongDa).resultValue.text = Globalization.getString("battle.13");
                  }
                  else
                  {
                     (resultUI as GangKouGongDa).resultValue.text = Globalization.getString("battle.14");
                  }
                  break;
               case GameResultModel.TYPE_RESOURCE:
                  resultUI = new ZiYuanZhan();
                  (resultUI as ZiYuanZhan).resultImage.bitmapData = SourceManager.instance.getGameResultBitmap(gameResult.appraisal.toLowerCase());
                  (resultUI as ZiYuanZhan).resultImage.y = -(resultUI as ZiYuanZhan).resultImage.height / 2 + 5;
                  (resultUI as ZiYuanZhan).attackerNameValue.text = gameResult.team1Name;
                  (resultUI as ZiYuanZhan).underAttackerNameValue.text = gameResult.team2Name;
                  (resultUI as ZiYuanZhan).attackerLostValue.text = gameResult.teamAHpCost.toString();
                  (resultUI as ZiYuanZhan).defenderLostValue.text = gameResult.teamBHpCost.toString();
                  (resultUI as ZiYuanZhan).underAttackerNameValue2.text = gameResult.team2Name;
                  (resultUI as ZiYuanZhan).roundValue.text = gameResult.round.toString();
                  (resultUI as ZiYuanZhan).replayeButton.addEventListener(MouseEvent.CLICK,this.replayHandler);
                  (resultUI as ZiYuanZhan).quitButton.addEventListener(MouseEvent.CLICK,this.exitHandler);
                  if(result != 1)
                  {
                     (resultUI as ZiYuanZhan).resultValue.text = Globalization.getString("battle.18");
                     (resultUI as ZiYuanZhan).resultValue2.text = Globalization.getString("Globalization.61");
                     (resultUI as ZiYuanZhan).endTip.text = Globalization.getString("battle.19");
                  }
                  else
                  {
                     (resultUI as ZiYuanZhan).resultValue.text = Globalization.getString("battle.14");
                     (resultUI as ZiYuanZhan).resultValue2.text = Globalization.getString("battle.20");
                     (resultUI as ZiYuanZhan).endTip.text = Globalization.getString("battle.44");
                  }
                  if((resultUI as ZiYuanZhan).gainEquip != null)
                  {
                     if(Boolean(gameResult.equip) && gameResult.equip.length > 0)
                     {
                        num3 = int(gameResult.equip.length);
                        i3 = 0;
                        while(i3 < num3)
                        {
                           (resultUI as ZiYuanZhan).gainEquip.addItem(gameResult.equip[i3]);
                           i3++;
                        }
                     }
                  }
                  break;
               case GameResultModel.TYPE_TEAM:
                  resultUI = new DuoRenZuDui();
                  (resultUI as DuoRenZuDui).resultImage.bitmapData = SourceManager.instance.getGameResultBitmap(gameResult.appraisal.toLowerCase());
                  (resultUI as DuoRenZuDui).resultImage.y = -(resultUI as DuoRenZuDui).resultImage.height / 2 + 5;
                  (resultUI as DuoRenZuDui).attackerNameValue.text = gameResult.team1Name;
                  (resultUI as DuoRenZuDui).underAttackerNameValue.text = gameResult.team2Name;
                  (resultUI as DuoRenZuDui).attackerLostValue.text = gameResult.teamAHpCost.toString();
                  (resultUI as DuoRenZuDui).gainExperienceValue.text = gameResult.teamPrestige.toString();
                  (resultUI as DuoRenZuDui).roundValue.text = gameResult.round.toString();
                  (resultUI as DuoRenZuDui).replayeButton.addEventListener(MouseEvent.CLICK,this.replayHandler);
                  (resultUI as DuoRenZuDui).quitButton.addEventListener(MouseEvent.CLICK,this.exitHandler);
                  (resultUI as DuoRenZuDui).attacktip.text = Globalization.getString("battle.17");
                  if(result == 0)
                  {
                     (resultUI as DuoRenZuDui).resultValue.text = Globalization.getString("battle.13");
                  }
                  else if(result == -1)
                  {
                     (resultUI as DuoRenZuDui).resultValue.text = Globalization.getString("battle.13");
                  }
                  else
                  {
                     (resultUI as DuoRenZuDui).resultValue.text = Globalization.getString("battle.14");
                  }
                  item2 = gameResult.equip;
                  if(Boolean(item2) && item2.length > 0)
                  {
                     if(item2[0])
                     {
                        slotItem2 = new SlotItem();
                        slotItem2.item = item2[0];
                        (resultUI as DuoRenZuDui).item1.setItem(slotItem2,false,false,false);
                     }
                     if(item2[1])
                     {
                        slotItem2 = new SlotItem();
                        slotItem2.item = item2[1];
                        (resultUI as DuoRenZuDui).item2.setItem(slotItem2,false,false,false);
                     }
                     if(item2[2])
                     {
                        slotItem2 = new SlotItem();
                        slotItem2.item = item2[2];
                        (resultUI as DuoRenZuDui).item3.setItem(slotItem2,false,false,false);
                     }
                  }
                  break;
               case GameResultModel.TYPE_TREASURE:
                  resultUI = new XunBaoDaJie();
                  (resultUI as XunBaoDaJie).resultImage.bitmapData = SourceManager.instance.getGameResultBitmap(gameResult.appraisal.toLowerCase());
                  (resultUI as XunBaoDaJie).resultImage.y = -(resultUI as XunBaoDaJie).resultImage.height / 2 + 5;
                  (resultUI as XunBaoDaJie).attackerNameValue.text = gameResult.team1Name;
                  (resultUI as XunBaoDaJie).underAttackerNameValue.text = gameResult.team2Name;
                  (resultUI as XunBaoDaJie).gainMoneyValue.text = gameResult.money.toString();
                  (resultUI as XunBaoDaJie).gainWeiWangValue.text = gameResult.teamPrestige.toString();
                  (resultUI as XunBaoDaJie).roundValue.text = gameResult.round.toString();
                  (resultUI as XunBaoDaJie).attacktip.text = Globalization.getString("battle.21");
                  (resultUI as XunBaoDaJie).replayeButton.addEventListener(MouseEvent.CLICK,this.replayHandler);
                  (resultUI as XunBaoDaJie).quitButton.addEventListener(MouseEvent.CLICK,this.exitHandler);
                  if(result == 0)
                  {
                     (resultUI as XunBaoDaJie).resultValue.text = Globalization.getString("battle.13");
                  }
                  else if(result == -1)
                  {
                     (resultUI as XunBaoDaJie).resultValue.text = Globalization.getString("battle.13");
                  }
                  else
                  {
                     (resultUI as XunBaoDaJie).resultValue.text = Globalization.getString("battle.15");
                  }
                  (resultUI as XunBaoDaJie).initEquip(gameResult.equip);
                  break;
               case GameResultModel.TYPE_VASSAL:
                  resultUI = new ZhengFuXiaShu();
                  (resultUI as ZhengFuXiaShu).resultImage.bitmapData = SourceManager.instance.getGameResultBitmap(gameResult.appraisal.toLowerCase());
                  (resultUI as ZhengFuXiaShu).resultImage.y = -(resultUI as ZhengFuXiaShu).resultImage.height / 2 + 5;
                  (resultUI as ZhengFuXiaShu).attackerNameValue.text = gameResult.team1Name;
                  (resultUI as ZhengFuXiaShu).underAttackerNameValue.text = gameResult.team2Name;
                  (resultUI as ZhengFuXiaShu).attackerNameValue2.text = gameResult.team1Name;
                  (resultUI as ZhengFuXiaShu).underAttackerNameValue2.text = gameResult.team2Name;
                  (resultUI as ZhengFuXiaShu).roundValue.text = gameResult.round.toString();
                  (resultUI as ZhengFuXiaShu).replayeButton.addEventListener(MouseEvent.CLICK,this.replayHandler);
                  (resultUI as ZhengFuXiaShu).quitButton.addEventListener(MouseEvent.CLICK,this.exitHandler);
                  (resultUI as ZhengFuXiaShu).attackLabel.text = Globalization.getString("battle.22");
                  if(result != 1)
                  {
                     (resultUI as ZhengFuXiaShu).resultValue.text = Globalization.getString("battle.13");
                     (resultUI as ZhengFuXiaShu).tip1.visible = false;
                     (resultUI as ZhengFuXiaShu).endLabel.visible = false;
                     (resultUI as ZhengFuXiaShu).attackerNameValue2.visible = false;
                     (resultUI as ZhengFuXiaShu).underAttackerNameValue2.visible = false;
                     (resultUI as ZhengFuXiaShu).resultRemarkValue.text = Globalization.getString("battle.72");
                  }
                  else
                  {
                     (resultUI as ZhengFuXiaShu).resultValue.text = Globalization.getString("battle.15");
                     (resultUI as ZhengFuXiaShu).tip1.visible = true;
                     (resultUI as ZhengFuXiaShu).tip1.text = Globalization.getString("battle.23");
                     (resultUI as ZhengFuXiaShu).endLabel.visible = true;
                     (resultUI as ZhengFuXiaShu).endLabel.text = Globalization.getString("battle.24");
                     (resultUI as ZhengFuXiaShu).resultRemarkValue.text = Globalization.getString("battle.73");
                  }
                  (resultUI as ZhengFuXiaShu).attackLabel.text = Globalization.getString("battle.17");
                  (resultUI as ZhengFuXiaShu).resultRemarkValue.visible = true;
                  (resultUI as ZhengFuXiaShu).attackerNameValue2.visible = false;
                  (resultUI as ZhengFuXiaShu).underAttackerNameValue2.visible = false;
                  (resultUI as ZhengFuXiaShu).tip1.visible = false;
                  (resultUI as ZhengFuXiaShu).endLabel.visible = false;
                  break;
               case GameResultModel.TYPE_FANKANG:
                  resultUI = new FanKang();
                  (resultUI as FanKang).resultImage.bitmapData = SourceManager.instance.getGameResultBitmap(gameResult.appraisal.toLowerCase());
                  (resultUI as FanKang).resultImage.y = -(resultUI as FanKang).resultImage.height / 2 + 5;
                  (resultUI as FanKang).attackerNameValue.text = gameResult.team1Name;
                  (resultUI as FanKang).underAttackerNameValue.text = gameResult.team2Name;
                  (resultUI as FanKang).roundValue.text = gameResult.round.toString();
                  (resultUI as FanKang).replayeButton.addEventListener(MouseEvent.CLICK,this.replayHandler);
                  (resultUI as FanKang).quitButton.addEventListener(MouseEvent.CLICK,this.exitHandler);
                  (resultUI as FanKang).attacktip.text = Globalization.getString("battle.25");
                  if(result != 1)
                  {
                     (resultUI as FanKang).resultValue.text = Globalization.getString("battle.13");
                  }
                  else
                  {
                     (resultUI as FanKang).resultValue.text = Globalization.getString("battle.15");
                  }
                  break;
               case GameResultModel.TEAM_CONQUEST:
                  resultUI = new TeamConquestResult();
                  (resultUI as LeiTaiSai).resultImage.bitmapData = SourceManager.instance.getGameResultBitmap(gameResult.appraisal.toLowerCase());
                  (resultUI as LeiTaiSai).resultImage.y = -(resultUI as LeiTaiSai).resultImage.height / 2 + 5;
                  (resultUI as LeiTaiSai).attackerNameValue.text = gameResult.team1Name;
                  (resultUI as LeiTaiSai).underAttackerNameValue.text = gameResult.team2Name;
                  if(gameResult.data.reward)
                  {
                     (resultUI as TeamConquestResult).rewardsLabel.text = StringUtil.substitute(Globalization.getString("battle.83"),gameResult.data.reward.belly,gameResult.data.reward.prestige);
                  }
                  (resultUI as LeiTaiSai).roundValue.text = gameResult.round.toString();
                  (resultUI as LeiTaiSai).replayeButton.addEventListener(MouseEvent.CLICK,this.replayHandler);
                  (resultUI as LeiTaiSai).quitButton.addEventListener(MouseEvent.CLICK,this.exitHandler);
                  if(result != 1)
                  {
                     (resultUI as LeiTaiSai).resultValue.text = Globalization.getString("battle.13");
                  }
                  else
                  {
                     (resultUI as LeiTaiSai).resultValue.text = Globalization.getString("battle.15");
                  }
                  break;
               case GameResultModel.TYPE_LEITAISAI:
                  resultUI = new LeiTaiSai();
                  (resultUI as LeiTaiSai).resultImage.bitmapData = SourceManager.instance.getGameResultBitmap(gameResult.appraisal.toLowerCase());
                  (resultUI as LeiTaiSai).resultImage.y = -(resultUI as LeiTaiSai).resultImage.height / 2 + 5;
                  (resultUI as LeiTaiSai).attackerNameValue.text = gameResult.team1Name;
                  (resultUI as LeiTaiSai).underAttackerNameValue.text = gameResult.team2Name;
                  (resultUI as LeiTaiSai).roundValue.text = gameResult.round.toString();
                  (resultUI as LeiTaiSai).replayeButton.addEventListener(MouseEvent.CLICK,this.replayHandler);
                  (resultUI as LeiTaiSai).quitButton.addEventListener(MouseEvent.CLICK,this.exitHandler);
                  if(result != 1)
                  {
                     (resultUI as LeiTaiSai).resultValue.text = Globalization.getString("battle.13");
                  }
                  else
                  {
                     (resultUI as LeiTaiSai).resultValue.text = Globalization.getString("battle.15");
                  }
                  break;
               case GameResultModel.TYPE_LUEDUO:
                  resultUI = new LueDuoWindow();
                  (resultUI as LueDuoWindow).resultImage.bitmapData = SourceManager.instance.getGameResultBitmap(gameResult.appraisal.toLowerCase());
                  (resultUI as LueDuoWindow).resultImage.y = -(resultUI as LueDuoWindow).resultImage.height / 2 + 5;
                  (resultUI as LueDuoWindow).attackerNameValue.text = gameResult.team1Name;
                  (resultUI as LueDuoWindow).underAttackerNameValue.text = gameResult.team2Name;
                  (resultUI as LueDuoWindow).roundValue.text = gameResult.round.toString();
                  (resultUI as LueDuoWindow).replayeButton.addEventListener(MouseEvent.CLICK,this.replayHandler);
                  (resultUI as LueDuoWindow).quitButton.addEventListener(MouseEvent.CLICK,this.exitHandler);
                  (resultUI as LueDuoWindow).attacktip.text = Globalization.getString("battle.65");
                  if(result == 0)
                  {
                     (resultUI as LueDuoWindow).resultValue.text = Globalization.getString("battle.13");
                  }
                  else if(result == -1)
                  {
                     (resultUI as LueDuoWindow).resultValue.text = Globalization.getString("battle.13");
                  }
                  else
                  {
                     (resultUI as LueDuoWindow).resultValue.text = Globalization.getString("battle.14");
                  }
                  break;
               case GameResultModel.PIRATE_ARENA:
                  resultUI = new PirateArenaResult();
                  (resultUI as PirateArenaResult).setResultData(gameResult,result);
                  (resultUI as PirateArenaResult).replayeButton.addEventListener(MouseEvent.CLICK,this.replayHandler);
                  (resultUI as PirateArenaResult).quitButton.addEventListener(MouseEvent.CLICK,this.exitHandler);
                  break;
               case GameResultModel.STRONG_WORLD_FIGHT:
                  Core.stg.removeEventListener(KeyboardEvent.KEY_DOWN,this.onStgKeyDownHander);
                  resultUI = new StrongWorldResultPanel();
                  (resultUI as StrongWorldResultPanel).exit.addEventListener(MouseEvent.CLICK,this.exitHandler);
                  (resultUI as StrongWorldResultPanel).replay.addEventListener(MouseEvent.CLICK,this.replayHandler);
                  if(!gameResult.isWin)
                  {
                     (resultUI as StrongWorldResultPanel).helpButton.visible = false;
                  }
                  else
                  {
                     (resultUI as StrongWorldResultPanel).helpButton.visible = false;
                  }
                  (resultUI as StrongWorldResultPanel).leftFightNumLb.htmlText = StringUtil.substitute(Globalization.getString("StrongWorldFight.10"),int(gameResult.data.reward.retry));
                  if(gameResult.data.reward.retry >= 1)
                  {
                     (resultUI as StrongWorldResultPanel).againFightBtn.x = 260;
                     (resultUI as StrongWorldResultPanel).exit.x = 170;
                     (resultUI as StrongWorldResultPanel).replay.x = 80;
                     (resultUI as StrongWorldResultPanel).againFightBtn.visible = true;
                     (resultUI as StrongWorldResultPanel).againFightBtn.addEventListener(MouseEvent.CLICK,this.againFightHandler);
                  }
                  else
                  {
                     (resultUI as StrongWorldResultPanel).againFightBtn.visible = false;
                     (resultUI as StrongWorldResultPanel).againFightBtn.removeEventListener(MouseEvent.CLICK,this.againFightHandler);
                  }
                  if(gameResult.data.reward.prize == 1)
                  {
                     (resultUI as StrongWorldResultPanel).replay.x = 80;
                     (resultUI as StrongWorldResultPanel).exit.x = 170;
                     if(gameResult.data.reward.retry >= 1)
                     {
                        (resultUI as StrongWorldResultPanel).getRewardBtn.x = 350;
                     }
                     else
                     {
                        (resultUI as StrongWorldResultPanel).getRewardBtn.x = 260;
                     }
                     (resultUI as StrongWorldResultPanel).getRewardBtn.visible = true;
                     (resultUI as StrongWorldResultPanel).getRewardBtn.addEventListener(MouseEvent.CLICK,this.getRewardHandler);
                  }
                  else
                  {
                     (resultUI as StrongWorldResultPanel).getRewardBtn.visible = false;
                     (resultUI as StrongWorldResultPanel).getRewardBtn.removeEventListener(MouseEvent.CLICK,this.getRewardHandler);
                  }
                  if(gameResult.data.reward.uid != MainData.getInstance().userData.uid)
                  {
                     (resultUI as StrongWorldResultPanel).againFightBtn.visible = false;
                     (resultUI as StrongWorldResultPanel).getRewardBtn.visible = false;
                  }
                  (resultUI as StrongWorldResultPanel).helpButton.visible = false;
                  break;
               case GameResultModel.TWELVE_MODULE_FIGHT:
                  Core.stg.removeEventListener(KeyboardEvent.KEY_DOWN,this.onStgKeyDownHander);
                  resultUI = new TwelveMountainResultPanel();
                  (resultUI as TwelveMountainResultPanel).exit.addEventListener(MouseEvent.CLICK,this.exitHandler);
                  (resultUI as TwelveMountainResultPanel).replay.addEventListener(MouseEvent.CLICK,this.replayHandler);
                  (resultUI as TwelveMountainResultPanel).helpButton.visible = false;
                  if(gameResult.isWin)
                  {
                     (resultUI as TwelveMountainResultPanel).replay.x = 80;
                     (resultUI as TwelveMountainResultPanel).exit.x = 170;
                     (resultUI as TwelveMountainResultPanel).getRewardBtn.x = 260;
                     (resultUI as TwelveMountainResultPanel).getDoubleRewardBtn.x = 350;
                     (resultUI as TwelveMountainResultPanel).getRewardBtn.visible = true;
                     (resultUI as TwelveMountainResultPanel).getDoubleRewardBtn.visible = true;
                     this.chooseHard = gameResult.data.reward.checkpoint_id;
                     this.diffcult = gameResult.data.reward.difficult;
                     (resultUI as TwelveMountainResultPanel).getRewardBtn.addEventListener(MouseEvent.CLICK,this.getTwelveRewardHandler);
                     (resultUI as TwelveMountainResultPanel).getDoubleRewardBtn.addEventListener(MouseEvent.CLICK,this.getTwelveDoubleRewardHandler);
                  }
                  else
                  {
                     (resultUI as TwelveMountainResultPanel).getRewardBtn.visible = false;
                     (resultUI as TwelveMountainResultPanel).getDoubleRewardBtn.visible = false;
                     (resultUI as TwelveMountainResultPanel).getRewardBtn.removeEventListener(MouseEvent.CLICK,this.getTwelveRewardHandler);
                     (resultUI as TwelveMountainResultPanel).getDoubleRewardBtn.removeEventListener(MouseEvent.CLICK,this.getTwelveDoubleRewardHandler);
                  }
                  if(gameResult.data.reward.uid != MainData.getInstance().userData.uid)
                  {
                     (resultUI as TwelveMountainResultPanel).getDoubleRewardBtn.visible = false;
                     (resultUI as TwelveMountainResultPanel).getRewardBtn.visible = false;
                  }
                  (resultUI as TwelveMountainResultPanel).helpButton.visible = false;
                  break;
               case GameResultModel.PARTNERTRIAL_FIGHT:
                  resultUI = new PartnertrialResultPanel();
                  (resultUI as PartnertrialResultPanel).exit.addEventListener(MouseEvent.CLICK,this.exitHandler);
                  (resultUI as PartnertrialResultPanel).replay.addEventListener(MouseEvent.CLICK,this.replayHandler);
                  (resultUI as PartnertrialResultPanel).helpButton.visible = false;
                  (resultUI as PartnertrialResultPanel).helpButton.visible = false;
                  break;
               case GameResultModel.GHOST_SHIP_FIGHT:
                  resultUI = new ZiYuanZhan();
                  (resultUI as ZiYuanZhan).resultImage.bitmapData = SourceManager.instance.getGameResultBitmap(gameResult.appraisal.toLowerCase());
                  (resultUI as ZiYuanZhan).resultImage.y = -(resultUI as ZiYuanZhan).resultImage.height / 2 + 5;
                  (resultUI as ZiYuanZhan).attackerNameValue.text = gameResult.team1Name;
                  (resultUI as ZiYuanZhan).underAttackerNameValue.text = gameResult.team2Name;
                  (resultUI as ZiYuanZhan).attackerLostValue.text = gameResult.teamAHpCost.toString();
                  (resultUI as ZiYuanZhan).defenderLostValue.text = gameResult.teamBHpCost.toString();
                  (resultUI as ZiYuanZhan).underAttackerNameValue2.text = gameResult.team2Name;
                  (resultUI as ZiYuanZhan).roundValue.text = gameResult.round.toString();
                  (resultUI as ZiYuanZhan).replayeButton.addEventListener(MouseEvent.CLICK,this.replayHandler);
                  (resultUI as ZiYuanZhan).quitButton.addEventListener(MouseEvent.CLICK,this.exitHandler);
                  if(result != 1)
                  {
                     (resultUI as ZiYuanZhan).resultValue.text = Globalization.getString("battle.18");
                     (resultUI as ZiYuanZhan).resultValue2.text = Globalization.getString("Globalization.61");
                     (resultUI as ZiYuanZhan).endTip.text = Globalization.getString("battleGhostShip.2");
                  }
                  else
                  {
                     (resultUI as ZiYuanZhan).resultValue.text = Globalization.getString("battle.14");
                     (resultUI as ZiYuanZhan).resultValue2.text = Globalization.getString("battle.20");
                     (resultUI as ZiYuanZhan).endTip.text = Globalization.getString("battleGhostShip.1");
                  }
                  if((resultUI as ZiYuanZhan).gainEquip != null)
                  {
                     if(Boolean(gameResult.equip) && gameResult.equip.length > 0)
                     {
                        numn3 = int(gameResult.equip.length);
                        ii3 = 0;
                        while(ii3 < numn3)
                        {
                           (resultUI as ZiYuanZhan).gainEquip.addItem(gameResult.equip[ii3]);
                           ii3++;
                        }
                     }
                  }
                  break;
               default:
                  resultUI = new BattleResultPanel();
            }
         }
         if(resultUI)
         {
            resultUI.closeHander = this.closeHandler;
         }
         return resultUI;
      }
      
      private function onStgKeyDownHander(param1:KeyboardEvent) : void
      {
         Core.stg.removeEventListener(KeyboardEvent.KEY_DOWN,this.onStgKeyDownHander);
      }
      
      private function closeHandler() : void
      {
         if(!this._clickReplay)
         {
            this.sendQuit();
         }
         else
         {
            this.sendReplay();
         }
      }
      
      private function againFightHandler(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.STRONG_WORLD_BATTLE_FIGHTAGAIN);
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
      
      private function getRewardHandler(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.STRONG_WORLD_BATTLE_GETREWARD);
         this.exitHandler(null);
      }
      
      protected function showHelpMenu(param1:MouseEvent) : void
      {
         PopUpCenter.addPopUp(BattleHelpWindow.NAME,new BattleHelpWindow(),true,true);
      }
      
      protected function exitHandler(param1:MouseEvent) : void
      {
         Core.stg.addEventListener(KeyboardEvent.KEY_DOWN,this.onStgKeyDownHander);
         this._clickReplay = false;
         if(BattleConfiger.getInstance().battlePara.isFirstFight)
         {
            sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this.viewComponent);
         }
         this._clickedExitButton = true;
         (this.getViewComponent() as WindowModel).close();
      }
      
      protected function replayHandler(param1:MouseEvent) : void
      {
         this._clickReplay = true;
         if(BattleConfiger.getInstance().battlePara.isFirstFight)
         {
            AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this.viewComponent);
         }
         this._clickedExitButton = false;
         (this.getViewComponent() as WindowModel).close();
      }
      
      private function sendQuit() : void
      {
         this._clickedExitButton = false;
         this._clickReplay = false;
         if(SourceManager.mode == SourceManager.MODE_ONLINE)
         {
            sendNotification(BattleNotificationsNames.BATTLE_REQUEST_QUIT);
            sendNotification(NoticeConst.BATTLE_PLAY_END_INFO,BattleConfiger.getInstance().battlePara);
         }
         else
         {
            AppFacade.instance.sendNotification(BattleNotificationsNames.BATTLE_JUMP_TO_CONFIG_BATTTEL);
         }
      }
      
      private function sendReplay() : void
      {
         this._clickedExitButton = false;
         this._clickReplay = false;
         AppFacade.instance.sendNotification(BattleNotificationsNames.BATTLE_REQUEST_REPLAY);
      }
   }
}

