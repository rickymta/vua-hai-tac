package game.modules.user.view.HeroInfoBoard.heroInfoPanel.precious
{
   import game.manager.UIManager;
   import game.modules.user.view.HeroInfoBoard.HeroInfoPanelBlockBackSkin;
   import game.modules.user.view.HeroInfoBoard.HeroInfoPanelPropertyAreaSkin;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import util.Globalization;
   
   public final class HeroPreciousBackSkin extends UISprite
   {
      
      public var friendsInfoBackSkin:HeroInfoPanelBlockBackSkin;
      
      public var friendsListBackSkin:HeroInfoPanelBlockBackSkin;
      
      public var bagEquipmentBackSkin:HeroInfoPanelBlockBackSkin;
      
      public var devilAppleBackSkin:UISkin;
      
      public var rebirthBackSkin:HeroInfoPanelBlockBackSkin;
      
      public var friendInfoInnerBackSkin:UISkin;
      
      public var friendinfoInnerLabelSkin1:UISkin;
      
      public var friendinfoInnerLabelSkin3:UISkin;
      
      public var friendinfoInnerLabelSkin2:UISkin;
      
      public var sanweiSkin:HeroInfoPanelPropertyAreaSkin;
      
      public var giftSkin:HeroInfoPanelPropertyAreaSkin;
      
      public var standBackSkin:UISkin;
      
      public var block1:HeroPreciouseBlock;
      
      public var block2:HeroPreciouseBlock;
      
      public var block3:HeroPreciouseBlock;
      
      public function HeroPreciousBackSkin()
      {
         super();
         this.mouseChildren = false;
         this.mouseEnabled = false;
         this.addUI();
      }
      
      private function addUI() : void
      {
         this.friendsInfoBackSkin = new HeroInfoPanelBlockBackSkin();
         this.friendsInfoBackSkin.x = 130;
         this.friendsInfoBackSkin.y = 62;
         this.friendsInfoBackSkin.width = 450;
         this.friendsInfoBackSkin.height = 327;
         this.addChild(this.friendsInfoBackSkin);
         this.friendsInfoBackSkin.tileString = Globalization.getString("hero.1");
         this.friendsListBackSkin = new HeroInfoPanelBlockBackSkin();
         this.friendsListBackSkin.x = 10;
         this.friendsListBackSkin.y = 62;
         this.friendsListBackSkin.width = 115;
         this.friendsListBackSkin.height = 411;
         this.addChild(this.friendsListBackSkin);
         this.friendsListBackSkin.tileString = Globalization.getString("copy.7");
         this.bagEquipmentBackSkin = new HeroInfoPanelBlockBackSkin();
         this.bagEquipmentBackSkin.x = 585;
         this.bagEquipmentBackSkin.y = 62;
         this.bagEquipmentBackSkin.width = 165;
         this.bagEquipmentBackSkin.height = 326;
         this.addChild(this.bagEquipmentBackSkin);
         this.bagEquipmentBackSkin.tileString = Globalization.getString("hero.2");
         this.devilAppleBackSkin = UIManager.getUISkin("group_bg");
         this.devilAppleBackSkin.x = 134;
         this.devilAppleBackSkin.y = 393;
         this.devilAppleBackSkin.width = 233;
         this.devilAppleBackSkin.height = 80;
         this.addChild(this.devilAppleBackSkin);
         this.rebirthBackSkin = new HeroInfoPanelBlockBackSkin();
         this.rebirthBackSkin.x = 373;
         this.rebirthBackSkin.y = 393;
         this.rebirthBackSkin.width = 368;
         this.rebirthBackSkin.height = 80;
         this.rebirthBackSkin.tileString = Globalization.getString("trainHero.21");
         this.addChild(this.rebirthBackSkin);
         this.friendInfoInnerBackSkin = UIManager.getUISkin("pane_normal");
         this.friendInfoInnerBackSkin.x = 299;
         this.friendInfoInnerBackSkin.y = 88;
         this.friendInfoInnerBackSkin.width = 273;
         this.friendInfoInnerBackSkin.height = 293;
         this.addChild(this.friendInfoInnerBackSkin);
         this.friendinfoInnerLabelSkin1 = UIManager.getUISkin("areaBack");
         this.friendinfoInnerLabelSkin1.x = 140;
         this.friendinfoInnerLabelSkin1.y = 114;
         this.friendinfoInnerLabelSkin1.width = 158;
         this.friendinfoInnerLabelSkin1.height = 75;
         this.friendinfoInnerLabelSkin3 = UIManager.getUISkin("areaBack");
         this.friendinfoInnerLabelSkin3.x = 140;
         this.friendinfoInnerLabelSkin3.y = 271;
         this.friendinfoInnerLabelSkin3.width = 158;
         this.friendinfoInnerLabelSkin3.height = 110;
         this.friendinfoInnerLabelSkin2 = UIManager.getUISkin("areaBack");
         this.friendinfoInnerLabelSkin2.x = 140;
         this.friendinfoInnerLabelSkin2.y = 190;
         this.friendinfoInnerLabelSkin2.width = 158;
         this.friendinfoInnerLabelSkin2.height = 80;
         this.sanweiSkin = new HeroInfoPanelPropertyAreaSkin();
         this.sanweiSkin.x = 233;
         this.sanweiSkin.y = 90;
         this.sanweiSkin.width = 65;
         this.sanweiSkin.text = Globalization.getString("hero.3");
         this.giftSkin = new HeroInfoPanelPropertyAreaSkin();
         this.giftSkin.x = 233;
         this.giftSkin.y = 190;
         this.giftSkin.width = 65;
         this.giftSkin.text = Globalization.getString("hero.4");
         this.standBackSkin = UIManager.getUISkin("herofriends_standSkin");
         this.standBackSkin.x = 301;
         this.standBackSkin.y = 87;
         this.addChild(this.standBackSkin);
         this.block1 = new HeroPreciouseBlock(UIManager.getUISkin("bg_hero_red"));
         this.block1.x = 134;
         this.block1.y = 98;
         this.addChild(this.block1);
         this.block1.setSize(165,82);
         this.block1.setTitle(Globalization.getString("hero.5"));
         this.block2 = new HeroPreciouseBlock(UIManager.getUISkin("bg_hero_blue"),TextFormatLib.format_0xB5B5B5_12px);
         this.block2.x = 134;
         this.block2.y = 194;
         this.addChild(this.block2);
         this.block2.setSize(165,82);
         this.block2.setTitle(Globalization.getString("hero.7"));
         this.block3 = new HeroPreciouseBlock(null,TextFormatLib.format_0xFFFFFF_12px_songti);
         this.block3.x = 134;
         this.block3.y = 289;
         this.addChild(this.block3);
         this.block3.setSize(165,94);
         this.block3.setTitle(Globalization.getString("hero.6"));
      }
   }
}

