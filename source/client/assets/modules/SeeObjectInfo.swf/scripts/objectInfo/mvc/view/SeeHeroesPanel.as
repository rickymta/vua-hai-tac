package objectInfo.mvc.view
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.utils.getDefinitionByName;
   import game.data.MainData;
   import game.data.dressRoom.HeroImageDressADT;
   import game.data.group.HeroData;
   import game.data.group.HeroDataUtil;
   import game.data.skill.HeroSkillInfoADT;
   import game.data.spirit.SpiritData;
   import game.data.spirit.SpiritManager;
   import game.events.PageNavigatorEvent;
   import game.items.framework.consts.EquipmentsType;
   import game.items.framework.items.Item;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.modules.seeObjectInfo.command.OtherHeroData;
   import game.modules.seeObjectInfo.command.OtherHeroGiftInfoADT;
   import game.modules.seeObjectInfo.command.OtherHeroesGroupData;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.learnSkill.skillTooltip;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.precious.OtherHeroPreciouseTootip;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.propertyInfo.HeroStandAnimation;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.roleHeroTransfor.NumberHelper;
   import game.modules.user.view.HeroNatureSkillData;
   import game.modules.user.view.HeroNatureSkillSlot;
   import game.modules.user.view.SpiritSkillSlot;
   import game.modules.user.view.ToolTipArea;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import mmo.ui.control.progressBar.ProgressBar;
   import mmo.ui.control.slot.ElementSlot;
   import mmo.ui.control.slot.EquipmentSlot;
   import mmo.ui.control.slot.FashionDressSlot;
   import mmo.ui.control.slot.PersonSlot;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import mmo.ui.control.slot.TreasureSlot;
   import util.Globalization;
   
   public class SeeHeroesPanel extends UISprite
   {
      
      private var _heroesData:OtherHeroesGroupData;
      
      private var _heroBox:UIBox;
      
      private var _pageBtn:PageNavigator;
      
      private var _detailInfoPane:UISprite;
      
      private var _hat:EquipmentSlot;
      
      private var _cloak:EquipmentSlot;
      
      private var _equip:EquipmentSlot;
      
      private var _cloth:EquipmentSlot;
      
      private var _book:EquipmentSlot;
      
      private var _ring:EquipmentSlot;
      
      private var _necklace:EquipmentSlot;
      
      private var _dress:FashionDressSlot;
      
      private var _appleLabel:Label;
      
      private var _apple1:Slot;
      
      private var _apple2:Slot;
      
      private var _apple3:Slot;
      
      private var _apple4:Slot;
      
      private var _body:Icon;
      
      private var _roleManlyMC:Icon;
      
      private var _roleManlyBottomMC:Icon;
      
      private var _infoMC:HeroDetailnfoMC;
      
      private var _selectHero:int;
      
      private var _progressBar:ProgressBar;
      
      private var txt_progress:Label;
      
      private const PAGENUM:int = 10;
      
      private var _label_haogan_lv:Label;
      
      private var _goodWillToolTipArea:ToolTipArea;
      
      private var _treasure6:TreasureSlot;
      
      private var _treasure5:TreasureSlot;
      
      private var _treasure4:TreasureSlot;
      
      private var _treasure3:TreasureSlot;
      
      private var _treasure2:TreasureSlot;
      
      private var _treasure1:TreasureSlot;
      
      private var _elementSlot1:ElementSlot;
      
      private var _elementSlot2:ElementSlot;
      
      private var _elementSlot3:ElementSlot;
      
      private var _elementSlot4:ElementSlot;
      
      private var _elementSlot5:ElementSlot;
      
      private var _elementSlot6:ElementSlot;
      
      private var _elementSlot7:ElementSlot;
      
      private var _elementSlot8:ElementSlot;
      
      private var _heroNatureSkillSt:HeroNatureSkillSlot;
      
      private var _curHeroNatureData:HeroNatureSkillData;
      
      public var demonIcon:SpiritSkillSlot;
      
      private const FIX:int = 2;
      
      private const FIX_GIFT:int = 4;
      
      private var isEquipPane:Boolean;
      
      private var _isRole:Boolean;
      
      private var isGC:Boolean;
      
      public function SeeHeroesPanel()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg");
         _loc1_.setSize(114,332);
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("pane_bg");
         _loc1_.setSize(465,332);
         _loc1_.x = 121;
         addChild(_loc1_);
         var _loc2_:Label = new Label(Globalization.getString("copy.7"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         _loc2_.autoSize = "center";
         _loc2_.x = 16;
         _loc2_.y = 3;
         _loc2_.width = 82;
         addChild(_loc2_);
         _loc2_ = new Label(Globalization.getString("trainHero.5"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         _loc2_.autoSize = "center";
         _loc2_.x = 140;
         _loc2_.y = 3;
         _loc2_.width = 410;
         addChild(_loc2_);
         this._heroBox = new UIBox();
         this._heroBox.leftSpace = 0;
         this._heroBox.topSpace = 0;
         this._heroBox.rowSpace = 2;
         this._heroBox.rowMaxChildrenNumber = 5;
         this._heroBox.lineSpace = 2;
         this._heroBox.lineMaxChildrenNumber = 2;
         this._heroBox.x = 4;
         this._heroBox.y = 29;
         addChild(this._heroBox);
         this._pageBtn = new PageNavigator();
         this._pageBtn.x = 6;
         this._pageBtn.y = 298;
         addChild(this._pageBtn);
         this._pageBtn.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePageHandler);
         this._detailInfoPane = new UISprite();
         this._detailInfoPane.x = 129;
         this._detailInfoPane.y = 29;
         addChild(this._detailInfoPane);
         _loc1_ = UIManager.getUISkin("icon_bg");
         _loc1_.setSize(273,295);
         this._detailInfoPane.addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("seeObj_herobg");
         _loc1_.x = 2;
         _loc1_.y = 23;
         this._detailInfoPane.addChild(_loc1_);
         this._roleManlyBottomMC = new Icon();
         this._roleManlyBottomMC.x = 135;
         this._roleManlyBottomMC.y = 235;
         this._detailInfoPane.addChild(this._roleManlyBottomMC);
         this._roleManlyBottomMC.mouseChildren = false;
         this._roleManlyBottomMC.mouseEnabled = false;
         this._body = new Icon();
         this._body.x = 135;
         this._body.y = 232;
         this._detailInfoPane.addChild(this._body);
         this._roleManlyMC = new Icon();
         this._roleManlyMC.x = 135;
         this._roleManlyMC.y = 235;
         this._detailInfoPane.addChild(this._roleManlyMC);
         this._roleManlyMC.mouseChildren = false;
         this._roleManlyMC.mouseEnabled = false;
         _loc1_ = UIManager.getUISkin("pro_bg_battle");
         _loc1_.width = 152;
         _loc1_.x = 62;
         _loc1_.y = 9;
         this._detailInfoPane.addChild(_loc1_);
         this._progressBar = new ProgressBar(UIManager.getUISkin("pro_red"),UIManager.getUISkin("pro_gray"));
         this._progressBar.width = 146;
         this._progressBar.x = 65;
         this._progressBar.y = 12;
         this._detailInfoPane.addChild(this._progressBar);
         this.txt_progress = new Label("",TextFormatLib.format_0xFFFFFF_9px,[FilterLib.glow_0x272727_3px]);
         this.txt_progress.autoSize = "center";
         this.txt_progress.x = 68;
         this.txt_progress.y = 7;
         this.txt_progress.width = 140;
         this._detailInfoPane.addChild(this.txt_progress);
         this._hat = new EquipmentSlot(EquipmentsType.HAT);
         this._hat.x = 6;
         this._hat.y = 5;
         this._detailInfoPane.addChild(this._hat);
         this._cloak = new EquipmentSlot(EquipmentsType.CLOAK);
         this._cloak.x = 6;
         this._cloak.y = 65;
         this._detailInfoPane.addChild(this._cloak);
         this._cloth = new EquipmentSlot(EquipmentsType.CLOTHES);
         this._cloth.x = 6;
         this._cloth.y = 125;
         this._detailInfoPane.addChild(this._cloth);
         this._necklace = new EquipmentSlot(EquipmentsType.NECKLACE);
         this._necklace.x = 5;
         this._necklace.y = 185;
         this._detailInfoPane.addChild(this._necklace);
         this._appleLabel = new Label(Globalization.getString("hero.11"));
         this._appleLabel.x = 17;
         this._appleLabel.y = 258;
         this._apple1 = new Slot();
         this._apple1.x = 17;
         this._apple1.y = 243;
         this._detailInfoPane.addChild(this._apple1);
         this._apple2 = new Slot();
         this._apple2.x = this._apple1.x + 60;
         this._apple2.y = 243;
         this._detailInfoPane.addChild(this._apple2);
         this._apple3 = new Slot();
         this._apple3.x = this._apple2.x + 60;
         this._apple3.y = 243;
         this._detailInfoPane.addChild(this._apple3);
         this._apple4 = new Slot();
         this._apple4.x = this._apple3.x + 60;
         this._apple4.y = 243;
         this._detailInfoPane.addChild(this._apple4);
         var _loc3_:UISkin = UIManager.getUISkin("hero_heart_preciouse");
         _loc3_.x = 153;
         _loc3_.y = 26;
         this._detailInfoPane.addChild(_loc3_);
         this._label_haogan_lv = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this._label_haogan_lv.autoSize = "center";
         this._label_haogan_lv.x = 164;
         this._label_haogan_lv.y = 26;
         this._label_haogan_lv.width = 60;
         this._detailInfoPane.addChild(this._label_haogan_lv);
         this._goodWillToolTipArea = new ToolTipArea(66,44);
         this._goodWillToolTipArea.x = 153;
         this._goodWillToolTipArea.y = 26;
         this._detailInfoPane.addChild(this._goodWillToolTipArea);
         this._heroNatureSkillSt = new HeroNatureSkillSlot();
         this._heroNatureSkillSt.x = 170;
         this._heroNatureSkillSt.y = 56;
         this._heroNatureSkillSt.visible = false;
         this._detailInfoPane.addChild(this._heroNatureSkillSt);
         this.demonIcon = new SpiritSkillSlot();
         this.demonIcon.x = 75;
         this.demonIcon.y = 40;
         this.demonIcon.visible = false;
         this._detailInfoPane.addChild(this.demonIcon);
         this._equip = new EquipmentSlot(EquipmentsType.WEAPON);
         this._equip.x = 219;
         this._equip.y = 5;
         this._detailInfoPane.addChild(this._equip);
         this._ring = new EquipmentSlot(EquipmentsType.RING);
         this._ring.x = 219;
         this._ring.y = 65;
         this._detailInfoPane.addChild(this._ring);
         this._book = new EquipmentSlot(EquipmentsType.BOOK);
         this._book.x = 219;
         this._book.y = 125;
         this._detailInfoPane.addChild(this._book);
         this._dress = new FashionDressSlot(EquipmentsType.DRESS);
         this._dress.x = 219;
         this._dress.y = 187;
         this._detailInfoPane.addChild(this._dress);
         this._treasure1 = new TreasureSlot(EquipmentsType.TREASURE_1);
         this._treasure1.x = 6;
         this._treasure1.y = 33;
         this._treasure3 = new TreasureSlot(EquipmentsType.TREASURE_3);
         this._treasure3.x = 6;
         this._treasure3.y = 93;
         this._treasure5 = new TreasureSlot(EquipmentsType.TREASURE_5);
         this._treasure5.x = 6;
         this._treasure5.y = 153;
         this._treasure2 = new TreasureSlot(EquipmentsType.TREASURE_2);
         this._treasure2.x = 219;
         this._treasure2.y = 33;
         this._treasure4 = new TreasureSlot(EquipmentsType.TREASURE_4);
         this._treasure4.x = 219;
         this._treasure4.y = 93;
         this._treasure6 = new TreasureSlot(EquipmentsType.TREASURE_6);
         this._treasure6.x = 219;
         this._treasure6.y = 153;
         this._detailInfoPane.addChild(this._treasure1);
         this._detailInfoPane.addChild(this._treasure2);
         this._detailInfoPane.addChild(this._treasure3);
         this._detailInfoPane.addChild(this._treasure4);
         this._detailInfoPane.addChild(this._treasure5);
         this._detailInfoPane.addChild(this._treasure6);
         this._elementSlot1 = new ElementSlot(EquipmentsType.ELEMENT_1,UIManager.getUISkin("elementAttack"));
         this._elementSlot1.x = 6;
         this._elementSlot1.y = 5;
         this._elementSlot2 = new ElementSlot(EquipmentsType.ELEMENT_2,UIManager.getUISkin("elementDefend"));
         this._elementSlot2.x = 219;
         this._elementSlot2.y = 5;
         this._elementSlot3 = new ElementSlot(EquipmentsType.ELEMENT_3,UIManager.getUISkin("elementDefend"));
         this._elementSlot3.x = 6;
         this._elementSlot3.y = 65;
         this._elementSlot4 = new ElementSlot(EquipmentsType.ELEMENT_4,UIManager.getUISkin("elementDefend"));
         this._elementSlot4.x = 219;
         this._elementSlot4.y = 65;
         this._elementSlot5 = new ElementSlot(EquipmentsType.ELEMENT_5,UIManager.getUISkin("elementDefend"));
         this._elementSlot5.x = 6;
         this._elementSlot5.y = 125;
         this._elementSlot6 = new ElementSlot(EquipmentsType.ELEMENT_6,UIManager.getUISkin("elementLife"));
         this._elementSlot6.x = 219;
         this._elementSlot6.y = 125;
         this._elementSlot7 = new ElementSlot(EquipmentsType.ELEMENT_7,UIManager.getUISkin("elementSkill"));
         this._elementSlot7.x = 6;
         this._elementSlot7.y = 185;
         this._elementSlot8 = new ElementSlot(EquipmentsType.ELEMENT_8,UIManager.getUISkin("elementSkill"));
         this._elementSlot8.x = 219;
         this._elementSlot8.y = 185;
         this._detailInfoPane.addChild(this._elementSlot1);
         this._detailInfoPane.addChild(this._elementSlot2);
         this._detailInfoPane.addChild(this._elementSlot3);
         this._detailInfoPane.addChild(this._elementSlot4);
         this._detailInfoPane.addChild(this._elementSlot5);
         this._detailInfoPane.addChild(this._elementSlot6);
         this._detailInfoPane.addChild(this._elementSlot7);
         this._detailInfoPane.addChild(this._elementSlot8);
         this._infoMC = new HeroDetailnfoMC();
         this._infoMC.x = 402;
         this._infoMC.y = 29;
         addChild(this._infoMC);
      }
      
      private function changePageHandler(param1:PageNavigatorEvent) : void
      {
         this.refreshHeroList();
      }
      
      public function setData(param1:Object, param2:OtherHeroesGroupData) : void
      {
         this._heroesData = param2;
         if(param2 == null)
         {
            return;
         }
         this._pageBtn.init(1,Math.ceil(param2.list.length / this.PAGENUM));
      }
      
      public function showPanel() : void
      {
         if(!this._selectHero)
         {
            this.refreshHeroList();
            this._heroBox.getChildByName(OtherHeroData(this._heroesData.list[0]).hid.toString()).dispatchEvent(new MouseEvent(MouseEvent.CLICK));
         }
      }
      
      private function refreshHeroList() : void
      {
         var _loc1_:* = null;
         var _loc2_:* = null;
         this._heroBox.dispose();
         var _loc3_:int = (this._pageBtn.currentPage - 1) * this.PAGENUM;
         var _loc4_:int = this._pageBtn.currentPage * this.PAGENUM;
         while(_loc3_ < _loc4_)
         {
            _loc1_ = this._heroesData.list[_loc3_];
            if(_loc1_)
            {
               _loc2_ = new PersonSlot();
               _loc2_.name = HeroData(_loc1_).hid.toString();
               _loc2_.setItem(_loc1_,false);
               _loc2_.setSize(50,50);
               _loc2_.addEventListener(MouseEvent.CLICK,this.clickHero_Handler);
               if(this._selectHero == _loc1_.hid)
               {
                  _loc2_.filters = [FilterLib.glow_inner_0xFF9900];
               }
               this._heroBox.addChild(_loc2_);
            }
            _loc3_++;
         }
      }
      
      private function clickHero_Handler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:DisplayObject = this._heroBox.getChildByName(this._selectHero.toString());
         this._selectHero && _loc2_ && (_loc2_.filters = []);
         param1.currentTarget.filters = [FilterLib.glow_inner_0xFF9900];
         var _loc3_:OtherHeroData = this._heroesData.getHeroDataByHeroID(int(param1.currentTarget.name));
         this._isRole = _loc3_.isRole;
         this._selectHero = _loc3_.hid;
         this.setEquipData(_loc3_);
         this.setInfo(_loc3_);
         if(this.isEquipPane)
         {
            this._dress.visible = true;
            this._equip.y = 5;
            this._ring.y = 65;
            this._book.y = 125;
         }
         else
         {
            this._dress.visible = false;
         }
      }
      
      private function setEquipData(param1:HeroData) : void
      {
         var curNatureId:int = 0;
         var xmlSkillUp:XML = null;
         var equipSpiritData:Object = null;
         var xml:XML = null;
         var spiritData:SpiritData = null;
         var data:HeroData = param1;
         this.showIcon(this._hat,data.getEquipmentAt(EquipmentsType.HAT));
         this.showIcon(this._cloak,data.getEquipmentAt(EquipmentsType.CLOAK));
         this.showIcon(this._equip,data.getEquipmentAt(EquipmentsType.WEAPON));
         this.showIcon(this._cloth,data.getEquipmentAt(EquipmentsType.CLOTHES));
         this.showIcon(this._book,data.getEquipmentAt(EquipmentsType.BOOK));
         this.showIcon(this._ring,data.getEquipmentAt(EquipmentsType.RING));
         this.showIcon(this._necklace,data.getEquipmentAt(EquipmentsType.NECKLACE));
         this.showIcon(this._treasure1,data.getTreasureAt(EquipmentsType.TREASURE_1));
         this.showIcon(this._treasure2,data.getTreasureAt(EquipmentsType.TREASURE_2));
         this.showIcon(this._treasure3,data.getTreasureAt(EquipmentsType.TREASURE_3));
         this.showIcon(this._treasure4,data.getTreasureAt(EquipmentsType.TREASURE_4));
         this.showIcon(this._treasure5,data.getTreasureAt(EquipmentsType.TREASURE_5));
         this.showIcon(this._treasure6,data.getTreasureAt(EquipmentsType.TREASURE_6));
         this.showIcon(this._elementSlot1,data.getElementAt(EquipmentsType.ELEMENT_1));
         this.showIcon(this._elementSlot2,data.getElementAt(EquipmentsType.ELEMENT_2));
         this.showIcon(this._elementSlot3,data.getElementAt(EquipmentsType.ELEMENT_3));
         this.showIcon(this._elementSlot4,data.getElementAt(EquipmentsType.ELEMENT_4));
         this.showIcon(this._elementSlot5,data.getElementAt(EquipmentsType.ELEMENT_5));
         this.showIcon(this._elementSlot6,data.getElementAt(EquipmentsType.ELEMENT_6));
         this.showIcon(this._elementSlot7,data.getElementAt(EquipmentsType.ELEMENT_7));
         this.showIcon(this._elementSlot8,data.getElementAt(EquipmentsType.ELEMENT_8));
         this._dress.clearInfo();
         data.hasDress && this.showIcon(this._dress,data.dressList[0]);
         this._apple1.visible = Boolean(data.getFruitAt(0));
         this._apple2.visible = Boolean(data.getFruitAt(1));
         this._apple3.visible = Boolean(data.getFruitAt(2));
         this._apple4.visible = Boolean(data.getFruitAt(3));
         this._appleLabel.visible = Boolean(this._apple1.visible) || Boolean(this._apple2.visible) || Boolean(this._apple3.visible) || Boolean(this._apple4.visible);
         this.showIcon(this._apple1,data.getFruitAt(0));
         this.showIcon(this._apple2,data.getFruitAt(1));
         this.showIcon(this._apple3,data.getFruitAt(2));
         this.showIcon(this._apple4,data.getFruitAt(3));
         if(MainData.getInstance().manlyData.judeAfterTwoManlyHero(data.htid))
         {
            curNatureId = 0;
            if(data.skillLevel > 1)
            {
               xmlSkillUp = XmlManager.heroTalentUpXml.elements().(@heroId == data.htid)[0];
               curNatureId = int(data.skillLevel);
            }
            else
            {
               curNatureId = int(XmlManager.heroTemplete.children().(@htid == data.htid).attribute("talentId"));
            }
            if(this._curHeroNatureData != null)
            {
               this._curHeroNatureData = null;
            }
            this._curHeroNatureData = new HeroNatureSkillData();
            this._curHeroNatureData.setInfo(data.htid,curNatureId);
            this._heroNatureSkillSt.setData(this._curHeroNatureData);
            this._heroNatureSkillSt.visible = true;
         }
         else
         {
            this._heroNatureSkillSt.visible = false;
         }
         if(data.elveInfo != null)
         {
            if(data.elveInfo.elveTid != 0)
            {
               equipSpiritData = data.elveInfo;
               xml = SpiritManager.instance.getSpiritXml(String(equipSpiritData.elveTid));
               if(xml == null)
               {
                  this.demonIcon.setData(null);
                  this.demonIcon.visible = false;
               }
               else
               {
                  spiritData = new SpiritData(String(1),xml,equipSpiritData);
                  this.demonIcon.setData(spiritData);
                  this.demonIcon.visible = true;
               }
            }
            else
            {
               this.demonIcon.setData(null);
               this.demonIcon.visible = false;
            }
         }
         else
         {
            this.demonIcon.setData(null);
            this.demonIcon.visible = false;
         }
      }
      
      private function showGiftEffect(param1:Sprite, param2:String) : void
      {
         var _loc3_:Class = getDefinitionByName(param2) as Class;
         var _loc4_:* = new _loc3_();
         if(_loc4_ is MovieClip)
         {
            _loc4_.x = 17;
            _loc4_.y = 7;
         }
         else
         {
            _loc4_ = UIManager.getUISkin(param2);
         }
         if(_loc4_)
         {
            param1.addChild(_loc4_);
         }
      }
      
      private function showIcon(param1:Slot, param2:Item) : void
      {
         var _loc3_:* = null;
         _loc3_ = new SlotItem();
         _loc3_.item = param2;
         param1.setItem(_loc3_,false,false,false);
      }
      
      private function setInfo(param1:OtherHeroData) : void
      {
         var str:String;
         var tianfu:OtherHeroGiftInfoADT;
         var url:String;
         var roleManlyStr:String;
         var skill:HeroSkillInfoADT;
         var modelID:String = null;
         var roleManlyLv:int = 0;
         var hero:OtherHeroData = null;
         modelID = null;
         roleManlyLv = 0;
         hero = param1;
         if(hero.htid == this._heroesData.masterHtid)
         {
            hero.name = this._heroesData.uname;
         }
         this._infoMC.txt_name.text = hero.name;
         this._infoMC.txt_name.textColor = HeroDataUtil.indexHeroNameColor(hero.htid);
         this._infoMC.txt_level.text = hero.level.toString();
         if(hero.isRole)
         {
            this._infoMC.txt_rebirth.text = hero.transfer_num.toString();
            this._infoMC.label_rebirth.text = Globalization.getString("hero.34");
         }
         else
         {
            this._infoMC.label_rebirth.text = Globalization.getString("trainHero.21");
            this._infoMC.txt_rebirth.text = hero.rebirthNum.toString();
         }
         this._infoMC.txt_stren.text = Math.floor(hero.strength).toString();
         this._infoMC.strengthen_add_txt.text = "(" + NumberHelper.getNumberString(hero.baseStrength,0) + " + " + NumberHelper.getNumberString(hero.strengthAddValue,this.FIX) + ")";
         this._infoMC.txt_agile.text = Math.floor(hero.agile).toString();
         this._infoMC.agile_add_txt.text = "(" + NumberHelper.getNumberString(hero.baseAgile,0) + " + " + NumberHelper.getNumberString(hero.agileAddValue,this.FIX) + ")";
         this._infoMC.txt_intel.text = Math.floor(hero.intelligence).toString();
         this._infoMC.intelligence_add_txt.text = "(" + NumberHelper.getNumberString(hero.baseIntelligence,0) + " + " + NumberHelper.getNumberString(hero.intelligenceAddValue,this.FIX) + ")";
         this._progressBar.updateProgressByVal(hero.curHp,hero.maxHp);
         str = "HP " + hero.curHp + "/" + hero.maxHp;
         this.txt_progress.text = str;
         this._goodWillToolTipArea.tooltipClass = OtherHeroPreciouseTootip;
         this._goodWillToolTipArea.showString = hero;
         this._label_haogan_lv.text = "Lv." + hero.goodWil_lv.toString();
         this.removeUI();
         tianfu = hero.tianfu;
         this.showGiftEffect(this._infoMC.phyattack_mc,tianfu.stringOfAtt);
         this._infoMC.phyattack_mc.setToolTip(NumberHelper.getNumberString(tianfu.valueOfAtt,this.FIX_GIFT));
         this.showGiftEffect(this._infoMC.phydefend_mc,tianfu.stringOfAttDef);
         this._infoMC.phydefend_mc.setToolTip(NumberHelper.getNumberString(tianfu.valueOfAttDef,this.FIX_GIFT));
         this.showGiftEffect(this._infoMC.killattack_mc,tianfu.stringOfKill);
         this._infoMC.killattack_mc.setToolTip(NumberHelper.getNumberString(tianfu.valueOfKill,this.FIX_GIFT));
         this.showGiftEffect(this._infoMC.killdefend_mc,tianfu.stringOfKillDef);
         this._infoMC.killdefend_mc.setToolTip(NumberHelper.getNumberString(tianfu.valueOfKillDef,this.FIX_GIFT));
         this.showGiftEffect(this._infoMC.magicattack_mc,tianfu.stringOfMgi);
         this._infoMC.magicattack_mc.setToolTip(NumberHelper.getNumberString(tianfu.valueOfMgi,this.FIX_GIFT));
         this.showGiftEffect(this._infoMC.magicdefend_mc,tianfu.stringOfMgiDef);
         this._infoMC.magicdefend_mc.setToolTip(NumberHelper.getNumberString(tianfu.valueOfMgiDef,this.FIX_GIFT));
         new HeroStandAnimation();
         url = "";
         modelID = "";
         if(hero.imageDress > 0)
         {
            modelID = HeroImageDressADT.getImageDressMaterial(hero.imageDress,hero.htid);
         }
         else
         {
            modelID = HeroDataUtil.getHeroModelid(hero.htid);
         }
         url = modelID + ".swf";
         Core.dataLib.load([UrlManager.getHeroModelSWF(url)],function loadedHandler():void
         {
            if(isGC)
            {
               return;
            }
            _body.clear();
            _body.setData(new (getDefinitionByName(modelID + "_stand") as Class)());
         });
         roleManlyLv = int(hero.roleManlyLv);
         roleManlyStr = UrlManager.getHeroModelSWF("roleManlyEffect" + roleManlyLv + ".swf");
         if(Boolean(hero.isRole) && roleManlyLv > 0)
         {
            Core.dataLib.load([roleManlyStr],function loadedHandler():void
            {
               if(isGC)
               {
                  return;
               }
               if(!hero.isRole)
               {
                  return;
               }
               _roleManlyMC.clear();
               _roleManlyBottomMC.clear();
               var _loc1_:Array = HeroDataUtil.getRoleManlyEffectArr(roleManlyLv);
               _roleManlyMC.setData(new (getDefinitionByName(_loc1_[0]) as Class)());
               _roleManlyBottomMC.setData(new (getDefinitionByName(_loc1_[1]) as Class)());
            });
         }
         else
         {
            this._roleManlyMC.clear();
            this._roleManlyBottomMC.clear();
         }
         skill = hero.skillInfo;
         this._infoMC.generalskill_mc.tooltipClass = skillTooltip;
         this._infoMC.angerskill_mc.tooltipClass = skillTooltip;
         if(skill.nomalSkill.name)
         {
            this._infoMC.txt_skill1.text = skill.nomalSkill.name;
            this._infoMC.generalskill_mc.showString = skill.nomalSkill;
         }
         else
         {
            this._infoMC.generalskill_mc.showString = null;
            this._infoMC.txt_skill1.text = Globalization.getString("user.8");
         }
         if(skill.killSkill.name)
         {
            this._infoMC.txt_skill2.text = skill.killSkill.name;
            this._infoMC.angerskill_mc.showString = skill.killSkill;
         }
         else
         {
            this._infoMC.angerskill_mc.showString = null;
            this._infoMC.txt_skill2.text = Globalization.getString("user.8");
         }
      }
      
      public function removeUI() : void
      {
         this._infoMC.phyattack_mc.numChildren && this._infoMC.phyattack_mc.removeChildAt(0);
         this._infoMC.phydefend_mc.numChildren && this._infoMC.phydefend_mc.removeChildAt(0);
         this._infoMC.killattack_mc.numChildren && this._infoMC.killattack_mc.removeChildAt(0);
         this._infoMC.killdefend_mc.numChildren && this._infoMC.killdefend_mc.removeChildAt(0);
         this._infoMC.magicattack_mc.numChildren && this._infoMC.magicattack_mc.removeChildAt(0);
         this._infoMC.magicdefend_mc.numChildren && this._infoMC.magicdefend_mc.removeChildAt(0);
      }
      
      public function setTreasureVisible(param1:Boolean) : void
      {
         this._treasure1.visible = param1;
         this._treasure2.visible = param1;
         this._treasure3.visible = param1;
         this._treasure4.visible = param1;
         this._treasure5.visible = param1;
         this._treasure6.visible = param1;
      }
      
      public function setEquimentVisible(param1:Boolean) : void
      {
         this._hat.visible = param1;
         this._cloak.visible = param1;
         this._cloth.visible = param1;
         this._necklace.visible = param1;
         this._equip.visible = param1;
         this._book.visible = param1;
         this._ring.visible = param1;
         this._dress.visible = param1;
         this.isEquipPane = param1;
         if(this._isRole && this.isEquipPane)
         {
            this._dress.visible = true;
            this._equip.y = 5;
            this._ring.y = 65;
            this._book.y = 125;
         }
         else
         {
            this._dress.visible = false;
            this._equip.y = 32;
            this._ring.y = 92;
            this._book.y = 152;
         }
      }
      
      public function setElementVisible(param1:Boolean) : void
      {
         this._elementSlot1.visible = param1;
         this._elementSlot2.visible = param1;
         this._elementSlot3.visible = param1;
         this._elementSlot4.visible = param1;
         this._elementSlot5.visible = param1;
         this._elementSlot6.visible = param1;
         this._elementSlot7.visible = param1;
         this._elementSlot8.visible = param1;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this.isGC = true;
      }
   }
}

