package application.view.battleInfo.HeroPropertyPanel.property
{
   import game.manager.UIManager;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.employeesList.EmployHeadButton;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.propertyInfo.TipAbleLabel;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.customTooltip.CustomToolTipManager;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public final class KaPaiInfoWindow extends PopUpWindow
   {
      
      public static const NAME:String = "KaPaiInfoWindow";
      
      public var underSkin1:UISkin;
      
      public var underSkin2:UISkin;
      
      public var underSkin3:UISkin;
      
      public var img1:EmployHeadButton;
      
      public var img2:EmployHeadButton;
      
      public var img3:EmployHeadButton;
      
      public var img4:EmployHeadButton;
      
      public var img5:EmployHeadButton;
      
      public var nameOfHero:Label;
      
      public var simpleSkill:Label;
      
      public var rageSkill:Label;
      
      public var strValueTag:Label;
      
      public var AgiValueTag:Label;
      
      public var MagicValueTag:Label;
      
      public var strValue:Label;
      
      public var AgiValue:Label;
      
      public var MagicValue:Label;
      
      public var devilApple1:Slot;
      
      public var devilApple2:Slot;
      
      public var backSkin:UISkin;
      
      private var _teamid:uint;
      
      private var giftLable:Label;
      
      private var giftWugongLable:Label;
      
      private var giftBiGongLable:Label;
      
      private var giftMoGongLable:Label;
      
      private var giftWufangLable:Label;
      
      private var giftBiFangLable:Label;
      
      private var giftMofangLable:Label;
      
      public var giftWugongValue:TipAbleLabel;
      
      public var giftBiGongValue:TipAbleLabel;
      
      public var giftMoGongValue:TipAbleLabel;
      
      public var giftWufangValue:TipAbleLabel;
      
      public var giftBiFangValue:TipAbleLabel;
      
      public var giftMofangValue:TipAbleLabel;
      
      public var icon:Icon;
      
      private var kaPaiCongtroler:KaPaiInfoWindowInnerControler;
      
      public function KaPaiInfoWindow()
      {
         super(300 + 54,417);
         this.addUI();
         this.kaPaiCongtroler = new KaPaiInfoWindowInnerControler();
         this.kaPaiCongtroler.setUI(this);
         this.setTitleImageData(UIManager.getUISkin("battle_card_friend_info").bitmapData);
         this.isLive = false;
      }
      
      private function addUI() : void
      {
         this.backSkin = UIManager.getUISkin("group_bg");
         this.backSkin.x = 10;
         this.backSkin.y = 40;
         this.backSkin.width = 335;
         this.backSkin.height = 360;
         this.addChild(this.backSkin);
         this.underSkin1 = UIManager.getUISkin("text_bg_2");
         this.underSkin1.x = 26;
         this.underSkin1.y = 44;
         this.underSkin1.width = 285 + 15;
         this.underSkin1.height = 63;
         this.addChild(this.underSkin1);
         this.underSkin2 = UIManager.getUISkin("black_bg3");
         this.underSkin2.x = 194;
         this.underSkin2.y = 140;
         this.underSkin2.width = 142;
         this.underSkin2.height = 133;
         this.addChild(this.underSkin2);
         this.underSkin3 = UIManager.getUISkin("black_bg3");
         this.underSkin3.x = 19;
         this.underSkin3.y = 320;
         this.underSkin3.width = 315;
         this.underSkin3.height = 70;
         this.addChild(this.underSkin3);
         this.img1 = new EmployHeadButton();
         this.img1.x = 23 + 5;
         this.img1.y = 48;
         CustomToolTipManager.instance.remove(this.img1);
         this.addChild(this.img1);
         this.img2 = new EmployHeadButton();
         this.img2.x = 75 + 10 + 5;
         this.img2.y = 48;
         CustomToolTipManager.instance.remove(this.img2);
         this.addChild(this.img2);
         this.img3 = new EmployHeadButton();
         this.img3.x = 127 + 20 + 5;
         this.img3.y = 48;
         CustomToolTipManager.instance.remove(this.img3);
         this.addChild(this.img3);
         this.img4 = new EmployHeadButton();
         this.img4.x = 179 + 30 + 5;
         this.img4.y = 48;
         CustomToolTipManager.instance.remove(this.img4);
         this.addChild(this.img4);
         this.img5 = new EmployHeadButton();
         this.img5.x = 231 + 40 + 5;
         this.img5.y = 48;
         CustomToolTipManager.instance.remove(this.img5);
         this.addChild(this.img5);
         this.icon = new Icon();
         this.icon.x = 23 + 5;
         this.icon.y = 111;
         this.addChild(this.icon);
         this.nameOfHero = new Label("巴别时代好好",TextFormatLib.format_0xfff5ce_12px_songti_center,[FilterLib.glow_0x272727]);
         this.nameOfHero.x = 66;
         this.nameOfHero.y = 268;
         this.nameOfHero.width = 126;
         this.addChild(this.nameOfHero);
         this.strValueTag = new Label(Globalization.getString("cardFormation.6"),TextFormatLib.format_0xff4c3e_12px,[FilterLib.glow_0x272727]);
         this.strValueTag.x = 45 - 10 + 3;
         this.strValueTag.y = 290;
         this.addChild(this.strValueTag);
         this.strValue = new Label("999",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.strValue.x = this.strValueTag.x + 20;
         this.strValue.y = 290;
         this.addChild(this.strValue);
         this.AgiValueTag = new Label(Globalization.getString("cardFormation.8"),TextFormatLib.format_0x32c8ff_12px,[FilterLib.glow_0x272727]);
         this.AgiValueTag.x = 95 - 10 + 2;
         this.AgiValueTag.y = 290;
         this.addChild(this.AgiValueTag);
         this.AgiValue = new Label("999",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.AgiValue.x = this.AgiValueTag.x + 20;
         this.AgiValue.y = 290;
         this.addChild(this.AgiValue);
         this.MagicValueTag = new Label(Globalization.getString("cardFormation.7"),TextFormatLib.format_0x67ff32_12px,[FilterLib.glow_0x272727]);
         this.MagicValueTag.x = 145 - 10 + 3;
         this.MagicValueTag.y = 290;
         this.addChild(this.MagicValueTag);
         this.MagicValue = new Label("999",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.MagicValue.x = this.MagicValueTag.x + 20;
         this.MagicValue.y = 290;
         this.addChild(this.MagicValue);
         this.simpleSkill = new Label("巴别时代好好",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.simpleSkill.x = 155 + 55;
         this.simpleSkill.y = 157;
         this.addChild(this.simpleSkill);
         this.rageSkill = new Label("巴别时代好好",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.rageSkill.x = 155 + 55;
         this.rageSkill.y = 177;
         this.addChild(this.rageSkill);
         this.devilApple1 = new Slot();
         this.devilApple1.x = 155 + 55;
         this.devilApple1.y = 165 + 50;
         this.addChild(this.devilApple1);
         this.devilApple2 = new Slot();
         this.devilApple2.x = 155 + 60 + 55;
         this.devilApple2.y = 165 + 50;
         this.devilApple2.visible = false;
         this.addChild(this.devilApple2);
         this.giftLable = new Label(Globalization.getString("trainHero.10"),TextFormatLib.format_0xFFF5CE_14px_s);
         this.giftLable.x = 28 + 10;
         this.giftLable.y = 320 + 5;
         this.addChild(this.giftLable);
         this.giftWugongLable = new Label(Globalization.getString("infoMc.44"),TextFormatLib.format_0xFFB932_12px_songti);
         this.giftWugongLable.x = 28 + 10;
         this.giftWugongLable.y = 345;
         this.addChild(this.giftWugongLable);
         this.giftBiGongLable = new Label(Globalization.getString("infoMc.45"),TextFormatLib.format_0xFFB932_12px_songti);
         this.giftBiGongLable.x = 131 + 10;
         this.giftBiGongLable.y = 345;
         this.addChild(this.giftBiGongLable);
         this.giftMoGongLable = new Label(Globalization.getString("infoMc.46"),TextFormatLib.format_0xFFB932_12px_songti);
         this.giftMoGongLable.x = 234 + 10;
         this.giftMoGongLable.y = 345;
         this.addChild(this.giftMoGongLable);
         this.giftWufangLable = new Label(Globalization.getString("infoMc.47"),TextFormatLib.format_0xFFB932_12px_songti);
         this.giftWufangLable.x = 28 + 10;
         this.giftWufangLable.y = 365;
         this.addChild(this.giftWufangLable);
         this.giftBiFangLable = new Label(Globalization.getString("infoMc.48"),TextFormatLib.format_0xFFB932_12px_songti);
         this.giftBiFangLable.x = 131 + 10;
         this.giftBiFangLable.y = 365;
         this.addChild(this.giftBiFangLable);
         this.giftMofangLable = new Label(Globalization.getString("infoMc.49"),TextFormatLib.format_0xFFB932_12px_songti);
         this.giftMofangLable.x = 234 + 10;
         this.giftMofangLable.y = 365;
         this.addChild(this.giftMofangLable);
         this.giftWugongValue = new TipAbleLabel("2");
         this.giftWugongValue.x = 28 + 10 + 35;
         this.giftWugongValue.y = 345;
         this.addChild(this.giftWugongValue);
         this.giftBiGongValue = new TipAbleLabel("2");
         this.giftBiGongValue.x = 131 + 10 + 35;
         this.giftBiGongValue.y = 345;
         this.addChild(this.giftBiGongValue);
         this.giftMoGongValue = new TipAbleLabel("2");
         this.giftMoGongValue.x = 234 + 10 + 35;
         this.giftMoGongValue.y = 345;
         this.addChild(this.giftMoGongValue);
         this.giftWufangValue = new TipAbleLabel("2");
         this.giftWufangValue.x = 28 + 10 + 35;
         this.giftWufangValue.y = 365;
         this.addChild(this.giftWufangValue);
         this.giftBiFangValue = new TipAbleLabel("2");
         this.giftBiFangValue.x = 131 + 10 + 35;
         this.giftBiFangValue.y = 365;
         this.addChild(this.giftBiFangValue);
         this.giftMofangValue = new TipAbleLabel("2");
         this.giftMofangValue.x = 234 + 10 + 35;
         this.giftMofangValue.y = 365;
         this.addChild(this.giftMofangValue);
         this.giftWugongValue.value = "2.11";
         this.giftWugongValue.text = "SSPlus";
         this.giftBiGongValue.value = "2.11";
         this.giftBiGongValue.text = "SSPlus";
         this.giftMoGongValue.value = "2.11";
         this.giftMoGongValue.text = "SSPlus";
         this.giftWufangValue.value = "2.11";
         this.giftWufangValue.text = "SSPlus";
         this.giftBiFangValue.value = "2.11";
         this.giftBiFangValue.text = "SSPlus";
         this.giftMofangValue.value = "2.11";
         this.giftMofangValue.text = "SSPlus";
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         if(param1 is Array)
         {
            this.kaPaiCongtroler.refresh(param1 as Array);
         }
      }
   }
}

