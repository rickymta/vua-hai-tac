package application.view.battleResult.window
{
   import application.view.battleResult.BattleResultScoreAnimation;
   import flash.display.Bitmap;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.ScaleWindow;
   import model.GameResultModel;
   import mx.utils.StringUtil;
   import sourceManager.SourceManager;
   import util.Globalization;
   
   public class ShenYuanFuBen extends ScaleWindow
   {
      
      public var labelSkin:UISkin;
      
      public var replayeButton:Button;
      
      public var quitButton:Button;
      
      public var roundLabel:Label;
      
      public var roundValue:Label;
      
      public var info:Label;
      
      public var attackLostLabel:Label;
      
      public var attackLostValue:Label;
      
      public var attackLostSkin:UISkin;
      
      public var defenseLostLabel:Label;
      
      public var defenseLostValue:Label;
      
      public var defenseLostSkin:UISkin;
      
      public var getInfoLabel:Label;
      
      public var getInfoValue:Label;
      
      public var getInfoSkin:UISkin;
      
      public var resultImage:Bitmap;
      
      public var scoreLevel:BattleResultScoreAnimation;
      
      public function ShenYuanFuBen()
      {
         var _loc1_:UISkin = UIManager.getUISkin("win_blank");
         super(_loc1_);
         this.setSize(365 + 60,267);
         this.isLive = false;
         this.addUI();
      }
      
      public function stateToTwoLine() : void
      {
         this.getInfoValue.visible = false;
         this.getInfoLabel.visible = false;
         this.getInfoSkin.visible = false;
         this.attackLostLabel.y = 145;
         this.attackLostValue.y = 145;
         this.attackLostSkin.y = 145;
         this.defenseLostLabel.y = 170;
         this.defenseLostValue.y = 170;
         this.defenseLostSkin.y = 170;
      }
      
      private function addUI() : void
      {
         if(!this.scoreLevel)
         {
            this.scoreLevel = new BattleResultScoreAnimation();
            this.scoreLevel.x = 220 + 60 + 13;
            this.scoreLevel.y = 109 + 15;
            this.addChild(this.scoreLevel);
         }
         this.labelSkin = UIManager.getUISkin("areaBack");
         this.labelSkin.x = 8;
         this.labelSkin.y = 55;
         this.labelSkin.width = 344 + 60;
         this.labelSkin.height = 47;
         this.addChild(this.labelSkin);
         this.attackLostSkin = UIManager.getUISkin("areaBack");
         this.attackLostSkin.x = 8;
         this.attackLostSkin.y = 145 - 10;
         this.attackLostSkin.width = 182 + 80;
         this.attackLostSkin.height = 21;
         this.addChild(this.attackLostSkin);
         this.defenseLostSkin = UIManager.getUISkin("areaBack");
         this.defenseLostSkin.x = 8;
         this.defenseLostSkin.y = 170 - 10;
         this.defenseLostSkin.width = 182 + 80;
         this.defenseLostSkin.height = 21;
         this.addChild(this.defenseLostSkin);
         this.getInfoSkin = UIManager.getUISkin("areaBack");
         this.getInfoSkin.x = 8;
         this.getInfoSkin.y = 195 - 10;
         this.getInfoSkin.width = 182 + 80;
         this.getInfoSkin.height = 21;
         this.addChild(this.getInfoSkin);
         this.replayeButton = new Button(Globalization.getString("battle.39"));
         this.replayeButton.x = 89 + 30;
         this.replayeButton.y = 227;
         this.replayeButton.width = 69;
         this.replayeButton.height = 28;
         this.addChild(this.replayeButton);
         this.quitButton = new Button(Globalization.getString("Globalization.37"));
         this.quitButton.x = 189 + 30;
         this.quitButton.y = 227;
         this.quitButton.width = 69;
         this.quitButton.height = 28;
         this.addChild(this.quitButton);
         if(SourceManager.record)
         {
            this.quitButton.enabled = false;
         }
         this.roundLabel = new Label(Globalization.getString("battle.46") + ":",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.roundLabel.x = 262 + 60;
         this.roundLabel.y = 20;
         this.addChild(this.roundLabel);
         this.info = new Label(" ",TextFormatLib.format_0x00a8ff_12px_center,[FilterLib.glow_0x272727],false);
         this.info.x = 40 + 30;
         this.info.y = 71;
         this.info.width = 220;
         this.addChild(this.info);
         this.info.htmlText = StringUtil.substitute(Globalization.getString("battle.67"),"xxx","xxx");
         this.info.x = (this.width - this.info.width) / 2;
         this.roundValue = new Label("9",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.roundValue.x = 307 + 60;
         this.roundValue.y = 20;
         this.addChild(this.roundValue);
         this.attackLostLabel = new Label(Globalization.getString("battle.36") + ":",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.attackLostLabel.x = 22;
         this.attackLostLabel.y = 145 - 10;
         this.addChild(this.attackLostLabel);
         this.attackLostValue = new Label("100000",TextFormatLib.format_0xfff5ce_12px,[FilterLib.glow_0x272727]);
         this.attackLostValue.x = 100;
         this.attackLostValue.y = 145 - 10;
         this.addChild(this.attackLostValue);
         this.defenseLostLabel = new Label(Globalization.getString("battle.37") + ":",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.defenseLostLabel.x = 22;
         this.defenseLostLabel.y = 170 - 10;
         this.addChild(this.defenseLostLabel);
         this.defenseLostValue = new Label("222222",TextFormatLib.format_0xfff5ce_12px,[FilterLib.glow_0x272727]);
         this.defenseLostValue.x = 100;
         this.defenseLostValue.y = 170 - 10;
         this.addChild(this.defenseLostValue);
         this.getInfoLabel = new Label(Globalization.getString("battle.68"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.getInfoLabel.x = 22;
         this.getInfoLabel.y = 195 - 10;
         this.addChild(this.getInfoLabel);
         this.getInfoValue = new Label("222222",TextFormatLib.format_0xfff5ce_12px,[FilterLib.glow_0x272727]);
         this.getInfoValue.x = 100;
         this.getInfoValue.y = 195 - 10;
         this.addChild(this.getInfoValue);
         this.resultImage = new Bitmap();
         this.resultImage.x = 135 + 60 - 40;
         this.resultImage.y = 1;
         this.addChild(this.resultImage);
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         this.scoreLevel.show(null);
      }
      
      public function setResultData(param1:GameResultModel, param2:int, param3:int = 17) : void
      {
         this.resultImage.bitmapData = SourceManager.instance.getGameResultBitmap(param1.appraisal.toLowerCase());
         this.resultImage.y = -this.resultImage.height / 2 + 5;
         this.roundValue.text = param1.round.toString();
         if(param3 == GameResultModel.RANDOM_BOSS)
         {
            this.attackLostValue.htmlText = param1.data.reward.mycost;
            this.defenseLostValue.htmlText = param1.data.reward.monstercost;
         }
         else
         {
            this.attackLostValue.htmlText = Globalization.getString("battle.69") + "-" + param1.lostBattleTime + " " + Globalization.getString("battle.70") + "-" + param1.lostJingLi;
            this.defenseLostValue.htmlText = param1.teamBHpCost.toString();
         }
         if(param1.getJingLi > 0)
         {
            this.getInfoValue.htmlText = Globalization.getString("battle.70") + "+" + param1.getJingLi;
         }
         else
         {
            this.stateToTwoLine();
         }
         if(param2 == 0 || param2 == -1)
         {
            this.info.htmlText = StringUtil.substitute(Globalization.getString("battle.67"),param1.team1Name,param1.team2Name);
         }
         else
         {
            this.info.htmlText = StringUtil.substitute(Globalization.getString("battle.66"),param1.team1Name,param1.team2Name);
         }
      }
   }
}

