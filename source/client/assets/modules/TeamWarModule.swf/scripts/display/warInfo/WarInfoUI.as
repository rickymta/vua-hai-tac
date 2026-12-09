package display.warInfo
{
   import com.greensock.TweenMax;
   import display.TeamBattleHistoryInfoUI;
   import display.TeamNumInfo;
   import flash.events.MouseEvent;
   import flash.system.System;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import manager.SourceManagerOfTW;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import modelOfTW.OneBattleHistoryOfTW;
   import util.DisplayHelper;
   import util.Globalization;
   
   public class WarInfoUI extends UISprite
   {
      
      public var teamAName:Label;
      
      public var teamBName:Label;
      
      public var teamANumberInfo:Label;
      
      public var teamBNumberInfo:Label;
      
      public var endWar:Button;
      
      public var replay:Button;
      
      public var quit:Button;
      
      public var debugButton:Button;
      
      public var hideListButton:Button;
      
      public var tapPan:TeamBattleHistoryInfoUI;
      
      private var showMyInfo:Boolean;
      
      private var vsSkin:UISkin;
      
      public var skin:UISkin;
      
      public var teamInfoSkin:UISkin;
      
      private var teamInfoTxtSkin:UISkin;
      
      public var slashSKin:UISkin;
      
      public var teamNum:TeamNumInfo;
      
      private var xFix:int;
      
      private var isHide:Boolean;
      
      public function WarInfoUI()
      {
         super();
         this.skin = UIManager.getUISkin("black_bg");
         this.vsSkin = UIManager.getUISkin("VSImage");
         this.teamInfoSkin = UIManager.getUISkin("bg_v1");
         this.addChild(this.teamInfoSkin);
         this.teamInfoSkin.width = 170;
         this.teamInfoSkin.height = 80;
         this.teamInfoTxtSkin = UIManager.getUISkin("teamWarTxt");
         this.teamInfoTxtSkin.x = 35;
         this.teamInfoTxtSkin.y = 4;
         this.addChild(this.teamInfoTxtSkin);
         this.teamNum = new TeamNumInfo();
         this.addChild(this.teamNum);
         this.teamNum.x = 30;
         this.teamNum.y = 48;
         this.teamNum.refreshNum(99,99);
         this.vsSkin.x = 346;
         this.vsSkin.y = 7;
         this.addChild(this.vsSkin);
         this.skin.x = 929;
         this.skin.y = 37;
         this.skin.width = 330;
         this.skin.height = 160;
         this.addChild(this.skin);
         if(SourceManagerOfTW.instance.battledata.hid > 0)
         {
            this.showMyInfo = true;
         }
      }
      
      public function start() : void
      {
         this.addUI();
         this.refreshPostion();
      }
      
      public function reset() : void
      {
         this.tapPan.reset();
      }
      
      public function addItemToBattleInfo(param1:OneBattleHistoryOfTW) : void
      {
         this.tapPan && this.tapPan.list.addItem({"msg":param1});
         this.showMyInfo && this.tapPan && this.tapPan.myBattleHistory.addItem(param1);
      }
      
      public function refreshPostion() : void
      {
         if(this.vsSkin)
         {
            this.vsSkin.x = 0.2746 * Core.stgW;
            this.vsSkin.y = 0.0106 * Core.stgH;
         }
         if(this.teamAName)
         {
            this.teamAName.x = this.vsSkin.x + 24;
            this.teamAName.y = this.vsSkin.y + 7;
         }
         if(this.teamBName)
         {
            this.teamBName.x = this.vsSkin.x + 325;
            this.teamBName.y = this.vsSkin.y + 7;
         }
         if(this.teamANumberInfo)
         {
            this.teamANumberInfo.x = this.teamAName.x + this.teamAName.width;
            this.teamANumberInfo.y = this.teamAName.y;
         }
         if(this.teamBNumberInfo)
         {
            this.teamBNumberInfo.x = this.teamBName.x + this.teamBName.width;
            this.teamBNumberInfo.y = this.teamBName.y;
         }
         if(this.endWar)
         {
            this.endWar.x = 0.5952 * Core.stgW;
            this.endWar.y = 0.909 * Core.stgH;
         }
         if(this.replay)
         {
            this.replay.x = 0.6746 * Core.stgW;
            this.replay.y = 0.909 * Core.stgH;
         }
         if(this.quit)
         {
            this.quit.x = 0.753968 * Core.stgW;
            this.quit.y = 0.909 * Core.stgH;
         }
         if(this.debugButton)
         {
            this.debugButton.x = 0.7539 * Core.stgW;
            this.debugButton.y = 0.8333 * Core.stgH;
         }
         if(this.isHide)
         {
            this.hideListButton.textLabel.x = this.xFix;
            this.hideListButton.x = 0.9841 * Core.stgW;
            this.hideListButton.y = 0.02575 * Core.stgH;
         }
         else
         {
            if(this.skin)
            {
               this.skin.x = 0.7373 * Core.stgW;
               this.skin.y = 0.05606 * Core.stgH;
            }
            if(this.tapPan)
            {
               this.tapPan.x = this.skin.x + 5;
               this.tapPan.y = this.skin.y + 30;
            }
            this.hideListButton.x = 0.946 * Core.stgW;
            this.hideListButton.y = 0.02575 * Core.stgH;
         }
      }
      
      override public function dispose() : void
      {
         this.removeUI();
         super.dispose();
      }
      
      private function addUI() : void
      {
         this.tapPan = new TeamBattleHistoryInfoUI();
         this.tapPan.x = 930;
         this.tapPan.y = 65;
         this.addChild(this.tapPan);
         if(!this.teamAName)
         {
            this.teamAName = new Label("Lv80 巴别时代",TextFormatLib.format_verdana_0xffed89_12px,[FilterLib.glow_0x272727]);
            this.teamAName.x = 365;
            this.teamAName.y = 14;
         }
         if(!this.teamAName.parent)
         {
            this.addChild(this.teamAName);
         }
         if(!this.teamBName)
         {
            this.teamBName = new Label("Lv130 我不是晓明的小队",TextFormatLib.format_verdana_0xffed89_12px,[FilterLib.glow_0x272727]);
            this.teamBName.x = 667;
            this.teamBName.y = 14;
         }
         if(!this.teamBName.parent)
         {
            this.addChild(this.teamBName);
         }
         if(!this.teamANumberInfo)
         {
            this.teamANumberInfo = new Label("",TextFormatLib.format_verdana_0xffed89_12px,[FilterLib.glow_0x272727]);
            this.teamAName.width;
            this.teamANumberInfo.x = this.teamAName.x + this.teamAName.width;
            this.teamANumberInfo.y = this.teamAName.y;
         }
         if(!this.teamANumberInfo.parent)
         {
            this.addChild(this.teamANumberInfo);
         }
         if(!this.teamBNumberInfo)
         {
            this.teamBNumberInfo = new Label("",TextFormatLib.format_verdana_0xffed89_12px,[FilterLib.glow_0x272727]);
            this.teamBName.width;
            this.teamBNumberInfo.x = this.teamBName.x + this.teamBName.width;
            this.teamBNumberInfo.y = this.teamBName.y;
         }
         if(!this.teamBNumberInfo.parent)
         {
            this.addChild(this.teamBNumberInfo);
         }
         if(!this.endWar)
         {
            this.endWar = new Button(Globalization.getString("battle.28"),null,80);
            this.endWar.x = 750;
            this.endWar.y = 600;
         }
         if(!this.endWar.parent)
         {
            this.addChild(this.endWar);
         }
         if(!this.replay)
         {
            this.replay = new Button(Globalization.getString("battle.39"),null,80);
            this.replay.x = 850;
            this.replay.y = 600;
         }
         if(!this.replay.parent)
         {
            this.addChild(this.replay);
         }
         this.replay.addEventListener(MouseEvent.CLICK,this.onReplayClick);
         if(!this.quit)
         {
            this.quit = new Button(Globalization.getString("Globalization.300"),null,80);
            this.quit.x = 950;
            this.quit.y = 600;
         }
         if(!this.quit.parent)
         {
            this.addChild(this.quit);
         }
         if(this.debugButton == null)
         {
            this.debugButton = new Button(Globalization.getString("teamwar.6"));
            this.debugButton.x = 950;
            this.debugButton.y = 550;
            this.addChild(this.debugButton);
         }
         this.debugButton.addEventListener(MouseEvent.CLICK,this.onDebugClick);
         if(!this.hideListButton)
         {
            this.hideListButton = new Button(Globalization.getString("teamwar.7"),null,100,UIManager.getMultiUISkin("btn_openUp_long"));
            this.hideListButton.textLabel.x += 5;
            this.xFix = this.hideListButton.textLabel.x + 5;
            this.hideListButton.x = 1189;
            this.hideListButton.y = 17;
            this.hideListButton.addEventListener(MouseEvent.CLICK,this.onHide);
            this.addChild(this.hideListButton);
         }
      }
      
      protected function onReplayClick(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NOTIFACATION_NAMES.REPLAY_TEAM_WAR_ANIMATION);
      }
      
      protected function onDebugClick(param1:MouseEvent) : void
      {
         System.setClipboard(SourceManagerOfTW.instance.battledata.des());
      }
      
      protected function onHide(param1:MouseEvent) : void
      {
         TweenMax.killTweensOf(this.skin);
         TweenMax.killTweensOf(this.tapPan);
         this.isHide = !this.isHide;
         if(this.isHide)
         {
            this.hideListButton.setSkins(UIManager.getMultiUISkin("btn_packUp_long"));
            this.hideListButton.text = "";
            this.hideListButton.textLabel.x = this.xFix;
            this.hideListButton.x = 0.9841 * Core.stgW;
            this.hideListButton.y = 0.02575 * Core.stgH;
            TweenMax.to(this.skin,0.1,{"x":Core.stgW});
            TweenMax.to(this.tapPan,0.1,{"x":Core.stgW});
         }
         else
         {
            this.hideListButton.setSkins(UIManager.getMultiUISkin("btn_openUp_long"));
            this.hideListButton.text = Globalization.getString("teamwar.7");
            this.hideListButton.textLabel.x += 5;
            this.hideListButton.x = 0.946 * Core.stgW;
            this.hideListButton.y = 0.02575 * Core.stgH;
            TweenMax.to(this.skin,0.1,{"x":0.7373 * Core.stgW});
            TweenMax.to(this.tapPan,0.1,{"x":0.738095 * Core.stgW});
         }
      }
      
      private function removeUI() : void
      {
         if(this.tapPan)
         {
            DisplayHelper.removeFromStage(this.tapPan);
            this.tapPan.dispose();
            this.tapPan = null;
         }
      }
   }
}

