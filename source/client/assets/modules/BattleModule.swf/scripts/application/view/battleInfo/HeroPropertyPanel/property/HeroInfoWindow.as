package application.view.battleInfo.HeroPropertyPanel.property
{
   import flash.display.DisplayObject;
   import game.manager.UIManager;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.employeesList.EmployHeadButton;
   import game.modules.user.view.HeroNatureSkillSlot;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.ClassFactory;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.customTooltip.CustomToolTipManager;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.list.TileList;
   import mmo.ui.control.progressBar.LabelProgressBar;
   import mmo.ui.control.slot.EquipmentSlot;
   import mmo.ui.control.slot.FashionDressSlot;
   import mmo.ui.control.slot.PartnerDressSlot;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class HeroInfoWindow extends PopUpWindow
   {
      
      public static const NAME:String = "HeroInfoWindow";
      
      public var innerControler:HeroInfoWinInnerControler;
      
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
      
      public var partnerDress:PartnerDressSlot;
      
      public var treasureInfo:TileList;
      
      public var elementInfo:TileList;
      
      public var showItemA:Button;
      
      public var showItemB:DisplayObject;
      
      public var showItemC:Button;
      
      public var natureSkillIcon:HeroNatureSkillSlot;
      
      public var leftBtn:Button;
      
      public var rightBtn:Button;
      
      public function HeroInfoWindow(param1:uint)
      {
         this._teamid = param1;
         super(360,385);
         this.addUI();
         this.isLive = false;
         if(this.autoInit)
         {
            this.initInnerControler(new HeroInfoWinInnerControler());
         }
      }
      
      public function initInnerControler(param1:HeroInfoWinInnerControler) : void
      {
         this.innerControler = param1;
         this.innerControler.ui = this;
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
         this.underSkin3 = UIManager.getUISkin("annouce_bg");
         this.underSkin3.x = 20;
         this.underSkin3.y = 220 + _loc1_;
         this.underSkin3.width = 320;
         this.underSkin3.height = 120;
         this.addChild(this.underSkin3);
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
         this.level = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.level.x = 37;
         this.level.y = 112;
         this.addChild(this.level);
         this.nameOfHero = new Label("",TextFormatLib.format_0xfff5ce_12px_songti,[FilterLib.glow_0x272727]);
         this.nameOfHero.x = this.level.x + this.level.getBounds(this).width + 10;
         this.nameOfHero.y = 112;
         this.addChild(this.nameOfHero);
         this.simpleSkill = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.simpleSkill.x = 37;
         this.simpleSkill.y = 167;
         this.addChild(this.simpleSkill);
         this.rageSkill = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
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
         this.natureSkillIcon = new HeroNatureSkillSlot();
         this.natureSkillIcon.x = 209;
         this.natureSkillIcon.y = 113;
         this.addChild(this.natureSkillIcon);
         this.devilApple1 = new Slot();
         this.devilApple1.x = 185;
         this.devilApple1.y = 165;
         this.addChild(this.devilApple1);
         this.devilApple2 = new Slot();
         this.devilApple2.x = 236;
         this.devilApple2.y = 165;
         this.addChild(this.devilApple2);
         this.devilApple3 = new Slot();
         this.devilApple3.x = 287;
         this.devilApple3.y = 165;
         this.addChild(this.devilApple3);
         this.weapon = new EquipmentSlot(1);
         this.weapon.x = 58;
         this.weapon.y = 229 + _loc1_;
         this.addChild(this.weapon);
         this.ring = new EquipmentSlot(2);
         this.ring.x = 124;
         this.ring.y = 229 + _loc1_;
         this.addChild(this.ring);
         this.book = new EquipmentSlot(3);
         this.book.x = 188;
         this.book.y = 229 + _loc1_;
         this.addChild(this.book);
         this.hat = new EquipmentSlot(5);
         this.hat.x = 252;
         this.hat.y = 229 + _loc1_;
         this.addChild(this.hat);
         this.mantle = new EquipmentSlot(6);
         this.mantle.x = 58;
         this.mantle.y = 285 + _loc1_;
         this.addChild(this.mantle);
         this.treasureInfo = addChild(new TileList(50,50,new ClassFactory(TreasureInfoItem),4,0,15)) as TileList;
         this.treasureInfo.x = 58;
         this.treasureInfo.y = 229 + _loc1_;
         this.treasureInfo.canFouces = false;
         this.treasureInfo.canSelected = false;
         this.treasureInfo.visible = false;
         this.elementInfo = addChild(new TileList(50,50,new ClassFactory(ElementInfoItem),4,0,15)) as TileList;
         this.elementInfo.x = 58;
         this.elementInfo.y = 229 + _loc1_;
         this.elementInfo.canFouces = false;
         this.elementInfo.canSelected = false;
         this.elementInfo.visible = false;
         this.cloth = new EquipmentSlot(4);
         this.cloth.x = 124;
         this.cloth.y = 285 + _loc1_;
         this.addChild(this.cloth);
         this.necklace = new EquipmentSlot(7);
         this.necklace.x = 188;
         this.necklace.y = 285 + _loc1_;
         this.addChild(this.necklace);
         this.dress = new FashionDressSlot(4);
         this.dress.x = 252;
         this.dress.y = 285 + _loc1_;
         this.addChild(this.dress);
         this.partnerDress = new PartnerDressSlot(1);
         this.partnerDress.x = 252;
         this.partnerDress.y = 285 + _loc1_;
         this.partnerDress.visible = false;
         this.addChild(this.partnerDress);
         this.showItemA = addChild(new Button(Globalization.getString("battle.74"),null,39)) as Button;
         this.showItemA.x = 115 - 60;
         this.showItemA.y = 190 + _loc1_;
         this.showItemA.width = 75;
         this.showItemA.height = 28;
         this.showItemB = addChild(new Button(Globalization.getString("battle.75"),null,39)) as Button;
         this.showItemB.x = this.showItemA.x + 80;
         this.showItemB.y = this.showItemA.y;
         this.showItemB.width = 75;
         this.showItemB.height = 28;
         this.showItemC = addChild(new Button(Globalization.getString("battle.91"),null,39)) as Button;
         this.showItemC.x = this.showItemB.x + 80;
         this.showItemC.y = this.showItemB.y;
         this.showItemC.width = 75;
         this.showItemC.height = 28;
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
      
      protected function get autoInit() : Boolean
      {
         return true;
      }
      
      public function showByIndex(param1:int, param2:Boolean = false) : void
      {
         switch(param1)
         {
            case 1:
               this.weapon.visible = true;
               this.ring.visible = true;
               this.book.visible = true;
               this.cloth.visible = true;
               this.hat.visible = true;
               this.mantle.visible = true;
               this.necklace.visible = true;
               if(param2)
               {
                  this.dress.visible = true;
                  this.partnerDress.visible = false;
               }
               else
               {
                  this.dress.visible = false;
                  this.partnerDress.visible = true;
               }
               this.treasureInfo.visible = false;
               this.elementInfo.visible = false;
               break;
            case 2:
               this.weapon.visible = false;
               this.ring.visible = false;
               this.book.visible = false;
               this.cloth.visible = false;
               this.hat.visible = false;
               this.mantle.visible = false;
               this.necklace.visible = false;
               this.dress.visible = false;
               this.partnerDress.visible = false;
               this.treasureInfo.clearAll();
               this.treasureInfo.visible = true;
               this.elementInfo.visible = false;
               break;
            case 3:
               this.weapon.visible = false;
               this.ring.visible = false;
               this.book.visible = false;
               this.cloth.visible = false;
               this.hat.visible = false;
               this.mantle.visible = false;
               this.necklace.visible = false;
               this.dress.visible = false;
               this.partnerDress.visible = false;
               this.treasureInfo.visible = false;
               this.elementInfo.clearAll();
               this.elementInfo.visible = true;
         }
      }
   }
}

