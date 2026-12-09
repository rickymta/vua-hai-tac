package application.view.battleResult.window
{
   import application.view.battleResult.BattleResultGainEquipList;
   import application.view.battleResult.BattleResultScoreAnimation;
   import flash.display.Bitmap;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.ScaleWindow;
   import sourceManager.SourceManager;
   import util.Globalization;
   
   public class ZiYuanZhan extends ScaleWindow
   {
      
      public var labelSkin:UISkin;
      
      public var attackerLostSkin:UISkin;
      
      public var defenderLostSkin:UISkin;
      
      public var roundLabel:Label;
      
      public var attackerNameValue:Label;
      
      public var attacktip:Label;
      
      public var underAttackerNameValue:Label;
      
      public var resultValue:Label;
      
      public var replayeButton:Button;
      
      public var quitButton:Button;
      
      public var resultValue2:Label;
      
      public var endTip:Label;
      
      public var underAttackerNameValue2:Label;
      
      public var roundValue:Label;
      
      public var attackerLostLabel:Label;
      
      public var attackerLostValue:Label;
      
      public var defenderLostLabel:Label;
      
      public var defenderLostValue:Label;
      
      public var labelBox:UIBox;
      
      public var resultImage:Bitmap;
      
      public var scoreLevel:BattleResultScoreAnimation;
      
      public var itemBackSkin:UISkin;
      
      public var gainEquip:BattleResultGainEquipList;
      
      public var labelItemSkin:UISkin;
      
      public var labelOfItem:Label;
      
      public function ZiYuanZhan()
      {
         var _loc1_:UISkin = UIManager.getUISkin("win_blank");
         super(_loc1_);
         this.setSize(365,367);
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
         this.labelSkin.y = 52;
         this.labelSkin.width = 344;
         this.labelSkin.height = 47;
         this.addChild(this.labelSkin);
         this.attackerLostSkin = UIManager.getUISkin("areaBack");
         this.attackerLostSkin.x = 8;
         this.attackerLostSkin.y = 145;
         this.attackerLostSkin.width = 182;
         this.attackerLostSkin.height = 21;
         this.addChild(this.attackerLostSkin);
         this.defenderLostSkin = UIManager.getUISkin("areaBack");
         this.defenderLostSkin.x = 8;
         this.defenderLostSkin.y = 170;
         this.defenderLostSkin.width = 182;
         this.defenderLostSkin.height = 21;
         this.addChild(this.defenderLostSkin);
         this.labelBox = new UIBox();
         this.addChild(this.labelBox);
         this.labelBox.x = 28;
         this.labelBox.y = 54;
         this.addChild(this.labelBox);
         this.labelBox.leftSpace = 0;
         this.labelBox.topSpace = 0;
         this.labelBox.styleToLine(4);
         this.roundLabel = new Label(Globalization.getString("battle.8") + ":",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.roundLabel.x = 262;
         this.roundLabel.y = 20;
         this.addChild(this.roundLabel);
         this.roundValue = new Label("9",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.roundValue.x = 307;
         this.roundValue.y = 20;
         this.addChild(this.roundValue);
         this.attackerNameValue = new Label(" ",TextFormatLib.format_0x00a8ff_12px_center,[FilterLib.glow_0x272727],false);
         this.attackerNameValue.x = 28;
         this.attackerNameValue.y = 54;
         this.attackerNameValue.width = 100;
         this.addChild(this.attackerNameValue);
         this.attacktip = new Label(Globalization.getString("Globalization.183"),TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.attacktip.x = 129;
         this.attacktip.y = 54;
         this.addChild(this.attacktip);
         this.underAttackerNameValue = new Label(" ",TextFormatLib.format_0x00a8ff_12px_center,[FilterLib.glow_0x272727],false);
         this.underAttackerNameValue.x = 157;
         this.underAttackerNameValue.y = 54;
         this.underAttackerNameValue.width = 100;
         this.addChild(this.underAttackerNameValue);
         this.resultValue = new Label(Globalization.getString("battle.14"),TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.resultValue.x = 257;
         this.resultValue.y = 54;
         this.addChild(this.resultValue);
         this.resultValue2 = new Label(Globalization.getString("battle.20"),TextFormatLib.format_0xFFED89_12px_center,[FilterLib.glow_0x272727]);
         this.resultValue2.x = 73;
         this.resultValue2.y = 79;
         this.addChild(this.resultValue2);
         this.underAttackerNameValue2 = new Label(" ",TextFormatLib.format_0x00a8ff_12px_center,[FilterLib.glow_0x272727],false);
         this.underAttackerNameValue2.x = 134;
         this.underAttackerNameValue2.y = 79;
         this.underAttackerNameValue2.width = 100;
         this.addChild(this.underAttackerNameValue2);
         this.endTip = new Label(Globalization.getString("battle.44"),TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.endTip.x = 235;
         this.endTip.y = 79;
         this.addChild(this.endTip);
         this.attackerLostLabel = new Label(Globalization.getString("battle.36") + ":",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.attackerLostLabel.x = 22;
         this.attackerLostLabel.y = 145;
         this.addChild(this.attackerLostLabel);
         this.attackerLostValue = new Label("100000",TextFormatLib.format_0xfff5ce_12px,[FilterLib.glow_0x272727]);
         this.attackerLostValue.x = 100;
         this.attackerLostValue.y = 145;
         this.addChild(this.attackerLostValue);
         this.defenderLostLabel = new Label(Globalization.getString("battle.37") + ":",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.defenderLostLabel.x = 22;
         this.defenderLostLabel.y = 170;
         this.addChild(this.defenderLostLabel);
         this.defenderLostValue = new Label("222222",TextFormatLib.format_0xfff5ce_12px,[FilterLib.glow_0x272727]);
         this.defenderLostValue.x = 100;
         this.defenderLostValue.y = 170;
         this.addChild(this.defenderLostValue);
         this.replayeButton = new Button(Globalization.getString("battle.39"));
         this.replayeButton.x = 89;
         this.replayeButton.y = 327;
         this.replayeButton.width = 69;
         this.replayeButton.height = 28;
         this.addChild(this.replayeButton);
         this.quitButton = new Button(Globalization.getString("Globalization.37"));
         this.quitButton.x = 186;
         this.quitButton.y = 327;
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
         if(!this.labelItemSkin)
         {
            this.labelItemSkin = UIManager.getUISkin("title_bg_2");
         }
         if(!this.labelItemSkin.parent)
         {
            this.pane.addChild(this.labelItemSkin);
            this.labelItemSkin.width = 70;
            this.labelItemSkin.x = 4;
            this.labelItemSkin.y = 225;
         }
         if(!this.labelOfItem)
         {
            this.labelOfItem = new Label(Globalization.getString("battle.42"),TextFormatLib.format_0xFFB932_12px_songti,[FilterLib.glow_0x272727]);
         }
         if(!this.labelOfItem.parent)
         {
            this.labelOfItem.x = 5;
            this.labelOfItem.y = 229;
            this.pane.addChild(this.labelOfItem);
         }
         if(!this.itemBackSkin)
         {
            this.itemBackSkin = SourceManager.instance.getSkinByName("battle_text_BG");
            this.itemBackSkin.width = 320;
            this.itemBackSkin.height = 56;
            this.itemBackSkin.x = 26;
            this.itemBackSkin.y = 250;
         }
         if(!this.itemBackSkin.parent)
         {
            this.pane.addChild(this.itemBackSkin);
         }
         if(!this.gainEquip)
         {
            this.gainEquip = new BattleResultGainEquipList();
            this.gainEquip.x = 19;
            this.gainEquip.y = 230;
         }
         if(!this.gainEquip.parent)
         {
            this.addChild(this.gainEquip);
         }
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

