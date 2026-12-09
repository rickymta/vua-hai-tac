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
   import sourceManager.SourceManager;
   import util.Globalization;
   
   public class GangKouGongDa extends ScaleWindow
   {
      
      public var labelSkin:UISkin;
      
      public var attackerLostSkin:UISkin;
      
      public var defenderLostSkin:UISkin;
      
      public var gainWeiWangSkin:UISkin;
      
      public var replayeButton:Button;
      
      public var quitButton:Button;
      
      public var roundLabel:Label;
      
      public var attackerNameValue:Label;
      
      public var underAttackerNameValue:Label;
      
      public var attacktip:Label;
      
      public var roundValue:Label;
      
      public var resultValue:Label;
      
      public var attackerLostLabel:Label;
      
      public var attackerLostValue:Label;
      
      public var defenderLostLabel:Label;
      
      public var defenderLostValue:Label;
      
      public var gainWeiWangLabel:Label;
      
      public var gainWeiWangValue:Label;
      
      public var resultImage:Bitmap;
      
      public var scoreLevel:BattleResultScoreAnimation;
      
      public function GangKouGongDa()
      {
         var _loc1_:UISkin = UIManager.getUISkin("win_blank");
         super(_loc1_);
         this.setSize(365,267);
         this.isLive = false;
         this.addUI();
      }
      
      private function addUI() : void
      {
         if(!this.scoreLevel)
         {
            this.scoreLevel = new BattleResultScoreAnimation();
            this.scoreLevel.x = 220;
            this.scoreLevel.y = 109;
            this.addChild(this.scoreLevel);
         }
         this.labelSkin = UIManager.getUISkin("areaBack");
         this.labelSkin.x = 8;
         this.labelSkin.y = 55;
         this.labelSkin.width = 344;
         this.labelSkin.height = 47;
         this.addChild(this.labelSkin);
         this.attackerLostSkin = UIManager.getUISkin("areaBack");
         this.attackerLostSkin.x = 8;
         this.attackerLostSkin.y = 130;
         this.attackerLostSkin.width = 182;
         this.attackerLostSkin.height = 21;
         this.addChild(this.attackerLostSkin);
         this.defenderLostSkin = UIManager.getUISkin("areaBack");
         this.defenderLostSkin.x = 8;
         this.defenderLostSkin.y = 157;
         this.defenderLostSkin.width = 182;
         this.defenderLostSkin.height = 21;
         this.addChild(this.defenderLostSkin);
         this.gainWeiWangSkin = UIManager.getUISkin("areaBack");
         this.gainWeiWangSkin.x = 8;
         this.gainWeiWangSkin.y = 183;
         this.gainWeiWangSkin.width = 182;
         this.gainWeiWangSkin.height = 21;
         this.addChild(this.gainWeiWangSkin);
         this.replayeButton = new Button(Globalization.getString("battle.39"));
         this.replayeButton.x = 89;
         this.replayeButton.y = 227;
         this.replayeButton.width = 69;
         this.replayeButton.height = 28;
         this.addChild(this.replayeButton);
         this.quitButton = new Button(Globalization.getString("Globalization.37"));
         this.quitButton.x = 189;
         this.quitButton.y = 227;
         this.quitButton.width = 69;
         this.quitButton.height = 28;
         this.addChild(this.quitButton);
         if(SourceManager.record)
         {
            this.quitButton.enabled = false;
         }
         this.roundLabel = new Label(Globalization.getString("battle.46") + ":",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.roundLabel.x = 262;
         this.roundLabel.y = 20;
         this.addChild(this.roundLabel);
         this.attackerNameValue = new Label(" ",TextFormatLib.format_0x00a8ff_12px_center,[FilterLib.glow_0x272727],false);
         this.attackerNameValue.width = 110;
         this.attackerNameValue.x = 39;
         this.attackerNameValue.y = 70;
         this.addChild(this.attackerNameValue);
         this.underAttackerNameValue = new Label(" ",TextFormatLib.format_0x00a8ff_12px_center,[FilterLib.glow_0x272727],false);
         this.underAttackerNameValue.width = 110;
         this.underAttackerNameValue.x = 181;
         this.underAttackerNameValue.y = 70;
         this.addChild(this.underAttackerNameValue);
         this.attacktip = new Label(Globalization.getString("battle.48"),TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.attacktip.x = 146;
         this.attacktip.y = 70;
         this.addChild(this.attacktip);
         this.roundValue = new Label("9",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.roundValue.x = 307;
         this.roundValue.y = 20;
         this.addChild(this.roundValue);
         this.resultValue = new Label(Globalization.getString("battle.15"),TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.resultValue.x = 287;
         this.resultValue.y = 70;
         this.addChild(this.resultValue);
         this.attackerLostLabel = new Label(Globalization.getString("battle.36") + ":",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.attackerLostLabel.x = 22;
         this.attackerLostLabel.y = 130;
         this.addChild(this.attackerLostLabel);
         this.attackerLostValue = new Label("100000",TextFormatLib.format_0xfff5ce_12px,[FilterLib.glow_0x272727]);
         this.attackerLostValue.x = 98;
         this.attackerLostValue.y = 131;
         this.addChild(this.attackerLostValue);
         this.defenderLostLabel = new Label(Globalization.getString("battle.37") + ":",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.defenderLostLabel.x = 21;
         this.defenderLostLabel.y = 158;
         this.addChild(this.defenderLostLabel);
         this.defenderLostValue = new Label("222222",TextFormatLib.format_0xfff5ce_12px,[FilterLib.glow_0x272727]);
         this.defenderLostValue.x = 98;
         this.defenderLostValue.y = 158;
         this.addChild(this.defenderLostValue);
         this.gainWeiWangLabel = new Label(Globalization.getString("battle.47") + ":",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.gainWeiWangLabel.x = 22;
         this.gainWeiWangLabel.y = 184;
         this.addChild(this.gainWeiWangLabel);
         this.gainWeiWangValue = new Label(Globalization.getString("battle.49"),TextFormatLib.format_0xfff5ce_12px,[FilterLib.glow_0x272727]);
         this.gainWeiWangValue.x = 98;
         this.gainWeiWangValue.y = 184;
         this.addChild(this.gainWeiWangValue);
         this.resultImage = new Bitmap();
         this.resultImage.x = 135;
         this.resultImage.y = 1;
         this.addChild(this.resultImage);
      }
      
      public function removeUI() : void
      {
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         this.scoreLevel.show(null);
      }
   }
}

