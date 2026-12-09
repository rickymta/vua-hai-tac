package application.view.battleResult.window
{
   import application.view.battleResult.BattleResultScoreAnimation;
   import battleConfig.BattleConfiger;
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
   
   public class KaPaiZhanDou extends ScaleWindow
   {
      
      public var labelSkin:UISkin;
      
      public var replayeButton:Button;
      
      public var quitButton:Button;
      
      public var roundLabel:Label;
      
      public var roundValue:Label;
      
      public var info:Label;
      
      public var getInfoLabel:Label;
      
      public var getInfoValue:Label;
      
      public var getInfoSkin:UISkin;
      
      public var resultImage:Bitmap;
      
      public var scoreLevel:BattleResultScoreAnimation;
      
      public function KaPaiZhanDou()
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
            this.scoreLevel.x = 220 + 13;
            this.scoreLevel.y = 109 + 15;
            this.addChild(this.scoreLevel);
         }
         this.labelSkin = UIManager.getUISkin("areaBack");
         this.labelSkin.x = 8;
         this.labelSkin.y = 55;
         this.labelSkin.width = 344;
         this.labelSkin.height = 47;
         this.addChild(this.labelSkin);
         this.getInfoSkin = UIManager.getUISkin("areaBack");
         this.getInfoSkin.x = 33;
         this.getInfoSkin.y = 145 - 10 + 30;
         this.getInfoSkin.width = 130;
         this.getInfoSkin.height = 21;
         this.addChild(this.getInfoSkin);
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
         this.info = new Label(" ",TextFormatLib.format_0x00a8ff_12px_center,[FilterLib.glow_0x272727],false);
         this.info.x = 40 + 30;
         this.info.y = 71;
         this.info.width = 220;
         this.addChild(this.info);
         this.info.htmlText = StringUtil.substitute(Globalization.getString("battle.67"),"xxx","xxx");
         this.info.x = (this.width - this.info.width) / 2;
         this.roundValue = new Label("9",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.roundValue.x = 307;
         this.roundValue.y = 20;
         this.addChild(this.roundValue);
         this.getInfoLabel = new Label(Globalization.getString("battle.71"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.getInfoLabel.x = 22 + 16;
         this.getInfoLabel.y = 145 + 20;
         this.addChild(this.getInfoLabel);
         this.getInfoValue = new Label("100000",TextFormatLib.format_0xfff5ce_12px,[FilterLib.glow_0x272727]);
         this.getInfoValue.x = 105 + 25;
         this.getInfoValue.y = 145 + 20;
         this.addChild(this.getInfoValue);
         this.resultImage = new Bitmap();
         this.resultImage.x = 135 + 60 - 80;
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
         this.resultImage.bitmapData = SourceManager.instance.getGameResultBitmap(param1.appraisal.toLowerCase());
         this.resultImage.y = -this.resultImage.height / 2 + 5;
         this.roundValue.text = param1.round.toString();
         if(param2 == 0 || param2 == -1)
         {
            this.info.htmlText = StringUtil.substitute(Globalization.getString("battle.67"),BattleConfiger.getInstance().battlePara.selfLeaderName,BattleConfiger.getInstance().battlePara.armyLeaderName);
         }
         else
         {
            this.info.htmlText = StringUtil.substitute(Globalization.getString("battle.66"),BattleConfiger.getInstance().battlePara.selfLeaderName,BattleConfiger.getInstance().battlePara.armyLeaderName);
         }
         this.getInfoValue.text = param1.getChouMa.toString();
      }
   }
}

