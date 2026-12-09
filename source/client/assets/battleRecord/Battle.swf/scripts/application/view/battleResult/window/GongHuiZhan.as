package application.view.battleResult.window
{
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
   
   public class GongHuiZhan extends ScaleWindow
   {
      
      public var labelSkin:UISkin;
      
      public var attackerLostSkin:UISkin;
      
      public var defenderLostSkin:UISkin;
      
      public var roundLabel:Label;
      
      public var attackerNameValue:Label;
      
      public var underAttackerNameValue:Label;
      
      public var attacktip:Label;
      
      public var replayeButton:Button;
      
      public var quitButton:Button;
      
      public var roundValue:Label;
      
      public var resultValue:Label;
      
      public var gainWeiWangLabel:Label;
      
      public var gainWeiWangValue:Label;
      
      public var gainGongXianLabel:Label;
      
      public var gainGongXianValue:Label;
      
      public var resultImage:Bitmap;
      
      public function GongHuiZhan()
      {
         var _loc1_:UISkin = UIManager.getUISkin("win_blank");
         super(_loc1_);
         this.setSize(365,267);
         this.isLive = false;
         this.addUI();
      }
      
      private function addUI() : void
      {
         this.labelSkin = UIManager.getUISkin("areaBack");
         this.labelSkin.x = 8;
         this.labelSkin.y = 52;
         this.labelSkin.width = 344;
         this.labelSkin.height = 47;
         this.addChild(this.labelSkin);
         this.attackerLostSkin = UIManager.getUISkin("areaBack");
         this.attackerLostSkin.x = 83;
         this.attackerLostSkin.y = 144;
         this.attackerLostSkin.width = 182;
         this.attackerLostSkin.height = 21;
         this.addChild(this.attackerLostSkin);
         this.defenderLostSkin = UIManager.getUISkin("areaBack");
         this.defenderLostSkin.x = 82;
         this.defenderLostSkin.y = 170;
         this.defenderLostSkin.width = 182;
         this.defenderLostSkin.height = 21;
         this.addChild(this.defenderLostSkin);
         this.roundLabel = new Label(Globalization.getString("battle.8") + ":",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727],false);
         this.roundLabel.width = 110;
         this.roundLabel.x = 262;
         this.roundLabel.y = 20;
         this.addChild(this.roundLabel);
         this.attackerNameValue = new Label(" ",TextFormatLib.format_0x00a8ff_12px_center,[FilterLib.glow_0x272727]);
         this.attackerNameValue.x = 34;
         this.attackerNameValue.y = 67;
         this.addChild(this.attackerNameValue);
         this.underAttackerNameValue = new Label(" ",TextFormatLib.format_0x00a8ff_12px_center,[FilterLib.glow_0x272727],false);
         this.underAttackerNameValue.width = 110;
         this.underAttackerNameValue.x = 166;
         this.underAttackerNameValue.y = 67;
         this.addChild(this.underAttackerNameValue);
         this.attacktip = new Label(Globalization.getString("battle.17"),TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.attacktip.x = 141;
         this.attacktip.y = 67;
         this.addChild(this.attacktip);
         this.replayeButton = new Button(Globalization.getString("battle.39"));
         this.replayeButton.x = 89;
         this.replayeButton.y = 227;
         this.replayeButton.width = 69;
         this.replayeButton.height = 28;
         this.addChild(this.replayeButton);
         this.quitButton = new Button(Globalization.getString("Globalization.37"));
         this.quitButton.x = 186;
         this.quitButton.y = 227;
         this.quitButton.width = 69;
         this.quitButton.height = 28;
         this.addChild(this.quitButton);
         if(SourceManager.record)
         {
            this.quitButton.enabled = false;
         }
         this.roundValue = new Label("9",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.roundValue.x = 307;
         this.roundValue.y = 20;
         this.addChild(this.roundValue);
         this.resultValue = new Label(Globalization.getString("battle.14"),TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.resultValue.x = 273;
         this.resultValue.y = 67;
         this.addChild(this.resultValue);
         this.gainWeiWangLabel = new Label(Globalization.getString("battle.47") + ":",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.gainWeiWangLabel.x = 113;
         this.gainWeiWangLabel.y = 145;
         this.addChild(this.gainWeiWangLabel);
         this.gainWeiWangValue = new Label("100000w",TextFormatLib.format_0xfff5ce_12px,[FilterLib.glow_0x272727]);
         this.gainWeiWangValue.x = 168;
         this.gainWeiWangValue.y = 145;
         this.addChild(this.gainWeiWangValue);
         this.gainGongXianLabel = new Label(Globalization.getString("battle.38") + ":",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.gainGongXianLabel.x = 113;
         this.gainGongXianLabel.y = 170;
         this.addChild(this.gainGongXianLabel);
         this.gainGongXianValue = new Label("222222y",TextFormatLib.format_0xfff5ce_12px,[FilterLib.glow_0x272727]);
         this.gainGongXianValue.x = 169;
         this.gainGongXianValue.y = 170;
         this.addChild(this.gainGongXianValue);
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
      }
   }
}

