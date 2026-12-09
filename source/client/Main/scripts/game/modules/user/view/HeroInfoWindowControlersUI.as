package game.modules.user.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.data.group.HeroEquipmens;
   import game.data.group.TreasureSuitProperty;
   import game.items.framework.consts.EquipmentsType;
   import game.items.framework.items.ElementItem;
   import game.items.framework.items.Equipment;
   import game.items.framework.items.TreasureItem;
   import game.manager.UIManager;
   import game.modules.user.mediator.HeroPropertyOfFriendsPanelMediator;
   import game.modules.user.view.HeroInfoBoard.HeroInfoPanelReBirthLevelInfo;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.RoleHeroTransferOfHeroInfoPanel;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.equipList.HeroStandAnimationWithToolTip;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.friut.FriutInHeroPanel;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.propertyInfo.TipAbleLabel;
   import game.mvc.AppFacade;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.infoMC.IconInfoMC;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.progressBar.LabelProgressBar;
   import mmo.ui.control.slot.ElementSlot;
   import mmo.ui.control.slot.EquipmentSlot;
   import mmo.ui.control.slot.FashionDressSlot;
   import mmo.ui.control.slot.PartnerDressSlot;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import mmo.ui.control.slot.TreasureSlot;
   import util.Globalization;
   
   public class HeroInfoWindowControlersUI extends UISprite
   {
      
      public var basePropertyUI:Sprite;
      
      public var strengthTotalValue:Label;
      
      public var agileTotalValue:Label;
      
      public var magicTotalValue:Label;
      
      public var strengthDetailValue:Label;
      
      public var agileDetailValue:Label;
      
      public var magicDetailValue:Label;
      
      public var attackValue:Label;
      
      public var killValue:Label;
      
      public var magicAttackValue:Label;
      
      public var phyDefenseValue:Label;
      
      public var killDefenseValue:Label;
      
      public var magicDefenseValue:Label;
      
      public var attackGiftValue:TipAbleLabel;
      
      public var killGiftValue:TipAbleLabel;
      
      public var magicAttackGiftValue:TipAbleLabel;
      
      public var phyDenfenseGiftValue:TipAbleLabel;
      
      public var killDefGiftValue:TipAbleLabel;
      
      public var magicDefGiftValue:TipAbleLabel;
      
      public var strengthLabel:Label;
      
      public var agileLabel:Label;
      
      public var magicLabel:Label;
      
      public var attackLabel:Label;
      
      public var killLabel:Label;
      
      public var magicAttackGiftLabel:Label;
      
      public var magicGiftLabel:Label;
      
      public var phythicGiftLabel:Label;
      
      public var killGiftLabel:Label;
      
      public var phyDenfenseGiftLabel:Label;
      
      public var killDefGiftLabel:Label;
      
      public var magicAttackLabel:Label;
      
      public var phyDefenseLabel:Label;
      
      public var killDefenseLabel:Label;
      
      public var magicDefenseLabel:Label;
      
      public var simpleSkillLabel:Label;
      
      public var simpleSkillValue:Label;
      
      public var killSkillLabel:Label;
      
      public var killSkillValue:Label;
      
      public var simpleSkillTipArea:ToolTipArea;
      
      public var killSkillTipArea:ToolTipArea;
      
      public var elementSlotUI:Sprite;
      
      public var elementAttackSlot:ElementSlot;
      
      public var elementDefendSlot1:ElementSlot;
      
      public var elementDefendSlot2:ElementSlot;
      
      public var elementDefendSlot3:ElementSlot;
      
      public var elementDefendSlot4:ElementSlot;
      
      public var elementLifeSlot:ElementSlot;
      
      public var elementStateSlot1:ElementSlot;
      
      public var elementStateSlot2:ElementSlot;
      
      public var elementPropertyUI:Sprite;
      
      public var windAttackLabel:Label;
      
      public var thunderAttackLabel:Label;
      
      public var waterAttackLabel:Label;
      
      public var fireAttackLabel:Label;
      
      public var windDefendLabel:Label;
      
      public var thunderDefendLabel:Label;
      
      public var waterDefendLabel:Label;
      
      public var fireDefendLabel:Label;
      
      public var elementStateLabel1:Label;
      
      public var elementStateLabel2:Label;
      
      public var levelAndName:Label;
      
      public var changeClothBtn:Button;
      
      public var showRoleBtn:Button;
      
      public var pillBtn:Button;
      
      public var ziZhiLabel:Label;
      
      public var ziZhiValue:Label;
      
      public var ziZhiSkin:UISkin;
      
      public var slotHat:EquipmentSlot;
      
      public var slotMantle:EquipmentSlot;
      
      public var slotWeapon:EquipmentSlot;
      
      public var slotCloth:EquipmentSlot;
      
      public var slotBook:EquipmentSlot;
      
      public var slotRing:EquipmentSlot;
      
      public var slotNecklace:EquipmentSlot;
      
      public var fashionDress:FashionDressSlot;
      
      public var partnerDress:PartnerDressSlot;
      
      public var ridPet:Button;
      
      public var showFashionRoomBtton:Button;
      
      public var natureSkillIcon:HeroNatureSkillSlot;
      
      public var demonIcon:SpiritSkillSlot;
      
      public var slotOther:EquipmentSlot;
      
      public var equipDropArea:RoleFriendsEquipDropArea;
      
      public var devilSlot1:Slot;
      
      public var devilSlot2:Slot;
      
      public var devilSlot3:Slot;
      
      public var devilFruit:FriutInHeroPanel;
      
      public var rebirth:HeroInfoPanelReBirthLevelInfo;
      
      public var transfer:RoleHeroTransferOfHeroInfoPanel;
      
      public var hpProgressbar:LabelProgressBar;
      
      public var expProgressBar:LabelProgressBar;
      
      public var board:HeroListPageBoard;
      
      public var indexer:PageIndexer;
      
      public var currentHeroNumber:Label;
      
      public var addHeroesMaxNumButton:Button;
      
      public var heroStand:HeroStandAnimationWithToolTip;
      
      public var bagItemPage:BagEquipmentListPageBoard;
      
      public var bagEquipIndexer:PageIndexer;
      
      public var strengthAreaTip:ToolTipArea;
      
      public var magicAreaTip:ToolTipArea;
      
      public var agileAreaTip:ToolTipArea;
      
      public var heartUI:UISkin;
      
      public var heartLabel:Label;
      
      public var goodWillToolTipArea:ToolTipArea;
      
      public var equipUI:Sprite;
      
      public var treasureUI:Sprite;
      
      public var treasure1:TreasureSlot;
      
      public var treasure2:TreasureSlot;
      
      public var treasure3:TreasureSlot;
      
      public var treasure4:TreasureSlot;
      
      public var treasure5:TreasureSlot;
      
      public var treasure6:TreasureSlot;
      
      public function HeroInfoWindowControlersUI()
      {
         super();
         this.addUI();
      }
      
      private function addUI() : void
      {
         this.board = new HeroListPageBoard(null);
         this.board.x = 9;
         this.board.y = 38;
         this.addChild(this.board);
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
         this.bagItemPage.y = 35;
         this.addChild(this.bagItemPage);
         this.bagEquipIndexer = new PageIndexer();
         this.bagEquipIndexer.x = 618;
         this.bagEquipIndexer.y = 325;
         this.addChild(this.bagEquipIndexer);
         this.basePropertyUI = new Sprite();
         this.addChild(this.basePropertyUI);
         this.strengthLabel = new Label(Globalization.getString("HeroInfoModule.5"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.strengthLabel.x = 138;
         this.strengthLabel.y = 85;
         this.basePropertyUI.addChild(this.strengthLabel);
         this.agileLabel = new Label(Globalization.getString("HeroInfoModule.6"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.agileLabel.x = 138;
         this.agileLabel.y = 104;
         this.basePropertyUI.addChild(this.agileLabel);
         this.magicLabel = new Label(Globalization.getString("hero.128"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.magicLabel.x = 138;
         this.magicLabel.y = 121;
         this.basePropertyUI.addChild(this.magicLabel);
         this.strengthTotalValue = new Label("",TextFormatLib.format_Verdana_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         this.strengthTotalValue.x = 180;
         this.strengthTotalValue.y = 85;
         this.basePropertyUI.addChild(this.strengthTotalValue);
         this.agileTotalValue = new Label("",TextFormatLib.format_Verdana_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         this.agileTotalValue.x = 180;
         this.agileTotalValue.y = 104;
         this.basePropertyUI.addChild(this.agileTotalValue);
         this.magicTotalValue = new Label("",TextFormatLib.format_Verdana_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         this.magicTotalValue.x = 180;
         this.magicTotalValue.y = 122;
         this.basePropertyUI.addChild(this.magicTotalValue);
         this.ziZhiLabel = new Label(Globalization.getString("hero.127"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.ziZhiLabel.x = 138;
         this.ziZhiLabel.y = 144;
         this.basePropertyUI.addChild(this.ziZhiLabel);
         this.ziZhiValue = new Label("",TextFormatLib.format_Verdana_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         this.ziZhiValue.x = 183;
         this.ziZhiValue.y = 144;
         this.basePropertyUI.addChild(this.ziZhiValue);
         this.ziZhiSkin = UIManager.getUISkin("star");
         this.ziZhiSkin.x = this.ziZhiValue.x + this.ziZhiValue.width;
         this.ziZhiSkin.y = 142;
         this.basePropertyUI.addChild(this.ziZhiSkin);
         this.strengthDetailValue = new Label("",TextFormatLib.format_Verdana_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.strengthDetailValue.x = 210;
         this.strengthDetailValue.y = 85;
         this.basePropertyUI.addChild(this.strengthDetailValue);
         this.agileDetailValue = new Label("",TextFormatLib.format_Verdana_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.agileDetailValue.x = 210;
         this.agileDetailValue.y = 104;
         this.basePropertyUI.addChild(this.agileDetailValue);
         this.magicDetailValue = new Label("",TextFormatLib.format_Verdana_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.magicDetailValue.x = 210;
         this.magicDetailValue.y = 122;
         this.basePropertyUI.addChild(this.magicDetailValue);
         this.phythicGiftLabel = new Label(Globalization.getString("HeroInfoModule.9"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.phythicGiftLabel.x = 138;
         this.phythicGiftLabel.y = 166;
         this.basePropertyUI.addChild(this.phythicGiftLabel);
         this.phyDenfenseGiftLabel = new Label(Globalization.getString("HeroInfoModule.10"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.phyDenfenseGiftLabel.x = 220;
         this.phyDenfenseGiftLabel.y = 166;
         this.basePropertyUI.addChild(this.phyDenfenseGiftLabel);
         this.phyDenfenseGiftValue = new TipAbleLabel("",TextFormatLib.format_Verdana_0xFFFFFF_12px);
         this.phyDenfenseGiftValue.x = 257;
         this.phyDenfenseGiftValue.y = 166;
         this.basePropertyUI.addChild(this.phyDenfenseGiftValue);
         this.phyDenfenseGiftValue.text = "S";
         this.phyDenfenseGiftValue.visible = false;
         this.attackGiftValue = new TipAbleLabel("",TextFormatLib.format_Verdana_0xFFFFFF_12px);
         this.attackGiftValue.x = 174;
         this.attackGiftValue.y = 166;
         this.basePropertyUI.addChild(this.attackGiftValue);
         this.attackGiftValue.text = "S";
         this.attackGiftValue.visible = false;
         this.killGiftLabel = new Label(Globalization.getString("hero.129"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.killGiftLabel.x = 138;
         this.killGiftLabel.y = 183;
         this.basePropertyUI.addChild(this.killGiftLabel);
         this.killGiftValue = new TipAbleLabel("",TextFormatLib.format_Verdana_0xFFFFFF_12px);
         this.killGiftValue.x = 174;
         this.killGiftValue.y = 183;
         this.basePropertyUI.addChild(this.killGiftValue);
         this.killGiftValue.text = "S";
         this.killGiftValue.visible = false;
         this.killDefGiftLabel = new Label(Globalization.getString("HeroInfoModule.12"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.killDefGiftLabel.x = 220;
         this.killDefGiftLabel.y = 183;
         this.basePropertyUI.addChild(this.killDefGiftLabel);
         this.killDefGiftValue = new TipAbleLabel("",TextFormatLib.format_Verdana_0xFFFFFF_12px);
         this.killDefGiftValue.x = 257;
         this.killDefGiftValue.y = 183;
         this.basePropertyUI.addChild(this.killDefGiftValue);
         this.killDefGiftValue.text = "S";
         this.killDefGiftValue.visible = false;
         this.magicAttackGiftLabel = new Label(Globalization.getString("HeroInfoModule.13"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.magicAttackGiftLabel.x = 138;
         this.magicAttackGiftLabel.y = 199;
         this.basePropertyUI.addChild(this.magicAttackGiftLabel);
         this.magicGiftLabel = new Label(Globalization.getString("HeroInfoModule.14"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.magicGiftLabel.x = 220;
         this.magicGiftLabel.y = 199;
         this.basePropertyUI.addChild(this.magicGiftLabel);
         this.magicAttackGiftValue = new TipAbleLabel("killDefGiftLabel",TextFormatLib.format_Verdana_0xFFFFFF_12px);
         this.magicAttackGiftValue.x = 174;
         this.magicAttackGiftValue.y = 199;
         this.basePropertyUI.addChild(this.magicAttackGiftValue);
         this.magicAttackGiftValue.text = "S";
         this.magicAttackGiftValue.visible = false;
         this.magicDefGiftValue = new TipAbleLabel("magicDefGiftValue",TextFormatLib.format_Verdana_0xFFFFFF_12px);
         this.magicDefGiftValue.x = 257;
         this.magicDefGiftValue.y = 199;
         this.basePropertyUI.addChild(this.magicDefGiftValue);
         this.magicDefGiftValue.text = "S";
         this.magicDefGiftValue.visible = false;
         this.attackLabel = new Label(Globalization.getString("HeroInfoModule.9"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.attackLabel.x = 138;
         this.attackLabel.y = 219;
         this.basePropertyUI.addChild(this.attackLabel);
         this.killLabel = new Label(Globalization.getString("hero.129"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.killLabel.x = 138;
         this.killLabel.y = 234;
         this.basePropertyUI.addChild(this.killLabel);
         this.magicAttackLabel = new Label(Globalization.getString("HeroInfoModule.13"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.magicAttackLabel.x = 138;
         this.magicAttackLabel.y = 249;
         this.basePropertyUI.addChild(this.magicAttackLabel);
         this.attackValue = new Label("",TextFormatLib.format_Verdana_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         this.attackValue.x = 181;
         this.attackValue.y = 219;
         this.basePropertyUI.addChild(this.attackValue);
         this.killValue = new Label("",TextFormatLib.format_Verdana_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         this.killValue.x = 181;
         this.killValue.y = 234;
         this.basePropertyUI.addChild(this.killValue);
         this.magicAttackValue = new Label("",TextFormatLib.format_Verdana_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         this.magicAttackValue.x = 181;
         this.magicAttackValue.y = 249;
         this.basePropertyUI.addChild(this.magicAttackValue);
         this.phyDefenseLabel = new Label(Globalization.getString("HeroInfoModule.10"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.phyDefenseLabel.x = 138;
         this.phyDefenseLabel.y = 264;
         this.basePropertyUI.addChild(this.phyDefenseLabel);
         this.killDefenseLabel = new Label(Globalization.getString("HeroInfoModule.12"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.killDefenseLabel.x = 138;
         this.killDefenseLabel.y = 279;
         this.basePropertyUI.addChild(this.killDefenseLabel);
         this.magicDefenseLabel = new Label(Globalization.getString("HeroInfoModule.14"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.magicDefenseLabel.x = 138;
         this.magicDefenseLabel.y = 294;
         this.basePropertyUI.addChild(this.magicDefenseLabel);
         this.phyDefenseValue = new Label("",TextFormatLib.format_Verdana_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         this.phyDefenseValue.x = 181;
         this.phyDefenseValue.y = 264;
         this.basePropertyUI.addChild(this.phyDefenseValue);
         this.killDefenseValue = new Label("",TextFormatLib.format_Verdana_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         this.killDefenseValue.x = 180;
         this.killDefenseValue.y = 279;
         this.basePropertyUI.addChild(this.killDefenseValue);
         this.magicDefenseValue = new Label("",TextFormatLib.format_Verdana_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         this.magicDefenseValue.x = 181;
         this.magicDefenseValue.y = 294;
         this.basePropertyUI.addChild(this.magicDefenseValue);
         this.simpleSkillLabel = new Label(Globalization.getString("trainHero.18") + ":",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.simpleSkillLabel.x = 138;
         this.simpleSkillLabel.y = 320;
         this.basePropertyUI.addChild(this.simpleSkillLabel);
         this.simpleSkillValue = new Label("",TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         this.simpleSkillValue.x = 198;
         this.simpleSkillValue.y = 320;
         this.basePropertyUI.addChild(this.simpleSkillValue);
         this.simpleSkillTipArea = new ToolTipArea(120,24);
         this.simpleSkillTipArea.x = 139;
         this.simpleSkillTipArea.y = 320;
         this.basePropertyUI.addChild(this.simpleSkillTipArea);
         this.killSkillLabel = new Label(Globalization.getString("trainHero.19") + ":",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.killSkillLabel.x = 138;
         this.killSkillLabel.y = 336;
         this.basePropertyUI.addChild(this.killSkillLabel);
         this.killSkillValue = new Label("",TextFormatLib.format_0x00a8ff_12px,[FilterLib.glow_0x272727]);
         this.killSkillValue.x = 198;
         this.killSkillValue.y = 336;
         this.basePropertyUI.addChild(this.killSkillValue);
         this.killSkillTipArea = new ToolTipArea(120,24);
         this.killSkillTipArea.x = 139;
         this.killSkillTipArea.y = 336;
         this.basePropertyUI.addChild(this.killSkillTipArea);
         this.strengthAreaTip = new ToolTipArea(165,20);
         this.strengthAreaTip.x = 136;
         this.strengthAreaTip.y = 85;
         this.basePropertyUI.addChild(this.strengthAreaTip);
         this.agileAreaTip = new ToolTipArea(165,20);
         this.agileAreaTip.x = 136;
         this.agileAreaTip.y = 104;
         this.basePropertyUI.addChild(this.agileAreaTip);
         this.magicAreaTip = new ToolTipArea(165,20);
         this.magicAreaTip.x = 136;
         this.magicAreaTip.y = 121;
         this.basePropertyUI.addChild(this.magicAreaTip);
         this.elementPropertyUI = new Sprite();
         this.elementPropertyUI.visible = false;
         this.addChild(this.elementPropertyUI);
         var _loc1_:Label = new Label(Globalization.getString("hero.167"),TextFormatLib.format_0xFFB932_12px);
         _loc1_.x = 138;
         _loc1_.y = 85;
         this.elementPropertyUI.addChild(_loc1_);
         this.windAttackLabel = new Label("999999",TextFormatLib.format_Verdana_0x00FF00_12px);
         this.windAttackLabel.x = 188;
         this.windAttackLabel.y = 85;
         this.elementPropertyUI.addChild(this.windAttackLabel);
         var _loc2_:Label = new Label(Globalization.getString("hero.168"),TextFormatLib.format_0xFFB932_12px);
         _loc2_.x = 138;
         _loc2_.y = 101;
         this.elementPropertyUI.addChild(_loc2_);
         this.thunderAttackLabel = new Label("904325",TextFormatLib.format_Verdana_0x00FF00_12px);
         this.thunderAttackLabel.x = 188;
         this.thunderAttackLabel.y = 101;
         this.elementPropertyUI.addChild(this.thunderAttackLabel);
         var _loc3_:Label = new Label(Globalization.getString("hero.169"),TextFormatLib.format_0xFFB932_12px);
         _loc3_.x = 138;
         _loc3_.y = 117;
         this.elementPropertyUI.addChild(_loc3_);
         this.waterAttackLabel = new Label("784145",TextFormatLib.format_Verdana_0x00FF00_12px);
         this.waterAttackLabel.x = 188;
         this.waterAttackLabel.y = 117;
         this.elementPropertyUI.addChild(this.waterAttackLabel);
         var _loc4_:Label = new Label(Globalization.getString("hero.170"),TextFormatLib.format_0xFFB932_12px);
         _loc4_.x = 138;
         _loc4_.y = 132;
         this.elementPropertyUI.addChild(_loc4_);
         this.fireAttackLabel = new Label("894325",TextFormatLib.format_Verdana_0x00FF00_12px);
         this.fireAttackLabel.x = 188;
         this.fireAttackLabel.y = 132;
         this.elementPropertyUI.addChild(this.fireAttackLabel);
         var _loc5_:Label = new Label(Globalization.getString("hero.171"),TextFormatLib.format_0xFFB932_12px);
         _loc5_.x = 138;
         _loc5_.y = 185;
         this.elementPropertyUI.addChild(_loc5_);
         this.windDefendLabel = new Label("489433",TextFormatLib.format_Verdana_0x00FF00_12px);
         this.windDefendLabel.x = 188;
         this.windDefendLabel.y = 185;
         this.elementPropertyUI.addChild(this.windDefendLabel);
         var _loc6_:Label = new Label(Globalization.getString("hero.172"),TextFormatLib.format_0xFFB932_12px);
         _loc6_.x = 138;
         _loc6_.y = 201;
         this.elementPropertyUI.addChild(_loc6_);
         this.thunderDefendLabel = new Label("843274",TextFormatLib.format_Verdana_0x00FF00_12px);
         this.thunderDefendLabel.x = 188;
         this.thunderDefendLabel.y = 201;
         this.elementPropertyUI.addChild(this.thunderDefendLabel);
         var _loc7_:Label = new Label(Globalization.getString("hero.173"),TextFormatLib.format_0xFFB932_12px);
         _loc7_.x = 138;
         _loc7_.y = 217;
         this.elementPropertyUI.addChild(_loc7_);
         this.waterDefendLabel = new Label("748273",TextFormatLib.format_Verdana_0x00FF00_12px);
         this.waterDefendLabel.x = 188;
         this.waterDefendLabel.y = 217;
         this.elementPropertyUI.addChild(this.waterDefendLabel);
         var _loc8_:Label = new Label(Globalization.getString("hero.174"),TextFormatLib.format_0xFFB932_12px);
         _loc8_.x = 138;
         _loc8_.y = 232;
         this.elementPropertyUI.addChild(_loc8_);
         this.fireDefendLabel = new Label("903124",TextFormatLib.format_Verdana_0x00FF00_12px);
         this.fireDefendLabel.x = 188;
         this.fireDefendLabel.y = 232;
         this.elementPropertyUI.addChild(this.fireDefendLabel);
         this.elementStateLabel1 = new Label("7373",TextFormatLib.format_0xFFB932_12px);
         this.elementStateLabel1.x = 138;
         this.elementStateLabel1.y = 285;
         this.elementPropertyUI.addChild(this.elementStateLabel1);
         this.elementStateLabel2 = new Label("2143",TextFormatLib.format_0xFFB932_12px);
         this.elementStateLabel2.x = 138;
         this.elementStateLabel2.y = 301;
         this.elementPropertyUI.addChild(this.elementStateLabel2);
         this.changeClothBtn = new Button(Globalization.getString("hero.43"),null,120,UIManager.getMultiUISkin("btn_topMenu"));
         this.changeClothBtn.x = 342;
         this.changeClothBtn.y = 324;
         this.changeClothBtn.width = 59;
         this.changeClothBtn.height = 23;
         this.changeClothBtn.setTextOffset(0,-2);
         this.addChild(this.changeClothBtn);
         this.showRoleBtn = new Button(Globalization.getString("bag.6"),null,120,UIManager.getMultiUISkin("btn_topMenu"));
         this.showRoleBtn.x = 406;
         this.showRoleBtn.y = 324;
         this.showRoleBtn.width = 59;
         this.showRoleBtn.height = 23;
         this.showRoleBtn.setTextOffset(0,-2);
         this.addChild(this.showRoleBtn);
         this.pillBtn = new Button(Globalization.getString("Globalization.17"),null,120,UIManager.getMultiUISkin("btn_topMenu"));
         this.pillBtn.x = 470;
         this.pillBtn.y = 324;
         this.pillBtn.width = 59;
         this.pillBtn.height = 23;
         this.pillBtn.setTextOffset(0,-2);
         this.addChild(this.pillBtn);
         this.levelAndName = new Label("",TextFormatLib.format_0xffb932_12px_center,[FilterLib.glow_0x272727],false);
         this.levelAndName.x = 302;
         this.levelAndName.y = 67;
         this.levelAndName.width = 270;
         this.levelAndName.height = 30;
         this.addChild(this.levelAndName);
         this.equipUI = new Sprite();
         this.addChild(this.equipUI);
         this.slotHat = new EquipmentSlot(EquipmentsType.HAT);
         this.slotHat.x = 306;
         this.slotHat.y = 86;
         this.slotHat.addEventListener(MouseEvent.MOUSE_OVER,this.onEquipMouseOver);
         this.slotHat.addEventListener(MouseEvent.MOUSE_OUT,this.onTreasureMouseOut);
         this.equipUI.addChild(this.slotHat);
         this.slotMantle = new EquipmentSlot(EquipmentsType.CLOAK);
         this.slotMantle.x = 306;
         this.slotMantle.y = 144;
         this.slotMantle.addEventListener(MouseEvent.MOUSE_OVER,this.onEquipMouseOver);
         this.slotMantle.addEventListener(MouseEvent.MOUSE_OUT,this.onTreasureMouseOut);
         this.equipUI.addChild(this.slotMantle);
         this.slotCloth = new EquipmentSlot(EquipmentsType.CLOTHES);
         this.slotCloth.x = 306;
         this.slotCloth.y = 202;
         this.slotCloth.addEventListener(MouseEvent.MOUSE_OVER,this.onEquipMouseOver);
         this.slotCloth.addEventListener(MouseEvent.MOUSE_OUT,this.onTreasureMouseOut);
         this.equipUI.addChild(this.slotCloth);
         this.slotNecklace = new EquipmentSlot(EquipmentsType.NECKLACE);
         this.slotNecklace.x = 306;
         this.slotNecklace.y = 261;
         this.slotNecklace.addEventListener(MouseEvent.MOUSE_OVER,this.onEquipMouseOver);
         this.slotNecklace.addEventListener(MouseEvent.MOUSE_OUT,this.onTreasureMouseOut);
         this.equipUI.addChild(this.slotNecklace);
         this.slotWeapon = new EquipmentSlot(EquipmentsType.WEAPON);
         this.slotWeapon.x = 516;
         this.slotWeapon.y = 86;
         this.slotWeapon.addEventListener(MouseEvent.MOUSE_OVER,this.onEquipMouseOver);
         this.slotWeapon.addEventListener(MouseEvent.MOUSE_OUT,this.onTreasureMouseOut);
         this.equipUI.addChild(this.slotWeapon);
         this.slotRing = new EquipmentSlot(EquipmentsType.RING);
         this.slotRing.x = 516;
         this.slotRing.y = 144;
         this.slotRing.addEventListener(MouseEvent.MOUSE_OVER,this.onEquipMouseOver);
         this.slotRing.addEventListener(MouseEvent.MOUSE_OUT,this.onTreasureMouseOut);
         this.equipUI.addChild(this.slotRing);
         this.slotBook = new EquipmentSlot(EquipmentsType.BOOK);
         this.slotBook.x = 516;
         this.slotBook.y = 202;
         this.slotBook.addEventListener(MouseEvent.MOUSE_OVER,this.onEquipMouseOver);
         this.slotBook.addEventListener(MouseEvent.MOUSE_OUT,this.onTreasureMouseOut);
         this.equipUI.addChild(this.slotBook);
         this.fashionDress = new FashionDressSlot(EquipmentsType.DRESS);
         this.fashionDress.x = 516;
         this.fashionDress.y = 261;
         this.equipUI.addChild(this.fashionDress);
         this.partnerDress = new PartnerDressSlot(EquipmentsType.DRESS);
         this.partnerDress.x = 516;
         this.partnerDress.y = 261;
         this.equipUI.addChild(this.partnerDress);
         this.ridPet = new Button("",null,80,UIManager.getMultiUISkin("ridePetBtn"));
         this.ridPet.x = 310;
         this.ridPet.y = 310;
         this.ridPet.width = 59;
         this.ridPet.height = 23;
         this.ridPet.setTextOffset(0,-2);
         this.equipUI.addChild(this.ridPet);
         this.ridPet.setToolTip(Globalization.getString("ridePet.1"));
         this.showFashionRoomBtton = new Button("",null,30,UIManager.getMultiUISkin("showFashionRoomBtn"));
         this.showFashionRoomBtton.x = 521;
         this.showFashionRoomBtton.y = 256 + 57;
         this.equipUI.addChild(this.showFashionRoomBtton);
         this.natureSkillIcon = new HeroNatureSkillSlot();
         this.natureSkillIcon.x = 470;
         this.natureSkillIcon.y = 88;
         this.equipUI.addChild(this.natureSkillIcon);
         this.demonIcon = new SpiritSkillSlot();
         this.demonIcon.x = 370;
         this.demonIcon.y = 88;
         this.equipUI.addChild(this.demonIcon);
         this.treasureUI = new Sprite();
         this.treasureUI.visible = false;
         this.addChild(this.treasureUI);
         this.treasure1 = new TreasureSlot(EquipmentsType.TREASURE_1);
         this.treasure1.x = 306;
         this.treasure1.y = 114;
         this.treasureUI.addChild(this.treasure1);
         this.treasure1.addEventListener(MouseEvent.MOUSE_OVER,this.onTreasureMouseOver);
         this.treasure1.addEventListener(MouseEvent.MOUSE_OUT,this.onTreasureMouseOut);
         this.treasure2 = new TreasureSlot(EquipmentsType.TREASURE_2);
         this.treasure2.x = 516;
         this.treasure2.y = 114;
         this.treasureUI.addChild(this.treasure2);
         this.treasure2.addEventListener(MouseEvent.MOUSE_OVER,this.onTreasureMouseOver);
         this.treasure2.addEventListener(MouseEvent.MOUSE_OUT,this.onTreasureMouseOut);
         this.treasure3 = new TreasureSlot(EquipmentsType.TREASURE_3);
         this.treasure3.x = 306;
         this.treasure3.y = 172;
         this.treasureUI.addChild(this.treasure3);
         this.treasure3.addEventListener(MouseEvent.MOUSE_OVER,this.onTreasureMouseOver);
         this.treasure3.addEventListener(MouseEvent.MOUSE_OUT,this.onTreasureMouseOut);
         this.treasure4 = new TreasureSlot(EquipmentsType.TREASURE_4);
         this.treasure4.x = 516;
         this.treasure4.y = 172;
         this.treasureUI.addChild(this.treasure4);
         this.treasure4.addEventListener(MouseEvent.MOUSE_OVER,this.onTreasureMouseOver);
         this.treasure4.addEventListener(MouseEvent.MOUSE_OUT,this.onTreasureMouseOut);
         this.treasure5 = new TreasureSlot(EquipmentsType.TREASURE_5);
         this.treasure5.x = 306;
         this.treasure5.y = 231;
         this.treasureUI.addChild(this.treasure5);
         this.treasure5.addEventListener(MouseEvent.MOUSE_OVER,this.onTreasureMouseOver);
         this.treasure5.addEventListener(MouseEvent.MOUSE_OUT,this.onTreasureMouseOut);
         this.treasure6 = new TreasureSlot(EquipmentsType.TREASURE_6);
         this.treasure6.x = 516;
         this.treasure6.y = 231;
         this.treasureUI.addChild(this.treasure6);
         this.treasure6.addEventListener(MouseEvent.MOUSE_OVER,this.onTreasureMouseOver);
         this.treasure6.addEventListener(MouseEvent.MOUSE_OUT,this.onTreasureMouseOut);
         this.hpProgressbar = new LabelProgressBar("",120,UIManager.getUISkin("pro_red"));
         this.hpProgressbar.x = 380;
         this.hpProgressbar.y = 289;
         this.addChild(this.hpProgressbar);
         this.expProgressBar = new LabelProgressBar("",120,UIManager.getUISkin("pro_blue"));
         this.expProgressBar.x = 380;
         this.expProgressBar.y = 305;
         this.addChild(this.expProgressBar);
         this.expProgressBar.updateProgressByVal(1000,1000,false);
         this.devilFruit = new FriutInHeroPanel();
         this.addChild(this.devilFruit);
         this.devilFruit.x = 131;
         this.devilFruit.y = 384;
         this.rebirth = new HeroInfoPanelReBirthLevelInfo();
         this.addChild(this.rebirth);
         this.rebirth.x = 373;
         this.rebirth.y = 364;
         this.transfer = new RoleHeroTransferOfHeroInfoPanel();
         this.addChild(this.transfer);
         this.transfer.x = 373;
         this.transfer.y = 367;
         this.transfer.visible = false;
         this.heartUI = UIManager.getUISkin("hero_heart_preciouse");
         this.heartUI.x = 495;
         this.heartUI.y = 66;
         this.addChild(this.heartUI);
         this.heartLabel = new Label(" Lv.0",TextFormatLib.format_0xffb932_12px_verdana);
         this.heartLabel.x = 517;
         this.heartLabel.y = 67;
         this.addChild(this.heartLabel);
         this.goodWillToolTipArea = new ToolTipArea(66,44);
         this.goodWillToolTipArea.x = 495;
         this.goodWillToolTipArea.y = 66;
         this.addChild(this.goodWillToolTipArea);
         this.elementSlotUI = new Sprite();
         this.elementSlotUI.visible = false;
         this.addChild(this.elementSlotUI);
         this.elementAttackSlot = new ElementSlot(EquipmentsType.ELEMENT_1,UIManager.getUISkin("elementAttack"));
         this.elementAttackSlot.x = 306;
         this.elementAttackSlot.y = 86;
         this.elementSlotUI.addChild(this.elementAttackSlot);
         this.elementDefendSlot1 = new ElementSlot(EquipmentsType.ELEMENT_2,UIManager.getUISkin("elementDefend"));
         this.elementDefendSlot1.x = 516;
         this.elementDefendSlot1.y = 86;
         this.elementSlotUI.addChild(this.elementDefendSlot1);
         this.elementDefendSlot2 = new ElementSlot(EquipmentsType.ELEMENT_3,UIManager.getUISkin("elementDefend"));
         this.elementDefendSlot2.x = 306;
         this.elementDefendSlot2.y = 144;
         this.elementSlotUI.addChild(this.elementDefendSlot2);
         this.elementDefendSlot3 = new ElementSlot(EquipmentsType.ELEMENT_4,UIManager.getUISkin("elementDefend"));
         this.elementDefendSlot3.x = 516;
         this.elementDefendSlot3.y = 144;
         this.elementSlotUI.addChild(this.elementDefendSlot3);
         this.elementDefendSlot4 = new ElementSlot(EquipmentsType.ELEMENT_5,UIManager.getUISkin("elementDefend"));
         this.elementDefendSlot4.x = 306;
         this.elementDefendSlot4.y = 202;
         this.elementSlotUI.addChild(this.elementDefendSlot4);
         this.elementLifeSlot = new ElementSlot(EquipmentsType.ELEMENT_6,UIManager.getUISkin("elementLife"));
         this.elementLifeSlot.x = 516;
         this.elementLifeSlot.y = 202;
         this.elementSlotUI.addChild(this.elementLifeSlot);
         this.elementStateSlot1 = new ElementSlot(EquipmentsType.ELEMENT_7,UIManager.getUISkin("elementSkill"));
         this.elementStateSlot1.x = 306;
         this.elementStateSlot1.y = 261;
         this.elementSlotUI.addChild(this.elementStateSlot1);
         this.elementStateSlot2 = new ElementSlot(EquipmentsType.ELEMENT_8,UIManager.getUISkin("elementSkill"));
         this.elementStateSlot2.x = 516;
         this.elementStateSlot2.y = 261;
         this.elementSlotUI.addChild(this.elementStateSlot2);
      }
      
      private function onEquipMouseOver(param1:MouseEvent) : void
      {
         var _loc2_:HeroPropertyOfFriendsPanelMediator = AppFacade.instance.retrieveMediator(HeroPropertyOfFriendsPanelMediator.NAME) as HeroPropertyOfFriendsPanelMediator;
         if(_loc2_ == null)
         {
            return;
         }
         var _loc3_:Slot = param1.currentTarget as Slot;
         var _loc4_:Equipment = (_loc3_.slotItem as SlotItem).item as Equipment;
         var _loc5_:Point = new Point(param1.currentTarget.x,param1.currentTarget.y);
         HeroEquipmens.showEquipSuit(_loc4_,_loc2_.currentHeroid,_loc5_,_loc3_);
      }
      
      private function onTreasureMouseOver(param1:MouseEvent) : void
      {
         var _loc2_:HeroPropertyOfFriendsPanelMediator = AppFacade.instance.retrieveMediator(HeroPropertyOfFriendsPanelMediator.NAME) as HeroPropertyOfFriendsPanelMediator;
         if(_loc2_ == null)
         {
            return;
         }
         var _loc3_:Slot = param1.currentTarget as Slot;
         var _loc4_:TreasureItem = (_loc3_.slotItem as SlotItem).item as TreasureItem;
         var _loc5_:Point = new Point(param1.currentTarget.x,param1.currentTarget.y);
         TreasureSuitProperty.showTreasureSuit(_loc4_,_loc2_.currentHeroid,_loc5_,_loc3_);
      }
      
      private function onElementMouseOver(param1:MouseEvent) : void
      {
         var _loc2_:HeroPropertyOfFriendsPanelMediator = AppFacade.instance.retrieveMediator(HeroPropertyOfFriendsPanelMediator.NAME) as HeroPropertyOfFriendsPanelMediator;
         if(_loc2_ == null)
         {
            return;
         }
         var _loc3_:Slot = param1.currentTarget as Slot;
         var _loc4_:ElementItem = (_loc3_.slotItem as SlotItem).item as ElementItem;
         var _loc5_:Point = new Point(param1.currentTarget.x,param1.currentTarget.y);
         HeroEquipmens.showElement(_loc4_,_loc2_.currentHeroid,_loc5_,_loc3_);
      }
      
      private function onTreasureMouseOut(param1:MouseEvent) : void
      {
         IconInfoMC.hide();
      }
      
      public function resetBtnPoint(param1:Boolean) : void
      {
         if(param1)
         {
            this.changeClothBtn.x = 385;
            this.showRoleBtn.x = 454;
         }
         else
         {
            this.changeClothBtn.x = 342;
            this.showRoleBtn.x = 406;
         }
      }
      
      public function showBtns(param1:int) : void
      {
         switch(param1)
         {
            case 0:
               this.basePropertyUI.visible = true;
               this.treasureUI.visible = false;
               this.equipUI.visible = true;
               this.elementSlotUI.visible = false;
               this.elementPropertyUI.visible = false;
               break;
            case 1:
               this.basePropertyUI.visible = true;
               this.treasureUI.visible = true;
               this.equipUI.visible = false;
               this.elementSlotUI.visible = false;
               this.elementPropertyUI.visible = false;
               break;
            case 3:
               this.basePropertyUI.visible = false;
               this.treasureUI.visible = false;
               this.equipUI.visible = false;
               this.elementSlotUI.visible = true;
               this.elementPropertyUI.visible = true;
         }
      }
   }
}

