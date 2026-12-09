package application.view.battleResult.window
{
   import flash.display.Bitmap;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.window.ScaleWindow;
   import sourceManager.SourceManager;
   import util.Globalization;
   
   public class DuoRenZuDui extends ScaleWindow
   {
      
      public var labelSkin:UISkin;
      
      public var attackerLostSkin:UISkin;
      
      public var defenderLostSkin:UISkin;
      
      public var itemSlotSkin:UISkin;
      
      public var roundLabel:Label;
      
      public var attackerNameValue:Label;
      
      public var underAttackerNameValue:Label;
      
      public var attacktip:Label;
      
      public var replayeButton:Button;
      
      public var quitButton:Button;
      
      public var roundValue:Label;
      
      public var resultValue:Label;
      
      public var attackerLostLabel:Label;
      
      public var attackerLostValue:Label;
      
      public var gainExperienceLabel:Label;
      
      public var gainExperienceValue:Label;
      
      public var item1:Slot;
      
      public var item2:Slot;
      
      public var item3:Slot;
      
      public var gainTipLabel:Label;
      
      public var resultImage:Bitmap;
      
      public function DuoRenZuDui()
      {
         var _loc1_:UISkin = UIManager.getUISkin("win_blank");
         super(_loc1_);
         this.setSize(365,228);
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
         this.attackerLostSkin.x = 11;
         this.attackerLostSkin.y = 120;
         this.attackerLostSkin.width = 182;
         this.attackerLostSkin.height = 21;
         this.addChild(this.attackerLostSkin);
         this.defenderLostSkin = UIManager.getUISkin("areaBack");
         this.defenderLostSkin.x = 10;
         this.defenderLostSkin.y = 148;
         this.defenderLostSkin.width = 182;
         this.defenderLostSkin.height = 21;
         this.addChild(this.defenderLostSkin);
         this.itemSlotSkin = UIManager.getUISkin("areaBack");
         this.itemSlotSkin.x = 205;
         this.itemSlotSkin.y = 121;
         this.itemSlotSkin.width = 151;
         this.itemSlotSkin.height = 53;
         this.addChild(this.itemSlotSkin);
         this.roundLabel = new Label(Globalization.getString("battle.8") + ":",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.roundLabel.x = 262;
         this.roundLabel.y = 20;
         this.addChild(this.roundLabel);
         this.attackerNameValue = new Label(" ",TextFormatLib.format_0x00a8ff_12px_center,[FilterLib.glow_0x272727],false);
         this.attackerNameValue.width = 110;
         this.attackerNameValue.x = 28;
         this.attackerNameValue.y = 68;
         this.addChild(this.attackerNameValue);
         this.underAttackerNameValue = new Label(" ",TextFormatLib.format_0x00a8ff_12px_center,[FilterLib.glow_0x272727],false);
         this.underAttackerNameValue.width = 110;
         this.underAttackerNameValue.x = 161;
         this.underAttackerNameValue.y = 68;
         this.addChild(this.underAttackerNameValue);
         this.attacktip = new Label(Globalization.getString("battle.17"),TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.attacktip.x = 136;
         this.attacktip.y = 68;
         this.addChild(this.attacktip);
         this.replayeButton = new Button(Globalization.getString("battle.39"));
         this.replayeButton.x = 88;
         this.replayeButton.y = 185;
         this.replayeButton.width = 69;
         this.replayeButton.height = 28;
         this.addChild(this.replayeButton);
         this.quitButton = new Button(Globalization.getString("Globalization.37"));
         this.quitButton.x = 186;
         this.quitButton.y = 185;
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
         this.resultValue.x = 268;
         this.resultValue.y = 68;
         this.addChild(this.resultValue);
         this.attackerLostLabel = new Label(Globalization.getString("battle.36") + ":",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.attackerLostLabel.x = 26;
         this.attackerLostLabel.y = 148;
         this.addChild(this.attackerLostLabel);
         this.attackerLostValue = new Label("100000w",TextFormatLib.format_0xfff5ce_12px,[FilterLib.glow_0x272727]);
         this.attackerLostValue.x = 101;
         this.attackerLostValue.y = 150;
         this.addChild(this.attackerLostValue);
         this.gainExperienceLabel = new Label(Globalization.getString("battle.38") + ":",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.gainExperienceLabel.x = 28;
         this.gainExperienceLabel.y = 122;
         this.addChild(this.gainExperienceLabel);
         this.gainExperienceValue = new Label("222222y",TextFormatLib.format_0xfff5ce_12px,[FilterLib.glow_0x272727]);
         this.gainExperienceValue.x = 101;
         this.gainExperienceValue.y = 121;
         this.addChild(this.gainExperienceValue);
         this.item1 = new Slot();
         this.item1.x = 207;
         this.item1.y = 125;
         this.addChild(this.item1);
         this.item2 = new Slot();
         this.item2.x = 257;
         this.item2.y = 125;
         this.addChild(this.item2);
         this.item3 = new Slot();
         this.item3.x = 307;
         this.item3.y = 124;
         this.addChild(this.item3);
         this.gainTipLabel = new Label(Globalization.getString("battle.42") + ":",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.gainTipLabel.x = 256;
         this.gainTipLabel.y = 102;
         this.addChild(this.gainTipLabel);
         this.resultImage = new Bitmap();
         this.resultImage.x = 135;
         this.resultImage.y = -this.resultImage.height / 2 + 5;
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

