package application.view.battleResult.window
{
   import application.view.battleResult.BattleResultScoreAnimation;
   import flash.display.Bitmap;
   import flash.text.TextFieldAutoSize;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.ScaleWindow;
   import sourceManager.SourceManager;
   import util.Globalization;
   
   public class ZhengFuXiaShu extends ScaleWindow
   {
      
      public var areaBack:UISkin;
      
      public var roundLabel:Label;
      
      public var roundValue:Label;
      
      public var attackerNameValue:Label;
      
      public var resultRemarkValue:Label;
      
      public var underAttackerNameValue:Label;
      
      public var attackLabel:Label;
      
      public var resultValue:Label;
      
      public var underAttackerNameValue2:Label;
      
      public var attackerNameValue2:Label;
      
      public var tip1:Label;
      
      public var endLabel:Label;
      
      public var replayeButton:Button;
      
      public var quitButton:Button;
      
      public var resultImage:Bitmap;
      
      public var scoreLevel:BattleResultScoreAnimation;
      
      public function ZhengFuXiaShu()
      {
         var _loc1_:UISkin = UIManager.getUISkin("win_blank");
         super(_loc1_);
         this.setSize(365,267);
         this.isLive = false;
         this.addUI();
      }
      
      private function addUI() : void
      {
         this.areaBack = UIManager.getUISkin("areaBack");
         this.areaBack.x = 12;
         this.areaBack.y = 54;
         this.areaBack.width = 344;
         this.areaBack.height = 47;
         this.addChild(this.areaBack);
         if(!this.scoreLevel)
         {
            this.scoreLevel = new BattleResultScoreAnimation();
            this.scoreLevel.x = 150;
            this.scoreLevel.y = 129;
            this.addChild(this.scoreLevel);
         }
         this.roundLabel = new Label(Globalization.getString("battle.8") + ":",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.roundLabel.x = 262;
         this.roundLabel.y = 20;
         this.addChild(this.roundLabel);
         this.roundValue = new Label("22",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.roundValue.x = 307;
         this.roundValue.y = 20;
         this.addChild(this.roundValue);
         this.attackerNameValue = new Label(" ",TextFormatLib.format_0x00a8ff_12px_center,[FilterLib.glow_0x272727],false);
         this.attackerNameValue.x = 39;
         this.attackerNameValue.y = 57;
         this.attackerNameValue.width = 110;
         this.addChild(this.attackerNameValue);
         this.resultRemarkValue = addChild(new Label(" ",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727])) as Label;
         this.resultRemarkValue.x = 57;
         this.resultRemarkValue.y = 80;
         this.resultRemarkValue.width = 280;
         this.resultRemarkValue.autoSize = TextFieldAutoSize.CENTER;
         this.resultRemarkValue.visible = false;
         this.underAttackerNameValue = new Label(" ",TextFormatLib.format_0x00a8ff_12px_center,[FilterLib.glow_0x272727],false);
         this.underAttackerNameValue.x = 209;
         this.underAttackerNameValue.y = 56;
         this.underAttackerNameValue.width = 110;
         this.addChild(this.underAttackerNameValue);
         this.attackLabel = new Label(Globalization.getString("Globalization.183"),TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.attackLabel.x = 147;
         this.attackLabel.y = 56;
         this.addChild(this.attackLabel);
         this.resultValue = new Label(Globalization.getString("battle.45"),TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.resultValue.x = 310;
         this.resultValue.y = 56;
         this.addChild(this.resultValue);
         this.underAttackerNameValue2 = new Label(" ",TextFormatLib.format_0x00a8ff_12px_center,[FilterLib.glow_0x272727],false);
         this.underAttackerNameValue2.x = 39;
         this.underAttackerNameValue2.y = 80;
         this.underAttackerNameValue2.width = 110;
         this.addChild(this.underAttackerNameValue2);
         this.attackerNameValue2 = new Label(" ",TextFormatLib.format_0x00a8ff_12px_center,[FilterLib.glow_0x272727],false);
         this.attackerNameValue2.x = 182;
         this.attackerNameValue2.y = 80;
         this.attackerNameValue2.width = 110;
         this.addChild(this.attackerNameValue2);
         this.tip1 = new Label(Globalization.getString("battle.23"),TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.tip1.x = 147;
         this.tip1.y = 80;
         this.addChild(this.tip1);
         this.endLabel = new Label(Globalization.getString("battle.24"),TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.endLabel.x = 294;
         this.endLabel.y = 81;
         this.addChild(this.endLabel);
         this.replayeButton = new Button(Globalization.getString("battle.39"));
         this.replayeButton.x = 90;
         this.replayeButton.y = 228;
         this.replayeButton.width = 69;
         this.replayeButton.height = 28;
         this.addChild(this.replayeButton);
         this.quitButton = new Button(Globalization.getString("Globalization.37"));
         this.quitButton.x = 187;
         this.quitButton.y = 228;
         this.quitButton.width = 69;
         this.quitButton.height = 28;
         this.addChild(this.quitButton);
         if(SourceManager.record)
         {
            this.quitButton.enabled = false;
         }
         this.resultImage = new Bitmap();
         this.resultImage.x = 135;
         this.resultImage.y = 1;
         this.addChild(this.resultImage);
      }
      
      private function removeUI() : void
      {
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         this.scoreLevel.show(null);
      }
   }
}

