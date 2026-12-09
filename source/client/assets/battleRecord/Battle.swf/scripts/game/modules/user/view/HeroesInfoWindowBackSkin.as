package game.modules.user.view
{
   import game.manager.UIManager;
   import game.modules.user.view.HeroInfoBoard.HeroInfoPanelBlockBackSkin;
   import game.modules.user.view.HeroInfoBoard.HeroInfoPanelPropertyAreaSkin;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import util.Globalization;
   
   public class HeroesInfoWindowBackSkin extends UISprite
   {
      
      public var friendsInfoBackSkin:HeroInfoPanelBlockBackSkin;
      
      public var friendsListBackSkin:HeroInfoPanelBlockBackSkin;
      
      public var bagEquipmentBackSkin:HeroInfoPanelBlockBackSkin;
      
      public var devilAppleBackSkin:HeroInfoPanelBlockBackSkin;
      
      public var rebirthBackSkin:HeroInfoPanelBlockBackSkin;
      
      public var friendInfoInnerBackSkin:UISkin;
      
      public var friendinfoInnerLabelSkin1:UISkin;
      
      public var friendinfoInnerLabelSkin3:UISkin;
      
      public var friendinfoInnerLabelSkin2:UISkin;
      
      public var sanweiSkin:HeroInfoPanelPropertyAreaSkin;
      
      public var giftSkin:HeroInfoPanelPropertyAreaSkin;
      
      public var standBackSkin:UISkin;
      
      public function HeroesInfoWindowBackSkin()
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
         this.friendsInfoBackSkin.tileString = Globalization.getString("trainHero.5");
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
         this.bagEquipmentBackSkin.tileString = Globalization.getString("hero.10");
         this.devilAppleBackSkin = new HeroInfoPanelBlockBackSkin();
         this.devilAppleBackSkin.x = 134;
         this.devilAppleBackSkin.y = 393;
         this.devilAppleBackSkin.width = 233;
         this.devilAppleBackSkin.height = 80;
         this.addChild(this.devilAppleBackSkin);
         this.devilAppleBackSkin.tileString = Globalization.getString("hero.11");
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
         this.friendinfoInnerLabelSkin1.height = 55;
         this.addChild(this.friendinfoInnerLabelSkin1);
         this.friendinfoInnerLabelSkin3 = UIManager.getUISkin("areaBack");
         this.friendinfoInnerLabelSkin3.x = 140;
         this.friendinfoInnerLabelSkin3.y = 243;
         this.friendinfoInnerLabelSkin3.width = 158;
         this.friendinfoInnerLabelSkin3.height = 99;
         this.addChild(this.friendinfoInnerLabelSkin3);
         this.friendinfoInnerLabelSkin2 = UIManager.getUISkin("areaBack");
         this.friendinfoInnerLabelSkin2.x = 140;
         this.friendinfoInnerLabelSkin2.y = 194;
         this.friendinfoInnerLabelSkin2.width = 158;
         this.friendinfoInnerLabelSkin2.height = 53;
         this.addChild(this.friendinfoInnerLabelSkin2);
         this.sanweiSkin = new HeroInfoPanelPropertyAreaSkin();
         this.sanweiSkin.x = 233;
         this.sanweiSkin.y = 90;
         this.sanweiSkin.width = 65;
         this.sanweiSkin.text = Globalization.getString("trainHero.6");
         this.addChild(this.sanweiSkin);
         this.giftSkin = new HeroInfoPanelPropertyAreaSkin();
         this.giftSkin.x = 233;
         this.giftSkin.y = 169;
         this.giftSkin.width = 65;
         this.giftSkin.text = Globalization.getString("heroProperty.1");
         this.addChild(this.giftSkin);
         this.standBackSkin = UIManager.getUISkin("herofriends_standSkin");
         this.standBackSkin.x = 301;
         this.standBackSkin.y = 87;
         this.addChild(this.standBackSkin);
      }
   }
}

