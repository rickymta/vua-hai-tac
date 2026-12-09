package game.modules.user.view.HeroInfoBoard.heroInfoPanel.precious
{
   import flash.geom.Point;
   import game.items.framework.consts.EquipmentsType;
   import game.manager.UIManager;
   import game.modules.user.view.BagEquipmentListPageBoard;
   import game.modules.user.view.HeroInfoBoard.HeroInfoPanelReBirthLevelInfo;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.RoleHeroTransferOfHeroInfoPanel;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.equipList.HeroStandAnimationWithToolTip;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.learnSkill.SkillButton;
   import game.modules.user.view.PageIndexer;
   import game.modules.user.view.RoleFriendsEquipDropArea;
   import game.modules.user.view.ToolTipArea;
   import game.modules.user.view.preciouseInherite.SelectAndTooltipItem;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.itemList.SelectableItemList;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.progressBar.SkinableLabelProgressBar;
   import mmo.ui.control.slot.EquipmentSlot;
   import mmo.ui.control.slot.FashionDressSlot;
   import util.Globalization;
   
   public final class HeroPreciouseControlUI extends UISprite
   {
      
      public var currentLevelAddPropertytitle:Label;
      
      public var nextLevelAddPropertytitle:Label;
      
      public var currentLevelAddPropertyName1:Label;
      
      public var currentLevelAddPropertyValue1:Label;
      
      public var currentLevelAddPropertyName2:Label;
      
      public var currentLevelAddPropertyValue2:Label;
      
      public var currentLevelAddPropertyName3:Label;
      
      public var currentLevelAddPropertyValue3:Label;
      
      public var currentLevelAddPropertyName4:Label;
      
      public var currentLevelAddPropertyValue4:Label;
      
      public var upLevelAddPropertyName1:Label;
      
      public var upLevelAddPropertyValue1:Label;
      
      public var upLevelAddPropertyName2:Label;
      
      public var upLevelAddPropertyValue2:Label;
      
      public var upLevelAddPropertyName3:Label;
      
      public var upLevelAddPropertyValue3:Label;
      
      public var upLevelAddPropertyName4:Label;
      
      public var upLevelAddPropertyValue4:Label;
      
      public var upLevelNeedTransLabel:Label;
      
      public var upLevelNeedTransValue:Label;
      
      public var skillName:Label;
      
      public var needPreciouseLevelLabel:Label;
      
      public var needPreciouseLevelValue:Label;
      
      public var skillSlot:SkillButton;
      
      public var learnSkillBtn:Button;
      
      public var heartUI:UISkin;
      
      public var heartLabel:Label;
      
      public var levelAndName:Label;
      
      public var detailInfoBtn:Button;
      
      public var changeClothBtn:Button;
      
      public var showRoleBtn:Button;
      
      public var slotHat:EquipmentSlot;
      
      public var slotMantle:EquipmentSlot;
      
      public var slotWeapon:EquipmentSlot;
      
      public var slotCloth:EquipmentSlot;
      
      public var slotBook:EquipmentSlot;
      
      public var slotRing:EquipmentSlot;
      
      public var slotNecklace:EquipmentSlot;
      
      private var fashionDressNecklace:EquipmentSlot;
      
      public var fashionDress:FashionDressSlot;
      
      public var slotOther:EquipmentSlot;
      
      public var equipDropArea:RoleFriendsEquipDropArea;
      
      public var rebirth:HeroInfoPanelReBirthLevelInfo;
      
      public var transfer:RoleHeroTransferOfHeroInfoPanel;
      
      public var expProgressBar:SkinableLabelProgressBar;
      
      public var board:SelectableItemList;
      
      public var indexer:PageIndexer;
      
      public var currentHeroNumber:Label;
      
      public var addHeroesMaxNumButton:Button;
      
      public var heroStand:HeroStandAnimationWithToolTip;
      
      public var bagItemPage:BagEquipmentListPageBoard;
      
      public var bagEquipIndexer:PageIndexer;
      
      private var currentHeroNumberSkin:UISkin;
      
      public var likeSlot:HeroPreciouseSlot;
      
      public var hateSlot:HeroPreciouseSlot;
      
      public var likeGiftTypeLabel:Label;
      
      public var hateGiftTypeLabel:Label;
      
      public var goodWillToolTipArea:ToolTipArea;
      
      public var preciouseInherit:Button;
      
      public var sendAllGift:Button;
      
      public function HeroPreciouseControlUI()
      {
         super();
         this.addUI();
      }
      
      private function addUI() : void
      {
         this.board = new SelectableItemList(SelectAndTooltipItem);
         this.board.x = 16;
         this.board.y = 61;
         this.addChild(this.board);
         this.currentLevelAddPropertytitle = new Label(Globalization.getString("hero.32"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.currentLevelAddPropertytitle.x = 139;
         this.currentLevelAddPropertytitle.y = 88;
         this.addChild(this.currentLevelAddPropertytitle);
         this.currentLevelAddPropertyName1 = new Label(Globalization.getString("trainHero.6") + ":",TextFormatLib.format_0xFFED89_12px_s,[FilterLib.glow_0x272727]);
         this.currentLevelAddPropertyName1.x = 139;
         this.currentLevelAddPropertyName1.y = 108;
         this.addChild(this.currentLevelAddPropertyName1);
         this.currentLevelAddPropertyValue1 = new Label("11111",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.currentLevelAddPropertyValue1.x = 173;
         this.currentLevelAddPropertyValue1.y = 108;
         this.addChild(this.currentLevelAddPropertyValue1);
         this.currentLevelAddPropertyName2 = new Label(Globalization.getString("trainHero.6") + ":",TextFormatLib.format_0xFFED89_12px_s,[FilterLib.glow_0x272727]);
         this.currentLevelAddPropertyName2.x = 221;
         this.currentLevelAddPropertyName2.y = 108;
         this.addChild(this.currentLevelAddPropertyName2);
         this.currentLevelAddPropertyValue2 = new Label("22222",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.currentLevelAddPropertyValue2.x = 255;
         this.currentLevelAddPropertyValue2.y = 108;
         this.addChild(this.currentLevelAddPropertyValue2);
         this.currentLevelAddPropertyName3 = new Label(Globalization.getString("trainHero.6") + ":",TextFormatLib.format_0xFFED89_12px_s,[FilterLib.glow_0x272727]);
         this.currentLevelAddPropertyName3.x = 139;
         this.currentLevelAddPropertyName3.y = 126;
         this.addChild(this.currentLevelAddPropertyName3);
         this.currentLevelAddPropertyValue3 = new Label("33333",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.currentLevelAddPropertyValue3.x = 173;
         this.currentLevelAddPropertyValue3.y = 126;
         this.addChild(this.currentLevelAddPropertyValue3);
         this.currentLevelAddPropertyName4 = new Label(Globalization.getString("trainHero.6") + ":",TextFormatLib.format_0xFFED89_12px_s,[FilterLib.glow_0x272727]);
         this.currentLevelAddPropertyName4.x = 221;
         this.currentLevelAddPropertyName4.y = 126;
         this.addChild(this.currentLevelAddPropertyName4);
         this.currentLevelAddPropertyValue4 = new Label("44444",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.currentLevelAddPropertyValue4.x = 255;
         this.currentLevelAddPropertyValue4.y = 126;
         this.addChild(this.currentLevelAddPropertyValue4);
         this.upLevelNeedTransLabel = new Label(Globalization.getString("hero.33"),TextFormatLib.format_0xFFED89_12px_s,[FilterLib.glow_0x272727]);
         this.upLevelNeedTransLabel.x = 161;
         this.upLevelNeedTransLabel.y = 230;
         this.addChild(this.upLevelNeedTransLabel);
         this.upLevelNeedTransValue = new Label(Globalization.getString("trainHero.21") + "/" + Globalization.getString("hero.34"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.upLevelNeedTransValue.x = 215;
         this.upLevelNeedTransValue.y = 230;
         this.addChild(this.upLevelNeedTransValue);
         this.nextLevelAddPropertytitle = new Label(Globalization.getString("hero.32"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.nextLevelAddPropertytitle.x = 139;
         this.nextLevelAddPropertytitle.y = 180;
         this.addChild(this.nextLevelAddPropertytitle);
         this.upLevelAddPropertyName1 = new Label(Globalization.getString("trainHero.6") + ":",TextFormatLib.format_0xFFED89_12px_s,[FilterLib.glow_0x272727]);
         this.upLevelAddPropertyName1.x = 139;
         this.upLevelAddPropertyName1.y = 198;
         this.addChild(this.upLevelAddPropertyName1);
         this.upLevelAddPropertyValue1 = new Label("1111",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.upLevelAddPropertyValue1.x = 173;
         this.upLevelAddPropertyValue1.y = 198;
         this.addChild(this.upLevelAddPropertyValue1);
         this.upLevelAddPropertyName2 = new Label(Globalization.getString("trainHero.6") + ":",TextFormatLib.format_0xFFED89_12px_s,[FilterLib.glow_0x272727]);
         this.upLevelAddPropertyName2.x = 221;
         this.upLevelAddPropertyName2.y = 198;
         this.addChild(this.upLevelAddPropertyName2);
         this.upLevelAddPropertyValue2 = new Label("2222",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.upLevelAddPropertyValue2.x = 255;
         this.upLevelAddPropertyValue2.y = 198;
         this.addChild(this.upLevelAddPropertyValue2);
         this.upLevelAddPropertyName3 = new Label(Globalization.getString("trainHero.6"),TextFormatLib.format_0xFFED89_12px_s,[FilterLib.glow_0x272727]);
         this.upLevelAddPropertyName3.x = 139;
         this.upLevelAddPropertyName3.y = 212;
         this.addChild(this.upLevelAddPropertyName3);
         this.upLevelAddPropertyValue3 = new Label("3333",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.upLevelAddPropertyValue3.x = 172;
         this.upLevelAddPropertyValue3.y = 212;
         this.addChild(this.upLevelAddPropertyValue3);
         this.upLevelAddPropertyName4 = new Label(Globalization.getString("trainHero.6") + ":",TextFormatLib.format_0xFFED89_12px_s,[FilterLib.glow_0x272727]);
         this.upLevelAddPropertyName4.x = 221;
         this.upLevelAddPropertyName4.y = 212;
         this.addChild(this.upLevelAddPropertyName4);
         this.upLevelAddPropertyValue4 = new Label("4444",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.upLevelAddPropertyValue4.x = 255;
         this.upLevelAddPropertyValue4.y = 212;
         this.addChild(this.upLevelAddPropertyValue4);
         this.skillName = new Label("Tên kỹ năng",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.skillName.x = 151;
         this.skillName.y = 291;
         this.addChild(this.skillName);
         this.needPreciouseLevelLabel = new Label(Globalization.getString("hero.35"),TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.needPreciouseLevelLabel.x = 141;
         this.needPreciouseLevelLabel.y = 320;
         this.addChild(this.needPreciouseLevelLabel);
         this.needPreciouseLevelValue = new Label(Globalization.getString("copy.1") + ": 1",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.needPreciouseLevelValue.x = 142;
         this.needPreciouseLevelValue.y = 334;
         this.addChild(this.needPreciouseLevelValue);
         this.skillSlot = new SkillButton();
         this.skillSlot.x = 233;
         this.skillSlot.y = 277;
         this.skillSlot.selectedAble = false;
         this.addChild(this.skillSlot);
         this.likeSlot = new HeroPreciouseSlot();
         this.likeSlot.x = 177;
         this.likeSlot.y = 385;
         this.addChild(this.likeSlot);
         this.hateSlot = new HeroPreciouseSlot();
         this.hateSlot.x = 281;
         this.hateSlot.y = 385;
         this.addChild(this.hateSlot);
         this.likeGiftTypeLabel = new Label(Globalization.getString("hero.36"),TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.likeGiftTypeLabel.x = 146;
         this.likeGiftTypeLabel.y = 400;
         this.addChild(this.likeGiftTypeLabel);
         this.hateGiftTypeLabel = new Label(Globalization.getString("hero.37"),TextFormatLib.format_0xFF0000_12px,[FilterLib.glow_0x272727]);
         this.hateGiftTypeLabel.x = 244;
         this.hateGiftTypeLabel.y = 400;
         this.addChild(this.hateGiftTypeLabel);
         this.learnSkillBtn = new Button(Globalization.getString("hero.6"),null,120,UIManager.getMultiUISkin("btn_normal"));
         this.learnSkillBtn.x = 218;
         this.learnSkillBtn.y = 327;
         this.learnSkillBtn.width = 80;
         this.learnSkillBtn.height = 26;
         this.addChild(this.learnSkillBtn);
         this.indexer = new PageIndexer();
         this.indexer.x = 17;
         this.indexer.y = 420;
         this.addChild(this.indexer);
         this.currentHeroNumber = new Label(" 0/0 ",TextFormatLib.format_0xffb932_12px_center,[FilterLib.glow_0x272727],false);
         this.currentHeroNumber.x = 43;
         this.currentHeroNumber.y = 398;
         this.currentHeroNumber.width = 45;
         this.addChild(this.currentHeroNumber);
         this.addHeroesMaxNumButton = new Button(Globalization.getString("hero.8"),TextFormatLib.format_0xffb932_12px_center,80);
         this.addHeroesMaxNumButton.x = 30;
         this.addHeroesMaxNumButton.y = 358;
         this.addChild(this.addHeroesMaxNumButton);
         this.equipDropArea = new RoleFriendsEquipDropArea();
         this.addChild(this.equipDropArea);
         this.equipDropArea.x = 301;
         this.equipDropArea.y = 59;
         this.equipDropArea.width = 275;
         this.equipDropArea.height = 291;
         this.heroStand = new HeroStandAnimationWithToolTip();
         this.heroStand.x = 78;
         this.heroStand.y = 15;
         this.equipDropArea.addChild(this.heroStand);
         this.bagItemPage = new BagEquipmentListPageBoard();
         this.bagItemPage.x = 585;
         this.bagItemPage.y = 32;
         this.addChild(this.bagItemPage);
         this.bagItemPage.box.lineSpace = 1;
         this.bagItemPage.showItemNum = true;
         this.sendAllGift = new Button(Globalization.getString("hero.133"),null,90,UIManager.getMultiUISkin("button3"));
         this.sendAllGift.x = 622;
         this.sendAllGift.y = 308;
         this.addChild(this.sendAllGift);
         this.sendAllGift.setToolTip(Globalization.getString("hero.134"));
         this.bagEquipIndexer = new PageIndexer();
         this.bagEquipIndexer.x = 618;
         this.bagEquipIndexer.y = 331;
         this.addChild(this.bagEquipIndexer);
         this.changeClothBtn = new Button(Globalization.getString("hero.38"),null,120,UIManager.getMultiUISkin("button3"));
         this.changeClothBtn.x = 338;
         this.changeClothBtn.y = 324;
         this.changeClothBtn.width = 59;
         this.changeClothBtn.height = 23;
         this.changeClothBtn.setTextOffset(0,-2);
         this.addChild(this.changeClothBtn);
         this.preciouseInherit = new Button(Globalization.getString("hero.135"),null,120,UIManager.getMultiUISkin("btn_topMenu"));
         this.preciouseInherit.x = 408;
         this.preciouseInherit.y = 324;
         this.preciouseInherit.width = 59;
         this.preciouseInherit.height = 23;
         this.preciouseInherit.setTextOffset(0,-2);
         this.addChild(this.preciouseInherit);
         this.showRoleBtn = new Button(Globalization.getString("bag.6"),null,120,UIManager.getMultiUISkin("btn_topMenu"));
         this.showRoleBtn.x = 479;
         this.showRoleBtn.y = 324;
         this.showRoleBtn.width = 59;
         this.showRoleBtn.height = 23;
         this.showRoleBtn.setTextOffset(0,-2);
         this.addChild(this.showRoleBtn);
         this.levelAndName = new Label("",TextFormatLib.format_0xffb932_12px_center,[FilterLib.glow_0x272727],false);
         this.levelAndName.x = 302;
         this.levelAndName.y = 67;
         this.levelAndName.width = 270;
         this.levelAndName.height = 30;
         this.addChild(this.levelAndName);
         this.slotHat = new EquipmentSlot(EquipmentsType.HAT);
         this.slotHat.x = 306;
         this.slotHat.y = 81 + 5;
         this.addChild(this.slotHat);
         this.slotHat;
         this.slotMantle = new EquipmentSlot(EquipmentsType.CLOAK);
         this.slotMantle.x = 306;
         this.slotMantle.y = 139 + 5;
         this.addChild(this.slotMantle);
         this.slotCloth = new EquipmentSlot(EquipmentsType.CLOTHES);
         this.slotCloth.x = 306;
         this.slotCloth.y = 197 + 5;
         this.addChild(this.slotCloth);
         this.slotNecklace = new EquipmentSlot(EquipmentsType.NECKLACE);
         this.slotNecklace.x = 306;
         this.slotNecklace.y = 256 + 5;
         this.addChild(this.slotNecklace);
         this.slotWeapon = new EquipmentSlot(EquipmentsType.WEAPON);
         this.slotWeapon.x = 516;
         this.slotWeapon.y = 81 + 5;
         this.addChild(this.slotWeapon);
         this.slotRing = new EquipmentSlot(EquipmentsType.RING);
         this.slotRing.x = 516;
         this.slotRing.y = 139 + 5;
         this.addChild(this.slotRing);
         this.slotBook = new EquipmentSlot(EquipmentsType.BOOK);
         this.slotBook.x = 516;
         this.slotBook.y = 197 + 5;
         this.addChild(this.slotBook);
         this.fashionDress = new FashionDressSlot(EquipmentsType.DRESS);
         this.fashionDress.x = 516;
         this.fashionDress.y = 256 + 5;
         this.addChild(this.fashionDress);
         this.expProgressBar = new SkinableLabelProgressBar(UIManager.getUISkin("proV_red_preciouse"),null,UIManager.getUISkin("pro_preciouse_bar"),new Point(-27,-5),120);
         this.expProgressBar.x = 388;
         this.expProgressBar.y = 295;
         this.addChild(this.expProgressBar);
         this.expProgressBar.updateProgressByVal(1000,1000,false);
         this.expProgressBar.setLabelPara(TextFormatLib.format_0xFFFFFF_9px,[FilterLib.glow_0x272727]);
         this.heartUI = UIManager.getUISkin("hero_heart_preciouse");
         this.heartUI.x = 495;
         this.heartUI.y = 66;
         this.addChild(this.heartUI);
         this.heartLabel = new Label("Lv.0",TextFormatLib.format_0xffb932_12px_verdana);
         this.heartLabel.x = 517;
         this.heartLabel.y = 67;
         this.addChild(this.heartLabel);
         this.rebirth = new HeroInfoPanelReBirthLevelInfo();
         this.addChild(this.rebirth);
         this.rebirth.x = 373;
         this.rebirth.y = 364;
         this.transfer = new RoleHeroTransferOfHeroInfoPanel();
         this.addChild(this.transfer);
         this.transfer.x = 373;
         this.transfer.y = 367;
         this.transfer.visible = false;
         this.goodWillToolTipArea = new ToolTipArea(66,44);
         this.goodWillToolTipArea.x = 495;
         this.goodWillToolTipArea.y = 66;
         this.addChild(this.goodWillToolTipArea);
      }
   }
}

