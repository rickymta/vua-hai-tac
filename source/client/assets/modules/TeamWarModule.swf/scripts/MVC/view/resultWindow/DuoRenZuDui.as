package MVC.view.resultWindow
{
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.window.ScaleWindow;
   import util.Globalization;
   
   public class DuoRenZuDui extends ScaleWindow
   {
      
      public var clickButtonQuit:Boolean;
      
      public var labelSkin:UISkin;
      
      public var attackerLostSkin:UISkin;
      
      public var defenderLostSkin:UISkin;
      
      public var itemSlotSkin:UISkin;
      
      public var attackerNameValue:Label;
      
      public var underAttackerNameValue:Label;
      
      public var attacktip:Label;
      
      public var replayeButton:Button;
      
      public var quitButton:Button;
      
      public var resultValue:Label;
      
      public var attackerGainPrestigeLabel:Label;
      
      public var attackerGainPrestige:Label;
      
      public var gainExperienceLabel:Label;
      
      public var gainExperienceValue:Label;
      
      public var item1:Slot;
      
      public var item2:Slot;
      
      public var item3:Slot;
      
      public var item4:Slot;
      
      public var gainTipLabel:Label;
      
      public var resultImage:Bitmap;
      
      public var resultMC:MovieClip;
      
      private var itemBackSkin:UISkin;
      
      public var arrowLeft:ImgButton;
      
      public var arrowRight:ImgButton;
      
      public var itemSlotArr:Array = [];
      
      public function DuoRenZuDui()
      {
         var _loc1_:UISkin = UIManager.getUISkin("win_blank");
         super(_loc1_);
         this.setSize(365,300);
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
         this.attackerNameValue = new Label("xx",TextFormatLib.format_0x00a8ff_12px_center,[FilterLib.glow_0x272727],false);
         this.attackerNameValue.width = 110;
         this.attackerNameValue.x = 28;
         this.attackerNameValue.y = 68;
         this.addChild(this.attackerNameValue);
         this.underAttackerNameValue = new Label("xx",TextFormatLib.format_0x00a8ff_12px_center,[FilterLib.glow_0x272727],false);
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
         this.replayeButton.y = 265;
         this.replayeButton.width = 69;
         this.replayeButton.height = 28;
         this.addChild(this.replayeButton);
         this.quitButton = new Button(Globalization.getString("Globalization.300"));
         this.quitButton.x = 186;
         this.quitButton.y = 265;
         this.quitButton.width = 69;
         this.quitButton.height = 28;
         this.addChild(this.quitButton);
         this.resultValue = new Label(Globalization.getString("battle.14"),TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.resultValue.x = 268;
         this.resultValue.y = 68;
         this.addChild(this.resultValue);
         this.attackerGainPrestigeLabel = new Label(Globalization.getString("battle.41") + " :",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.attackerGainPrestigeLabel.x = 26;
         this.attackerGainPrestigeLabel.y = 148;
         this.addChild(this.attackerGainPrestigeLabel);
         this.attackerGainPrestige = new Label("100000w",TextFormatLib.format_0xfff5ce_12px,[FilterLib.glow_0x272727]);
         this.attackerGainPrestige.x = 101;
         this.attackerGainPrestige.y = 150;
         this.addChild(this.attackerGainPrestige);
         this.gainExperienceLabel = new Label(Globalization.getString("battle.38") + ":",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.gainExperienceLabel.x = 28;
         this.gainExperienceLabel.y = 122;
         this.addChild(this.gainExperienceLabel);
         this.gainExperienceValue = new Label("222222y",TextFormatLib.format_0xfff5ce_12px,[FilterLib.glow_0x272727]);
         this.gainExperienceValue.x = 101;
         this.gainExperienceValue.y = 121;
         this.addChild(this.gainExperienceValue);
         addChild(this.itemBackSkin = UIManager.getUISkin("title_bg_2"));
         this.itemBackSkin.width = 70;
         this.itemBackSkin.height = 20;
         this.itemSlotSkin = UIManager.getUISkin("areaBack");
         this.itemSlotSkin.width = 220;
         this.itemSlotSkin.height = 53;
         this.addChild(this.itemSlotSkin);
         this.arrowLeft = new ImgButton(UIManager.getMultiUISkin("prizeLeftArrow"));
         this.arrowLeft.x = 10;
         this.arrowLeft.y = 208;
         this.addChild(this.arrowLeft);
         this.item1 = new Slot();
         this.item1.x = 30;
         this.item1.y = 210;
         this.addChild(this.item1);
         this.itemSlotArr.push(this.item1);
         this.item2 = new Slot();
         this.item2.x = this.item1.x + 60;
         this.item2.y = this.item1.y;
         this.addChild(this.item2);
         this.itemSlotArr.push(this.item2);
         this.item3 = new Slot();
         this.item3.x = this.item2.x + 60;
         this.item3.y = this.item1.y;
         this.addChild(this.item3);
         this.itemSlotArr.push(this.item3);
         this.item4 = new Slot();
         this.item4.x = this.item3.x + 60;
         this.item4.y = this.item1.y;
         this.addChild(this.item4);
         this.itemSlotArr.push(this.item4);
         this.arrowRight = new ImgButton(UIManager.getMultiUISkin("prizeRightArrow"));
         this.arrowRight.x = this.item4.x + 55;
         this.arrowRight.y = 208;
         this.addChild(this.arrowRight);
         this.gainTipLabel = new Label(Globalization.getString("battle.42") + ":",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.gainTipLabel.x = this.item1.x;
         this.gainTipLabel.y = this.item1.y - 30;
         this.addChild(this.gainTipLabel);
         this.itemSlotSkin.x = this.item1.x - 10;
         this.itemSlotSkin.y = this.item1.y - 3;
         this.itemBackSkin.x = this.gainTipLabel.x - 2;
         this.itemBackSkin.y = this.gainTipLabel.y - 2;
         this.resultImage = new Bitmap();
         this.resultImage.x = 75;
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
      
      override public function close() : void
      {
         super.close();
      }
   }
}

