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
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import mmo.ui.control.window.ScaleWindow;
   import model.GameResultModel;
   import mx.utils.StringUtil;
   import sourceManager.SourceManager;
   import util.Globalization;
   
   public class TuiJinCheng extends ScaleWindow
   {
      
      public var labelSkin:UISkin;
      
      public var replayeButton:Button;
      
      public var quitButton:Button;
      
      public var roundLabel:Label;
      
      public var roundValue:Label;
      
      public var info:Label;
      
      public var getBellyLabel:Label;
      
      public var getBellyValue:Label;
      
      public var getBellySkin:UISkin;
      
      public var getBellyIcon:UISkin;
      
      public var getExpLabel:Label;
      
      public var getExpValue:Label;
      
      public var getExpSkin:UISkin;
      
      public var getExpIcon:UISkin;
      
      public var getElementStoneLabel:Label;
      
      public var getElementStoneValue:Label;
      
      public var getElementStoneSkin:UISkin;
      
      public var getElementStoneIcon:UISkin;
      
      public var getEnergyStoneLabel:Label;
      
      public var getEnergyStoneValue:Label;
      
      public var getEnergyStoneSkin:UISkin;
      
      public var getEnergyStoneIcon:UISkin;
      
      public var getDevilSonLabel:Label;
      
      public var getDevilSonValue:Label;
      
      public var getDevilSonSkin:UISkin;
      
      public var getDevilSonIcon:UISkin;
      
      public var getItem1:Slot;
      
      public var getItem2:Slot;
      
      public var getItemBackSkin:UISkin;
      
      public var resultImage:Bitmap;
      
      public var scoreLevel:BattleResultScoreAnimation;
      
      public function TuiJinCheng()
      {
         var _loc1_:UISkin = UIManager.getUISkin("win_blank");
         super(_loc1_);
         this.setSize(365,267 + 63 + 25);
         this.isLive = false;
         this.addUI();
      }
      
      private function addUI() : void
      {
         if(!this.scoreLevel)
         {
            this.scoreLevel = new BattleResultScoreAnimation();
            this.scoreLevel.x = 220;
            this.scoreLevel.y = 109 + 35;
            this.addChild(this.scoreLevel);
         }
         this.labelSkin = UIManager.getUISkin("areaBack");
         this.labelSkin.x = 8;
         this.labelSkin.y = 55 - 15;
         this.labelSkin.width = 344;
         this.labelSkin.height = 47;
         this.addChild(this.labelSkin);
         this.getBellySkin = UIManager.getUISkin("areaBack");
         this.getBellySkin.x = 8;
         this.getBellySkin.y = 145 - 10 - 30;
         this.getBellySkin.width = 182;
         this.getBellySkin.height = 21;
         this.addChild(this.getBellySkin);
         this.getExpSkin = UIManager.getUISkin("areaBack");
         this.getExpSkin.x = 8;
         this.getExpSkin.y = 170 - 10 - 30;
         this.getExpSkin.width = 182;
         this.getExpSkin.height = 21;
         this.addChild(this.getExpSkin);
         this.getElementStoneSkin = UIManager.getUISkin("areaBack");
         this.getElementStoneSkin.x = 8;
         this.getElementStoneSkin.y = 195 - 10 - 30;
         this.getElementStoneSkin.width = 182;
         this.getElementStoneSkin.height = 21;
         this.addChild(this.getElementStoneSkin);
         this.getEnergyStoneSkin = UIManager.getUISkin("areaBack");
         this.getEnergyStoneSkin.x = 8;
         this.getEnergyStoneSkin.y = 220 - 10 - 30;
         this.getEnergyStoneSkin.width = 182;
         this.getEnergyStoneSkin.height = 21;
         this.addChild(this.getEnergyStoneSkin);
         this.getDevilSonSkin = UIManager.getUISkin("areaBack");
         this.getDevilSonSkin.x = 8;
         this.getDevilSonSkin.y = 245 - 10 - 30;
         this.getDevilSonSkin.width = 182;
         this.getDevilSonSkin.height = 21;
         this.addChild(this.getDevilSonSkin);
         this.getItemBackSkin = UIManager.getUISkin("areaBack");
         this.getItemBackSkin.x = 8;
         this.getItemBackSkin.y = 270 - 10 - 30 + 10;
         this.getItemBackSkin.width = 182;
         this.getItemBackSkin.height = 59;
         this.addChild(this.getItemBackSkin);
         this.replayeButton = new Button(Globalization.getString("battle.39"));
         this.replayeButton.x = 89;
         this.replayeButton.y = 252 + 5 + 50;
         this.replayeButton.width = 69;
         this.replayeButton.height = 28;
         this.addChild(this.replayeButton);
         this.quitButton = new Button(Globalization.getString("Globalization.37"));
         this.quitButton.x = 189;
         this.quitButton.y = 252 + 5 + 50;
         this.quitButton.width = 69;
         this.quitButton.height = 28;
         this.addChild(this.quitButton);
         if(SourceManager.record)
         {
            this.quitButton.enabled = false;
         }
         this.roundLabel = new Label(Globalization.getString("battle.46") + ":",TextFormatLib.format_0xFFB932_12px);
         this.roundLabel.x = 262;
         this.roundLabel.y = 20;
         this.addChild(this.roundLabel);
         this.info = new Label(" ",TextFormatLib.format_0x00a8ff_12px_center,[FilterLib.glow_0x272727],false);
         this.info.x = 30;
         this.info.y = 71 - 20;
         this.addChild(this.info);
         this.info.width = this.width;
         this.info.htmlText = StringUtil.substitute(Globalization.getString("battle.66"),"xxxx","xxxxx");
         this.info.x = (this.width - this.info.getBounds(this).width) / 2;
         this.roundValue = new Label("9",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.roundValue.x = 307;
         this.roundValue.y = 20;
         this.addChild(this.roundValue);
         this.getBellyLabel = new Label(Globalization.getString("copy.69"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.getBellyLabel.x = 22 + 20;
         this.getBellyLabel.y = 145 - 10 - 30;
         this.addChild(this.getBellyLabel);
         this.getBellyValue = new Label("100000",TextFormatLib.format_0xfff5ce_12px,[FilterLib.glow_0x272727]);
         this.getBellyValue.x = 100;
         this.getBellyValue.y = 145 - 10 - 30;
         this.addChild(this.getBellyValue);
         this.getBellyIcon = UIManager.getUISkin("belly");
         this.getBellyIcon.x = 22;
         this.getBellyIcon.y = 145 - 10 + 2 - 30;
         this.addChild(this.getBellyIcon);
         this.getExpLabel = new Label(Globalization.getString("copy.68"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.getExpLabel.x = 22 + 20;
         this.getExpLabel.y = 170 - 10 - 30;
         this.addChild(this.getExpLabel);
         this.getExpValue = new Label("222222",TextFormatLib.format_0xfff5ce_12px,[FilterLib.glow_0x272727]);
         this.getExpValue.x = 100;
         this.getExpValue.y = 170 - 10 - 30;
         this.addChild(this.getExpValue);
         this.getExpIcon = UIManager.getUISkin("experence");
         this.getExpIcon.x = 22;
         this.getExpIcon.y = 170 - 10 + 2 - 30;
         this.addChild(this.getExpIcon);
         this.getElementStoneLabel = new Label(Globalization.getString("towerfight.24"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.getElementStoneLabel.x = 22 + 20;
         this.getElementStoneLabel.y = 195 - 10 - 30;
         this.addChild(this.getElementStoneLabel);
         this.getElementStoneIcon = UIManager.getUISkin("elementStone");
         this.getElementStoneIcon.x = 22;
         this.getElementStoneIcon.y = 195 - 10 - 30;
         this.addChild(this.getElementStoneIcon);
         this.getElementStoneValue = new Label("222222",TextFormatLib.format_0xfff5ce_12px,[FilterLib.glow_0x272727]);
         this.getElementStoneValue.x = 100;
         this.getElementStoneValue.y = 195 - 10 - 30;
         this.addChild(this.getElementStoneValue);
         this.getEnergyStoneLabel = new Label(Globalization.getString("towerfight.25"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.getEnergyStoneLabel.x = 22 + 20;
         this.getEnergyStoneLabel.y = 220 - 10 - 30;
         this.addChild(this.getEnergyStoneLabel);
         this.getEnergyStoneValue = new Label("222222",TextFormatLib.format_0xfff5ce_12px,[FilterLib.glow_0x272727]);
         this.getEnergyStoneValue.x = 100;
         this.getEnergyStoneValue.y = 220 - 10 - 30;
         this.addChild(this.getEnergyStoneValue);
         this.getEnergyStoneIcon = UIManager.getUISkin("energy");
         this.getEnergyStoneIcon.x = 22;
         this.getEnergyStoneIcon.y = 220 - 10 - 30;
         this.addChild(this.getEnergyStoneIcon);
         this.getDevilSonLabel = new Label(Globalization.getString("finestrength.19"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.getDevilSonLabel.x = 22 + 20;
         this.getDevilSonLabel.y = 245 - 10 - 30;
         this.addChild(this.getDevilSonLabel);
         this.getDevilSonValue = new Label("222222",TextFormatLib.format_0xfff5ce_12px,[FilterLib.glow_0x272727]);
         this.getDevilSonValue.x = 100;
         this.getDevilSonValue.y = 245 - 10 - 30;
         this.addChild(this.getDevilSonValue);
         this.getDevilSonIcon = UIManager.getUISkin("devilson");
         this.getDevilSonIcon.x = 22;
         this.getDevilSonIcon.y = 245 - 10 - 30;
         this.addChild(this.getDevilSonIcon);
         this.getItem1 = new Slot();
         this.getItem1.x = 28;
         this.getItem1.y = 270 - 30 + 5;
         this.addChild(this.getItem1);
         this.getItem2 = new Slot();
         this.getItem2.x = this.getItem1.x + this.getItem1.width + 30;
         this.getItem2.y = 270 - 30 + 5;
         this.addChild(this.getItem2);
         this.resultImage = new Bitmap();
         this.resultImage.x = 135;
         this.resultImage.y = 1;
         this.addChild(this.resultImage);
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         this.scoreLevel.show(null);
      }
      
      public function setResultData(param1:GameResultModel, param2:int) : void
      {
         var _loc4_:SlotItem = null;
         this.resultImage.bitmapData = SourceManager.instance.getGameResultBitmap(param1.appraisal.toLowerCase());
         this.resultImage.y = -this.resultImage.height / 2 + 5;
         this.roundValue.text = param1.round.toString();
         this.getBellyValue.text = param1.money.toString();
         this.getExpValue.text = param1.teamExp.toString();
         this.getElementStoneValue.text = param1.getElementStone.toString();
         this.getEnergyStoneValue.text = param1.getEnergyStone.toString();
         this.getDevilSonValue.text = param1.devilSonValue.toString();
         if(param2 == 0 || param2 == -1)
         {
            this.info.htmlText = StringUtil.substitute(Globalization.getString("battle.67"),param1.team1Name,param1.team2Name);
         }
         else
         {
            this.info.htmlText = StringUtil.substitute(Globalization.getString("battle.66"),param1.team1Name,param1.team2Name);
         }
         var _loc3_:Array = param1.equip;
         if(Boolean(_loc3_) && _loc3_.length > 0)
         {
            if(_loc3_[0])
            {
               _loc4_ = new SlotItem();
               _loc4_.item = _loc3_[0];
               this.getItem1.setItem(_loc4_,false,false,false);
            }
            if(_loc3_[1])
            {
               _loc4_ = new SlotItem();
               _loc4_.item = _loc3_[1];
               this.getItem2.setItem(_loc4_,false,false,false);
            }
         }
      }
   }
}

