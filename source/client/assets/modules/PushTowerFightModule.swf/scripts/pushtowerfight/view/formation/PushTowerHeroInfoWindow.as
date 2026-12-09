package pushtowerfight.view.formation
{
   import flash.display.DisplayObject;
   import game.manager.UIManager;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.employeesList.EmployHeadButton;
   import game.mvc.AppFacade;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.customTooltip.CustomToolTipManager;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.list.TileList;
   import mmo.ui.control.progressBar.LabelProgressBar;
   import mmo.ui.control.slot.EquipmentSlot;
   import mmo.ui.control.slot.FashionDressSlot;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.window.PopUpWindow;
   import pushtowerfight.mediator.PushTowerHeroInfoMediator;
   import util.Globalization;
   
   public final class PushTowerHeroInfoWindow extends PopUpWindow
   {
      
      public static const NAME:String = "PushTowerHeroInfoWindow";
      
      public var underSkin1:UISkin;
      
      public var underSkin2:UISkin;
      
      public var underSkin3:UISkin;
      
      public var img1:EmployHeadButton;
      
      public var img2:EmployHeadButton;
      
      public var img3:EmployHeadButton;
      
      public var img4:EmployHeadButton;
      
      public var img5:EmployHeadButton;
      
      public var level:Label;
      
      public var nameOfHero:Label;
      
      public var simpleSkill:Label;
      
      public var rageSkill:Label;
      
      public var hp:LabelProgressBar;
      
      public var rage:LabelProgressBar;
      
      public var devilApple1:Slot;
      
      public var devilApple2:Slot;
      
      public var devilApple3:Slot;
      
      public var weapon:EquipmentSlot;
      
      public var ring:EquipmentSlot;
      
      public var book:EquipmentSlot;
      
      public var hat:EquipmentSlot;
      
      public var mantle:EquipmentSlot;
      
      public var cloth:EquipmentSlot;
      
      public var necklace:EquipmentSlot;
      
      private var _teamid:uint;
      
      public var dress:FashionDressSlot;
      
      public var treasureInfo:TileList;
      
      public var showItemA:Button;
      
      public var showItemB:DisplayObject;
      
      public var leftBtn:Button;
      
      public var rightBtn:Button;
      
      public function PushTowerHeroInfoWindow()
      {
         this._teamid = this.teamid;
         super(360,235);
         this.addUI();
         this.isLive = false;
         AppFacade.instance.registerMediator(new PushTowerHeroInfoMediator(PushTowerHeroInfoMediator.NAME,this));
      }
      
      private function addUI() : void
      {
         var _loc1_:int = 30;
         this.underSkin1 = UIManager.getUISkin("text_bg");
         this.underSkin1.x = 36;
         this.underSkin1.y = 44;
         this.underSkin1.width = 285;
         this.underSkin1.height = 57;
         this.addChild(this.underSkin1);
         this.underSkin2 = UIManager.getUISkin("text_bg");
         this.underSkin2.x = 19;
         this.underSkin2.y = 110;
         this.underSkin2.width = 320;
         this.underSkin2.height = 105;
         this.addChild(this.underSkin2);
         this.img1 = new EmployHeadButton();
         this.img1.x = 53;
         this.img1.y = 48;
         CustomToolTipManager.instance.remove(this.img1);
         this.addChild(this.img1);
         this.img2 = new EmployHeadButton();
         this.img2.x = 105;
         this.img2.y = 48;
         CustomToolTipManager.instance.remove(this.img2);
         this.addChild(this.img2);
         this.img3 = new EmployHeadButton();
         this.img3.x = 157;
         this.img3.y = 48;
         CustomToolTipManager.instance.remove(this.img3);
         this.addChild(this.img3);
         this.img3.visible = false;
         this.img4 = new EmployHeadButton();
         this.img4.x = 209;
         this.img4.y = 48;
         CustomToolTipManager.instance.remove(this.img4);
         this.addChild(this.img4);
         this.img4.visible = false;
         this.img5 = new EmployHeadButton();
         this.img5.x = 261;
         this.img5.y = 48;
         CustomToolTipManager.instance.remove(this.img5);
         this.addChild(this.img5);
         this.img5.visible = false;
         this.level = new Label("lv.80",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.level.x = 37;
         this.level.y = 112;
         this.addChild(this.level);
         this.nameOfHero = new Label("巴别时代好好好啊",TextFormatLib.format_0xfff5ce_12px_songti,[FilterLib.glow_0x272727]);
         this.nameOfHero.x = this.level.x + this.level.getBounds(this).width + 10;
         this.nameOfHero.y = 112;
         this.addChild(this.nameOfHero);
         this.simpleSkill = new Label("普通技能:我勒个去",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.simpleSkill.x = 37;
         this.simpleSkill.y = 167;
         this.addChild(this.simpleSkill);
         this.rageSkill = new Label("怒气技能:走着呗",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.rageSkill.x = 37;
         this.rageSkill.y = 187;
         this.addChild(this.rageSkill);
         this.hp = new LabelProgressBar(Globalization.getString("hero.96"),90,UIManager.getUISkin("pro_red"),null,null);
         this.hp.x = 66;
         this.hp.y = 133;
         this.addChild(this.hp);
         this.hp.updateProgressByVal(1000,1999);
         this.hp.barName.defaultTextFormat = TextFormatLib.format_0xfff5ce_12px_songti;
         this.hp.barName.filters = [FilterLib.glow_0x272727];
         this.hp.valueInfo.defaultTextFormat = TextFormatLib.format_0xFFFFFF_9px;
         this.hp.valueInfo.filters = [FilterLib.glow_0x272727];
         this.hp.barNameString = Globalization.getString("hero.96");
         this.rage = new LabelProgressBar(Globalization.getString("battle.7"),90);
         this.rage.x = 66;
         this.rage.y = 151;
         this.addChild(this.rage);
         this.rage.updateProgressByVal(1000,1999);
         this.rage.barName.defaultTextFormat = TextFormatLib.format_0xfff5ce_12px_songti;
         this.rage.barName.filters = [FilterLib.glow_0x272727];
         this.rage.valueInfo.defaultTextFormat = TextFormatLib.format_0xFFFFFF_9px;
         this.rage.valueInfo.filters = [FilterLib.glow_0x272727];
         this.rage.barNameString = Globalization.getString("battle.7");
         this.devilApple1 = new Slot();
         this.devilApple1.x = 209;
         this.devilApple1.y = 113;
         this.addChild(this.devilApple1);
         this.devilApple2 = new Slot();
         this.devilApple2.x = 185;
         this.devilApple2.y = 165;
         this.addChild(this.devilApple2);
         this.devilApple3 = new Slot();
         this.devilApple3.x = 236;
         this.devilApple3.y = 165;
         this.addChild(this.devilApple3);
         this.leftBtn = new Button("",null,23,UIManager.getMultiUISkin("button_left"));
         this.leftBtn.x = this.img1.x - this.leftBtn.width - 13;
         this.leftBtn.y = this.img1.y + this.img1.height / 2 - this.leftBtn.height / 2;
         this.addChild(this.leftBtn);
         this.rightBtn = new Button("",null,23,UIManager.getMultiUISkin("button_right"));
         this.rightBtn.x = this.img5.x + this.img5.width + 7;
         this.rightBtn.y = this.img5.y + this.img5.height / 2 - this.rightBtn.height / 2;
         this.addChild(this.rightBtn);
      }
      
      public function get teamid() : uint
      {
         return this._teamid;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(PushTowerHeroInfoMediator.NAME);
      }
   }
}

