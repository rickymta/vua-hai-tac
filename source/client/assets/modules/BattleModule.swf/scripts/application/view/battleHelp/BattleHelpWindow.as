package application.view.battleHelp
{
   import application.view.components.BattleGameHelpIcon;
   import flash.display.Bitmap;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public final class BattleHelpWindow extends PopUpWindow
   {
      
      public static const NAME:String = "BattleHelpWindow";
      
      private var w:uint = 549;
      
      private var h:uint = 300;
      
      public var backSkin:UISkin;
      
      public var equipIcon:BattleGameHelpIcon;
      
      public var tecIcon:BattleGameHelpIcon;
      
      public var petIcon:BattleGameHelpIcon;
      
      public var gemIcon:BattleGameHelpIcon;
      
      public var battleIcon:BattleGameHelpIcon;
      
      public var skinOfBack1:UISkin;
      
      public var speaker:Label;
      
      public var speakContent:Label;
      
      public var closeButton:Button;
      
      public var upEquip:Button;
      
      public var upTec:Button;
      
      public var upPet:Button;
      
      public var girl:Bitmap;
      
      private var innerControler:BattleHelpWindowInnerControler;
      
      public function BattleHelpWindow()
      {
         super(this.w,this.h);
         this.addUI();
         this.innerControler = new BattleHelpWindowInnerControler();
         this.innerControler.ui = this;
         this.innerControler.start();
         this.isLive = false;
      }
      
      private function addUI() : void
      {
         this.setTitleImageData(UIManager.getUISkin("battle_help").bitmapData);
         this.backSkin = UIManager.getUISkin("battleHelpBack");
         this.backSkin.x = 9;
         this.backSkin.y = 36;
         this.addChild(this.backSkin);
         this.equipIcon = new BattleGameHelpIcon();
         this.equipIcon.x = 142;
         this.equipIcon.y = 152;
         this.addChild(this.equipIcon);
         this.equipIcon.show("strengthBackIcon");
         this.tecIcon = new BattleGameHelpIcon();
         this.tecIcon.x = 215;
         this.tecIcon.y = 152;
         this.addChild(this.tecIcon);
         this.tecIcon.show("tecBackIcon");
         this.petIcon = new BattleGameHelpIcon();
         this.petIcon.x = 291;
         this.petIcon.y = 152;
         this.addChild(this.petIcon);
         this.petIcon.show("pteBackIcon");
         this.gemIcon = new BattleGameHelpIcon();
         this.gemIcon.x = 365;
         this.gemIcon.y = 152;
         this.addChild(this.gemIcon);
         this.gemIcon.show("gemBackIcon");
         this.battleIcon = new BattleGameHelpIcon();
         this.battleIcon.x = 441;
         this.battleIcon.y = 152;
         this.addChild(this.battleIcon);
         this.battleIcon.show("battleBackIcon");
         this.skinOfBack1 = UIManager.getUISkin("pane_normal");
         this.skinOfBack1.x = 142;
         this.skinOfBack1.y = 48;
         this.skinOfBack1.width = 388;
         this.skinOfBack1.height = 93;
         this.addChild(this.skinOfBack1);
         this.girl = UIManager.getUISkin("battleHelpGirl");
         this.girl.x = -46;
         this.girl.y = 5 + 36;
         this.addChild(this.girl);
         this.speaker = new Label(Globalization.getString("battle.1") + ":",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.speaker.x = 146;
         this.speaker.y = 52;
         this.addChild(this.speaker);
         this.speakContent = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727],false);
         this.speakContent.width = 350;
         this.speakContent.height = 52;
         this.speakContent.multiline = true;
         this.speakContent.wordWrap = true;
         this.speakContent.x = 172;
         this.speakContent.y = 69;
         this.addChild(this.speakContent);
         this.speakContent.text = "";
         this.closeButton = new Button(Globalization.getString("battle.2"),null,120,UIManager.getMultiUISkin("btn_normal"));
         this.closeButton.x = 229;
         this.closeButton.y = 256;
         this.closeButton.width = 75;
         this.closeButton.height = 30;
         this.addChild(this.closeButton);
         this.upEquip = new Button(Globalization.getString("Strengthen.44"),null,120,UIManager.getMultiUISkin("button_big"));
         this.upEquip.x = 136;
         this.upEquip.y = 208;
         this.upEquip.width = 60;
         this.upEquip.height = 30;
         this.addChild(this.upEquip);
         this.upTec = new Button(Globalization.getString("battle.3"),null,120,UIManager.getMultiUISkin("button_big"));
         this.upTec.x = 211;
         this.upTec.y = 208;
         this.upTec.width = 60;
         this.upTec.height = 30;
         this.addChild(this.upTec);
         this.upPet = new Button(Globalization.getString("battle.4"),null,120,UIManager.getMultiUISkin("button_big"));
         this.upPet.x = 286;
         this.upPet.y = 208;
         this.upPet.width = 60;
         this.upPet.height = 30;
         this.addChild(this.upPet);
      }
   }
}

