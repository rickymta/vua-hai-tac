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
   
   public class GuildDefendBattle extends ScaleWindow
   {
      
      public var replayeButton:Button;
      
      public var quitButton:Button;
      
      public var roundValue:Label;
      
      public var gainBellyValue:Label;
      
      public var gainWeiWangValue:Label;
      
      public var gainExperienceValue:Label;
      
      public var gainTechValue:Label;
      
      public var damageValue:Label;
      
      public var resultImage:Bitmap;
      
      public var scoreLevel:BattleResultScoreAnimation;
      
      private var gainEquip:BattleResultGainEquipList;
      
      public function GuildDefendBattle()
      {
         var _loc1_:UISkin = UIManager.getUISkin("win_blank");
         super(_loc1_);
         this.setSize(365,340);
         this.isLive = false;
         this.addUI();
      }
      
      private function addUI() : void
      {
         var _loc5_:UISkin = null;
         var _loc11_:Label = null;
         if(!this.scoreLevel)
         {
            this.scoreLevel = new BattleResultScoreAnimation();
            this.scoreLevel.x = 220;
            this.scoreLevel.y = 102;
            this.addChild(this.scoreLevel);
         }
         var _loc1_:Label = new Label(Globalization.getString("battle.8") + ":",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc1_.x = 262;
         _loc1_.y = 20;
         addChild(_loc1_);
         this.roundValue = new Label("9",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.roundValue.x = 307;
         this.roundValue.y = 20;
         this.addChild(this.roundValue);
         var _loc2_:UISkin = UIManager.getUISkin("areaBack");
         _loc2_.x = 8;
         _loc2_.y = 70;
         _loc2_.setSize(182,21);
         this.addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("areaBack");
         _loc3_.x = 8;
         _loc3_.y = 95;
         _loc3_.setSize(182,21);
         this.addChild(_loc3_);
         var _loc4_:UISkin = UIManager.getUISkin("areaBack");
         _loc4_.x = 8;
         _loc4_.y = 120;
         _loc4_.setSize(182,21);
         this.addChild(_loc4_);
         _loc5_ = UIManager.getUISkin("areaBack");
         _loc5_.x = 8;
         _loc5_.y = 145;
         _loc5_.setSize(182,21);
         this.addChild(_loc5_);
         var _loc6_:UISkin = UIManager.getUISkin("areaBack");
         _loc6_.x = 8;
         _loc6_.y = 170;
         _loc6_.setSize(182,21);
         this.addChild(_loc6_);
         var _loc7_:Label = new Label(Globalization.getString("sail.19") + ":",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc7_.x = 22;
         _loc7_.y = 70;
         this.addChild(_loc7_);
         this.gainBellyValue = new Label("100000w",TextFormatLib.format_0xfff5ce_12px,[FilterLib.glow_0x272727]);
         this.gainBellyValue.x = 100;
         this.gainBellyValue.y = 70;
         this.addChild(this.gainBellyValue);
         var _loc8_:Label = new Label(Globalization.getString("battle.47") + ":",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc8_.x = 22;
         _loc8_.y = 95;
         this.addChild(_loc8_);
         this.gainWeiWangValue = new Label("100000w",TextFormatLib.format_0xfff5ce_12px,[FilterLib.glow_0x272727]);
         this.gainWeiWangValue.x = 100;
         this.gainWeiWangValue.y = 95;
         this.addChild(this.gainWeiWangValue);
         var _loc9_:Label = new Label(Globalization.getString("battle.38") + ":",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc9_.x = 22;
         _loc9_.y = 120;
         this.addChild(_loc9_);
         this.gainExperienceValue = new Label("222222y",TextFormatLib.format_0xfff5ce_12px,[FilterLib.glow_0x272727]);
         this.gainExperienceValue.x = 100;
         this.gainExperienceValue.y = 120;
         this.addChild(this.gainExperienceValue);
         var _loc10_:Label = new Label(Globalization.getString("battle.89") + ":",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc10_.x = 22;
         _loc10_.y = 145;
         this.addChild(_loc10_);
         this.gainTechValue = new Label("222222y",TextFormatLib.format_0xfff5ce_12px,[FilterLib.glow_0x272727]);
         this.gainTechValue.x = 100;
         this.gainTechValue.y = 145;
         this.addChild(this.gainTechValue);
         _loc11_ = new Label(Globalization.getString("battle.90") + ":",TextFormatLib.format_0xFFB932_12px);
         _loc11_.x = 22;
         _loc11_.y = 170;
         this.addChild(_loc11_);
         this.damageValue = new Label("",TextFormatLib.format_0xfff5ce_12px);
         this.damageValue.x = 100;
         this.damageValue.y = 170;
         this.addChild(this.damageValue);
         this.resultImage = new Bitmap();
         this.resultImage.x = 135;
         this.resultImage.y = 1;
         this.addChild(this.resultImage);
         var _loc12_:UISkin = UIManager.getUISkin("title_bg_2");
         _loc12_.width = 70;
         _loc12_.x = 4;
         _loc12_.y = 200;
         this.addChild(_loc12_);
         var _loc13_:Label = new Label(Globalization.getString("battle.42"),TextFormatLib.format_0xFFB932_12px_songti,[FilterLib.glow_0x272727]);
         _loc13_.x = 5;
         _loc13_.y = 204;
         this.addChild(_loc13_);
         var _loc14_:UISkin = SourceManager.instance.getSkinByName("battle_text_BG");
         _loc14_.width = 320;
         _loc14_.height = 56;
         _loc14_.x = 26;
         _loc14_.y = 228;
         this.addChild(_loc14_);
         if(!this.gainEquip)
         {
            this.gainEquip = new BattleResultGainEquipList();
            this.gainEquip.x = 50;
            this.gainEquip.y = 206;
         }
         if(!this.gainEquip.parent)
         {
            this.addChild(this.gainEquip);
         }
         this.replayeButton = new Button(Globalization.getString("battle.39"));
         this.replayeButton.x = 89;
         this.replayeButton.y = 289;
         this.replayeButton.width = 69;
         this.replayeButton.height = 28;
         this.addChild(this.replayeButton);
         this.quitButton = new Button(Globalization.getString("Globalization.37"));
         this.quitButton.x = 186;
         this.quitButton.y = 289;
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
         this.roundValue.text = param1.round.toString();
         this.gainBellyValue.text = param1.money.toString();
         this.gainWeiWangValue.text = param1.teamPrestige.toString();
         this.gainExperienceValue.text = param1.teamExp.toString();
         this.gainTechValue.text = param1.techPoint.toString();
         this.damageValue.text = param1.guildDefendDamage.toString();
      }
      
      public function setGainEquip(param1:GameResultModel) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(this.gainEquip)
         {
            if(Boolean(param1.equip) && param1.equip.length > 0)
            {
               _loc2_ = int(param1.equip.length);
               _loc3_ = 0;
               while(_loc3_ < _loc2_)
               {
                  this.gainEquip.addItem(param1.equip[_loc3_]);
                  _loc3_++;
               }
            }
         }
      }
   }
}

