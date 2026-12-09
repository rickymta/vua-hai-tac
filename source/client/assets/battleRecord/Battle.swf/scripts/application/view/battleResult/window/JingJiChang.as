package application.view.battleResult.window
{
   import application.view.battleResult.BattleResultGainEquipList;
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
   import sourceManager.SourceManager;
   import util.Globalization;
   
   public class JingJiChang extends ScaleWindow
   {
      
      public var labelSkin:UISkin;
      
      public var attackerLostSkin:UISkin;
      
      public var defenderLostSkin:UISkin;
      
      public var roundLabel:Label;
      
      public var attackerNameValue:Label;
      
      public var underAttackerNameValue:Label;
      
      public var attacktip:Label;
      
      public var resultValue:Label;
      
      public var replayeButton:Button;
      
      public var quitButton:Button;
      
      public var roundValue:Label;
      
      public var gainWeiWangLabel:Label;
      
      public var gainWeiWangValue:Label;
      
      public var gainExperienceLabel:Label;
      
      public var gainExperienceValue:Label;
      
      public var resultImage:Bitmap;
      
      public var scoreLevel:BattleResultScoreAnimation;
      
      private var labelItemSkin:UISkin;
      
      private var labelOfItem:Label;
      
      private var itemBackSkin:UISkin;
      
      private var gainEquip:BattleResultGainEquipList;
      
      public function JingJiChang()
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
         this.roundLabel = new Label(Globalization.getString("battle.8") + ":",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.roundLabel.x = 262;
         this.roundLabel.y = 20;
         this.addChild(this.roundLabel);
         this.attackerNameValue = new Label(" ",TextFormatLib.format_0x00a8ff_12px_center,[FilterLib.glow_0x272727],false);
         this.attackerNameValue.width = 110;
         this.attackerNameValue.x = 28;
         this.attackerNameValue.y = 67;
         this.addChild(this.attackerNameValue);
         this.underAttackerNameValue = new Label(" ",TextFormatLib.format_0x00a8ff_12px_center,[FilterLib.glow_0x272727],false);
         this.underAttackerNameValue.width = 110;
         this.underAttackerNameValue.x = 159;
         this.underAttackerNameValue.y = 67;
         this.addChild(this.underAttackerNameValue);
         this.attacktip = new Label(Globalization.getString("ui.35"),TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.attacktip.x = 135;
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
         this.resultValue.x = 265;
         this.resultValue.y = 67;
         this.addChild(this.resultValue);
         this.gainWeiWangLabel = new Label(Globalization.getString("battle.47") + ":",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.gainWeiWangLabel.x = 22;
         this.gainWeiWangLabel.y = 145;
         this.addChild(this.gainWeiWangLabel);
         this.gainWeiWangValue = new Label("100000w",TextFormatLib.format_0xfff5ce_12px,[FilterLib.glow_0x272727]);
         this.gainWeiWangValue.x = 100;
         this.gainWeiWangValue.y = 145;
         this.addChild(this.gainWeiWangValue);
         this.gainExperienceLabel = new Label(Globalization.getString("battle.38") + ":",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.gainExperienceLabel.x = 22;
         this.gainExperienceLabel.y = 170;
         this.addChild(this.gainExperienceLabel);
         this.gainExperienceValue = new Label("222222y",TextFormatLib.format_0xfff5ce_12px,[FilterLib.glow_0x272727]);
         this.gainExperienceValue.x = 100;
         this.gainExperienceValue.y = 170;
         this.addChild(this.gainExperienceValue);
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
      
      public function initEquip(param1:Array) : void
      {
         if(!(param1 && param1.length))
         {
            return;
         }
         this.labelItemSkin = UIManager.getUISkin("title_bg_2");
         this.pane.addChild(this.labelItemSkin);
         this.labelItemSkin.width = 70;
         this.labelItemSkin.x = 4;
         this.labelItemSkin.y = 225;
         this.labelOfItem = new Label(Globalization.getString("battle.42"),TextFormatLib.format_0xFFB932_12px_songti,[FilterLib.glow_0x272727]);
         this.labelOfItem.x = 5;
         this.labelOfItem.y = 229;
         this.pane.addChild(this.labelOfItem);
         this.itemBackSkin = SourceManager.instance.getSkinByName("battle_text_BG");
         this.itemBackSkin.width = 320;
         this.itemBackSkin.height = 56;
         this.itemBackSkin.x = 26;
         this.itemBackSkin.y = 250;
         this.pane.addChild(this.itemBackSkin);
         this.gainEquip = new BattleResultGainEquipList();
         this.gainEquip.x = 19;
         this.gainEquip.y = 230;
         this.addChild(this.gainEquip);
         this.setSize(365,267 + 85);
         this.replayeButton.y = 277 + 35;
         this.quitButton.y = 277 + 35;
         var _loc2_:int = int(param1.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            this.gainEquip.addItem(param1[_loc3_]);
            _loc3_++;
         }
      }
      
      public function setResultData(param1:GameResultModel, param2:int) : void
      {
         this.resultImage.bitmapData = SourceManager.instance.getGameResultBitmap(param1.appraisal.toLowerCase());
         this.resultImage.y = -this.resultImage.height / 2 + 5;
         this.attackerNameValue.text = param1.team1Name;
         this.underAttackerNameValue.text = param1.team2Name;
         this.gainExperienceValue.text = param1.teamExp.toString();
         this.gainWeiWangValue.text = param1.teamPrestige.toString();
         this.roundValue.text = param1.round.toString();
         this.attacktip.text = Globalization.getString("battle.12");
         if(param2 == 0)
         {
            this.resultValue.text = Globalization.getString("battle.13");
         }
         else if(param2 == -1)
         {
            this.resultValue.text = Globalization.getString("battle.13");
         }
         else
         {
            this.resultValue.text = Globalization.getString("battle.14");
         }
      }
   }
}

