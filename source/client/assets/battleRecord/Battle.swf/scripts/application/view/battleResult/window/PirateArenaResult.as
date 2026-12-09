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
   
   public class PirateArenaResult extends ScaleWindow
   {
      
      public var resultImage:Bitmap;
      
      public var scoreLevel:BattleResultScoreAnimation;
      
      public var roundLabel:Label;
      
      public var roundValue:Label;
      
      public var attackerNameValue:Label;
      
      public var underAttackerNameValue:Label;
      
      public var attacktip:Label;
      
      public var resultValue:Label;
      
      public var playerAttack:Label;
      
      public var attackIntegralValue:Label;
      
      public var attackHonourValue:Label;
      
      public var defenderAttack:Label;
      
      public var defenderIntegralValue:Label;
      
      public var defenderHonourValue:Label;
      
      public var replayeButton:Button;
      
      public var quitButton:Button;
      
      public function PirateArenaResult()
      {
         var _loc1_:UISkin = UIManager.getUISkin("win_blank");
         super(_loc1_);
         this.setSize(365,300);
         this.isLive = false;
         this.addUI();
      }
      
      private function addUI() : void
      {
         var _loc3_:UISkin = null;
         this.resultImage = new Bitmap();
         this.resultImage.x = 135;
         this.resultImage.y = 1;
         this.addChild(this.resultImage);
         if(!this.scoreLevel)
         {
            this.scoreLevel = new BattleResultScoreAnimation();
            this.scoreLevel.x = 220;
            this.scoreLevel.y = 129;
            this.addChild(this.scoreLevel);
         }
         this.roundLabel = new Label(Globalization.getString("battle.8") + ":",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.roundLabel.x = 262;
         this.roundLabel.y = 20;
         this.addChild(this.roundLabel);
         this.roundValue = new Label("9",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.roundValue.x = 307;
         this.roundValue.y = 20;
         this.addChild(this.roundValue);
         var _loc1_:UISkin = UIManager.getUISkin("areaBack");
         _loc1_.x = 8;
         _loc1_.y = 52;
         _loc1_.setSize(344,47);
         this.addChild(_loc1_);
         this.attackerNameValue = new Label("",TextFormatLib.format_0x00a8ff_12px_center,[FilterLib.glow_0x272727],false);
         this.attackerNameValue.width = 110;
         this.attackerNameValue.x = 28;
         this.attackerNameValue.y = 67;
         this.addChild(this.attackerNameValue);
         this.attacktip = new Label(Globalization.getString("ui.35"),TextFormatLib.format_0xFFED89_12px);
         this.attacktip.x = 135;
         this.attacktip.y = 67;
         this.addChild(this.attacktip);
         this.underAttackerNameValue = new Label(" ",TextFormatLib.format_0x00a8ff_12px_center);
         this.underAttackerNameValue.width = 110;
         this.underAttackerNameValue.x = 180;
         this.underAttackerNameValue.y = 67;
         this.addChild(this.underAttackerNameValue);
         this.resultValue = new Label(Globalization.getString("battle.14"),TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.resultValue.x = 265;
         this.resultValue.y = 67;
         this.addChild(this.resultValue);
         this.playerAttack = new Label("",TextFormatLib.format_0xFFED89_12px);
         this.playerAttack.x = 22;
         this.playerAttack.y = 115;
         this.addChild(this.playerAttack);
         var _loc2_:UISkin = UIManager.getUISkin("areaBack");
         _loc2_.x = 8;
         _loc2_.y = 135;
         _loc2_.setSize(182,21);
         this.addChild(_loc2_);
         this.attackIntegralValue = new Label("",TextFormatLib.format_0xFFB932_12px);
         this.attackIntegralValue.x = 22;
         this.attackIntegralValue.y = 135;
         this.addChild(this.attackIntegralValue);
         _loc3_ = UIManager.getUISkin("areaBack");
         _loc3_.x = 8;
         _loc3_.y = 160;
         _loc3_.setSize(182,21);
         this.addChild(_loc3_);
         this.attackHonourValue = new Label("",TextFormatLib.format_0xFFB932_12px);
         this.attackHonourValue.x = 22;
         this.attackHonourValue.y = 160;
         this.addChild(this.attackHonourValue);
         this.defenderAttack = new Label("",TextFormatLib.format_0xFFED89_12px);
         this.defenderAttack.x = 22;
         this.defenderAttack.y = 188;
         this.addChild(this.defenderAttack);
         var _loc4_:UISkin = UIManager.getUISkin("areaBack");
         _loc4_.x = 8;
         _loc4_.y = 208;
         _loc4_.setSize(182,21);
         this.addChild(_loc4_);
         this.defenderIntegralValue = new Label("",TextFormatLib.format_0xFFB932_12px);
         this.defenderIntegralValue.x = 22;
         this.defenderIntegralValue.y = 208;
         this.addChild(this.defenderIntegralValue);
         var _loc5_:UISkin = UIManager.getUISkin("areaBack");
         _loc5_.x = 8;
         _loc5_.y = 233;
         _loc5_.setSize(182,21);
         this.addChild(_loc5_);
         this.defenderHonourValue = new Label("",TextFormatLib.format_0xFFB932_12px);
         this.defenderHonourValue.x = 22;
         this.defenderHonourValue.y = 233;
         this.addChild(this.defenderHonourValue);
         this.replayeButton = new Button(Globalization.getString("battle.39"));
         this.replayeButton.x = 89;
         this.replayeButton.y = 256;
         this.replayeButton.width = 69;
         this.replayeButton.height = 28;
         this.addChild(this.replayeButton);
         this.quitButton = new Button(Globalization.getString("Globalization.37"));
         this.quitButton.x = 186;
         this.quitButton.y = 256;
         this.quitButton.width = 69;
         this.quitButton.height = 28;
         this.addChild(this.quitButton);
         if(SourceManager.record)
         {
            this.quitButton.enabled = false;
         }
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         this.scoreLevel.show(null);
      }
      
      public function setResultData(param1:GameResultModel, param2:int) : void
      {
         this.resultImage.bitmapData = SourceManager.instance.getGameResultBitmap(param1.appraisal.toLowerCase());
         this.resultImage.y = -this.resultImage.height / 2 + 5;
         this.attackerNameValue.text = param1.team1Name;
         this.underAttackerNameValue.text = param1.team2Name;
         var _loc3_:Object = param1.data;
         this.playerAttack.htmlText = StringUtil.substitute(Globalization.getString("battle.86"),param1.team1Name);
         var _loc4_:Object = _loc3_.reward["attacker"];
         if(_loc4_.credits >= 0)
         {
            this.attackIntegralValue.htmlText = StringUtil.substitute(Globalization.getString("battle.84"),_loc4_.credits);
         }
         else
         {
            this.attackIntegralValue.htmlText = StringUtil.substitute(Globalization.getString("battle.87"),-_loc4_.credits);
         }
         if(_loc4_.honor >= 0)
         {
            this.attackHonourValue.htmlText = StringUtil.substitute(Globalization.getString("battle.85"),_loc4_.honor);
         }
         else
         {
            this.attackHonourValue.htmlText = StringUtil.substitute(Globalization.getString("battle.88"),-_loc4_.honor);
         }
         this.defenderAttack.htmlText = StringUtil.substitute(Globalization.getString("battle.86"),param1.team2Name);
         var _loc5_:Object = _loc3_.reward["defender"];
         if(_loc5_.credits >= 0)
         {
            this.defenderIntegralValue.htmlText = StringUtil.substitute(Globalization.getString("battle.84"),_loc5_.credits);
         }
         else
         {
            this.defenderIntegralValue.htmlText = StringUtil.substitute(Globalization.getString("battle.87"),-_loc5_.credits);
         }
         if(_loc5_.honor >= 0)
         {
            this.defenderHonourValue.htmlText = StringUtil.substitute(Globalization.getString("battle.85"),_loc5_.honor);
         }
         else
         {
            this.defenderHonourValue.htmlText = StringUtil.substitute(Globalization.getString("battle.88"),-_loc5_.honor);
         }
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

