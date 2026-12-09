package
{
   import game.data.MainData;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroDetailDataForWatch;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.seeObjectInfo.command.OtherHeroGiftInfoADT;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.equipList.HeroStandAnimationWithToolTip;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.propertyInfo.TipAbleLabel;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.roleHeroTransfor.NumberHelper;
   import game.modules.user.view.HeroNatureSkillData;
   import game.modules.user.view.HeroNatureSkillSlot;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import mmo.ui.control.slot.SlotTemplete;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class HeroInfoWindow extends PopUpWindow
   {
      
      private var lblLevel:Label;
      
      private var lblName:Label;
      
      private var lblChangeDes:Label;
      
      private var heroAnimation:HeroStandAnimationWithToolTip;
      
      private var lblStr:Label;
      
      private var lblAgi:Label;
      
      private var lblInt:Label;
      
      private var pa:TipAbleLabel;
      
      private var pd:TipAbleLabel;
      
      private var ka:TipAbleLabel;
      
      private var kd:TipAbleLabel;
      
      private var ma:TipAbleLabel;
      
      private var md:TipAbleLabel;
      
      private var lblSkill1Des:Label;
      
      private var lblSkill1Name:Label;
      
      private var lblSkill2Des:Label;
      
      private var lblSkill2Name:Label;
      
      private var slotTemp1:SlotTemplete;
      
      private var slotTemp2:SlotTemplete;
      
      private var slotTemp3:SlotTemplete;
      
      private var slot1:Slot;
      
      private var slot2:Slot;
      
      private var slot3:Slot;
      
      private var icoSkill1:Icon;
      
      private var icoSkill2:Icon;
      
      private var slots:Array;
      
      private var slotTemps:Array;
      
      private var _heroNatureSkillSt:HeroNatureSkillSlot;
      
      private var _curHeroNatureData:HeroNatureSkillData;
      
      public function HeroInfoWindow()
      {
         super(515,375);
         title = Globalization.getString("HeroInfoModule.1");
         this.initUI();
      }
      
      override public function show(param1:Object) : void
      {
         var _loc2_:HeroDetailDataForWatch = null;
         if(param1 is int)
         {
            _loc2_ = new HeroDetailDataForWatch({"htid":param1});
            this.setContent(_loc2_);
         }
         else
         {
            this.setContent(HeroDetailDataForWatch(param1));
         }
      }
      
      private function setContent(param1:HeroDetailDataForWatch) : void
      {
         var gift:OtherHeroGiftInfoADT;
         var demonFruit:Array;
         var slt:Slot = null;
         var len:uint = 0;
         var i:int = 0;
         var curItem:Item = null;
         var slotItem:SlotItem = null;
         var curNatureId:int = 0;
         var xmlSkillUp:XML = null;
         var hero:HeroDetailDataForWatch = param1;
         this.lblLevel.text = "Lv." + hero.level;
         this.lblName.text = hero.name;
         if(hero.isRole)
         {
            this.lblChangeDes.text = StringUtil.substitute(Globalization.getString("HeroInfoModule.2"),hero.transfer_num);
         }
         else
         {
            this.lblChangeDes.text = StringUtil.substitute(Globalization.getString("HeroInfoModule.3"),hero.rebirthNum);
         }
         this.lblStr.text = hero.strength.toString();
         this.lblAgi.text = hero.agile.toString();
         this.lblInt.text = hero.intelligence.toString();
         gift = hero.giftProperty;
         this.pa.value = NumberHelper.getNumberString(gift.valueOfAtt,3);
         this.pa.text = gift.stringOfAtt;
         this.pd.value = NumberHelper.getNumberString(gift.valueOfAttDef,3);
         this.pd.text = gift.stringOfAttDef;
         this.ka.value = NumberHelper.getNumberString(gift.valueOfKill,3);
         this.ka.text = gift.stringOfKill;
         this.kd.value = NumberHelper.getNumberString(gift.valueOfKillDef,3);
         this.kd.text = gift.stringOfKillDef;
         this.ma.value = NumberHelper.getNumberString(gift.valueOfMgi,3);
         this.ma.text = gift.stringOfMgi;
         this.md.value = NumberHelper.getNumberString(gift.valueOfMgiDef,3);
         this.md.text = gift.stringOfMgiDef;
         demonFruit = HeroDataUtil.indexHeroDevilApple(hero.htid);
         for each(slt in this.slots)
         {
            slt.visible = false;
         }
         if(demonFruit[0] != 0)
         {
            len = demonFruit.length;
            i = 0;
            while(i < len)
            {
               this.slotTemps[i].tempID = demonFruit[i];
               if(hero.devilFruitList.length > 0)
               {
                  curItem = ItemFactory.creatItem(hero.devilFruitList[0].data,false,false);
                  slotItem = new SlotItem();
                  slotItem.item = curItem;
                  slotItem.num = 1;
                  this.slots[i].setItem(slotItem,false,false,false,false);
               }
               else
               {
                  this.slots[i].setItem(this.slotTemps[i]);
               }
               this.slots[i].visible = true;
               i++;
            }
         }
         this.icoSkill1.setData(hero.skillInfo.nomalSkill.rangeIMGURL);
         this.lblSkill1Des.text = hero.skillInfo.nomalSkill.des;
         this.lblSkill1Name.text = hero.skillInfo.nomalSkill.name;
         this.icoSkill2.setData(hero.skillInfo.killSkill.rangeIMGURL);
         this.lblSkill2Des.text = hero.skillInfo.killSkill.des;
         this.lblSkill2Name.text = hero.skillInfo.killSkill.name;
         if(Boolean(hero.hasDress) && Boolean(hero.getDress().isChangeModel()) && hero.getDress().getHeroMaterialToByhtid(hero.htid) != "")
         {
            this.heroAnimation.refreshWithSWFName(hero.getDress().getHeroMaterialToByhtid(hero.htid),hero.htid);
         }
         else
         {
            this.heroAnimation.refresh(hero.htid);
         }
         if(MainData.getInstance().manlyData.judeAfterTwoManlyHero(hero.htid))
         {
            curNatureId = 0;
            if(hero.skillLevel > 1)
            {
               xmlSkillUp = XmlManager.heroTalentUpXml.elements().(@heroId == hero.htid)[0];
               curNatureId = int(xmlSkillUp.@["idLevel_" + String(hero.skillLevel)]);
            }
            else
            {
               curNatureId = int(XmlManager.heroTemplete.children().(@htid == hero.htid).attribute("talentId"));
            }
            if(this._curHeroNatureData != null)
            {
               this._curHeroNatureData = null;
            }
            this._curHeroNatureData = new HeroNatureSkillData();
            this._curHeroNatureData.setInfo(hero.htid,curNatureId);
            this._heroNatureSkillSt.setData(this._curHeroNatureData);
            this._heroNatureSkillSt.visible = true;
         }
         else
         {
            this._heroNatureSkillSt.visible = false;
         }
      }
      
      private function initUI() : void
      {
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.width = 185;
         _loc1_.height = 320;
         _loc1_.x = 10;
         _loc1_.y = 28;
         addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("title_bg_2");
         _loc2_.width = 70;
         _loc2_.x = _loc1_.width + 10;
         _loc2_.y = 30;
         addChild(_loc2_);
         var _loc3_:Label = new Label(Globalization.getString("HeroInfoModule.4"),TextFormatLib.format_0xebce82_12px);
         _loc3_.x = 10 + _loc2_.x;
         _loc3_.y = 4 + _loc2_.y;
         addChild(_loc3_);
         var _loc4_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc4_.width = 285;
         _loc4_.height = 20;
         _loc4_.x = 5 + _loc2_.x;
         _loc4_.y = _loc2_.y + 25;
         addChild(_loc4_);
         var _loc5_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc5_.width = 285;
         _loc5_.height = 20;
         _loc5_.x = _loc4_.x;
         _loc5_.y = _loc4_.y + 40;
         addChild(_loc5_);
         var _loc6_:Label = new Label(Globalization.getString("HeroInfoModule.5"),TextFormatLib.format_0xFFB932_12px);
         _loc6_.x = _loc2_.x + 20;
         _loc6_.y = _loc4_.y;
         addChild(_loc6_);
         this.lblStr = new Label("",TextFormatLib.format_0xfff5ce_12px_verdana);
         this.lblStr.x = _loc6_.x + 63;
         this.lblStr.y = _loc6_.y;
         addChild(this.lblStr);
         var _loc7_:Label = new Label(Globalization.getString("HeroInfoModule.6"),TextFormatLib.format_0xFFB932_12px);
         _loc7_.x = _loc2_.x + 20;
         _loc7_.y = _loc6_.y + 20;
         addChild(_loc7_);
         this.lblAgi = new Label("",TextFormatLib.format_0xfff5ce_12px_verdana);
         this.lblAgi.x = _loc6_.x + 63;
         this.lblAgi.y = _loc7_.y;
         addChild(this.lblAgi);
         var _loc8_:Label = new Label(Globalization.getString("HeroInfoModule.7"),TextFormatLib.format_0xFFB932_12px);
         _loc8_.x = _loc2_.x + 20;
         _loc8_.y = _loc7_.y + 20;
         addChild(_loc8_);
         this.lblInt = new Label("",TextFormatLib.format_0xfff5ce_12px_verdana);
         this.lblInt.x = _loc6_.x + 63;
         this.lblInt.y = _loc8_.y;
         addChild(this.lblInt);
         var _loc9_:UISkin = UIManager.getUISkin("title_bg_2");
         _loc9_.width = 70;
         _loc9_.x = _loc1_.width + 10;
         _loc9_.y = _loc2_.y + 90;
         addChild(_loc9_);
         var _loc10_:Label = new Label(Globalization.getString("HeroInfoModule.8"),TextFormatLib.format_0xebce82_12px);
         _loc10_.x = 10 + _loc9_.x;
         _loc10_.y = 4 + _loc9_.y;
         addChild(_loc10_);
         var _loc11_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc11_.width = 285;
         _loc11_.height = 20;
         _loc11_.x = 5 + _loc2_.x;
         _loc11_.y = _loc9_.y + _loc9_.height;
         addChild(_loc11_);
         var _loc12_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc12_.width = 285;
         _loc12_.height = 20;
         _loc12_.x = _loc11_.x;
         _loc12_.y = _loc11_.y + 40;
         addChild(_loc12_);
         var _loc13_:Label = new Label(Globalization.getString("HeroInfoModule.9"),TextFormatLib.format_0xFFB932_12px);
         _loc13_.x = _loc11_.x + 20;
         _loc13_.y = _loc11_.y;
         addChild(_loc13_);
         this.pa = new TipAbleLabel();
         this.pa.x = _loc13_.x + 41;
         this.pa.y = _loc13_.y;
         addChild(this.pa);
         var _loc14_:Label = new Label(Globalization.getString("HeroInfoModule.10"),TextFormatLib.format_0xFFB932_12px);
         _loc14_.x = _loc13_.x + 90;
         _loc14_.y = _loc11_.y;
         addChild(_loc14_);
         this.pd = new TipAbleLabel();
         this.pd.x = _loc14_.x + 41;
         this.pd.y = _loc13_.y;
         addChild(this.pd);
         var _loc15_:Label = new Label(Globalization.getString("HeroInfoModule.11"),TextFormatLib.format_0xFFB932_12px);
         _loc15_.x = _loc13_.x;
         _loc15_.y = _loc14_.y + 20;
         addChild(_loc15_);
         this.ka = new TipAbleLabel();
         this.ka.x = _loc15_.x + 41;
         this.ka.y = _loc15_.y;
         addChild(this.ka);
         var _loc16_:Label = new Label(Globalization.getString("HeroInfoModule.12"),TextFormatLib.format_0xFFB932_12px);
         _loc16_.x = _loc13_.x + 90;
         _loc16_.y = _loc14_.y + 20;
         addChild(_loc16_);
         this.kd = new TipAbleLabel();
         this.kd.x = _loc16_.x + 41;
         this.kd.y = _loc15_.y;
         addChild(this.kd);
         var _loc17_:Label = new Label(Globalization.getString("HeroInfoModule.13"),TextFormatLib.format_0xFFB932_12px);
         _loc17_.x = _loc13_.x;
         _loc17_.y = _loc14_.y + 40;
         addChild(_loc17_);
         this.ma = new TipAbleLabel();
         this.ma.x = _loc17_.x + 41;
         this.ma.y = _loc17_.y;
         addChild(this.ma);
         var _loc18_:Label = new Label(Globalization.getString("HeroInfoModule.14"),TextFormatLib.format_0xFFB932_12px);
         _loc18_.x = _loc13_.x + 90;
         _loc18_.y = _loc14_.y + 40;
         addChild(_loc18_);
         this.md = new TipAbleLabel();
         this.md.x = _loc18_.x + 41;
         this.md.y = _loc17_.y;
         addChild(this.md);
         var _loc19_:UISkin = UIManager.getUISkin("title_bg_2");
         _loc19_.width = 70;
         _loc19_.x = _loc1_.width + 10;
         _loc19_.y = _loc9_.y + 90;
         addChild(_loc19_);
         var _loc20_:Label = new Label(Globalization.getString("HeroInfoModule.15"),TextFormatLib.format_0xebce82_12px);
         _loc20_.x = 10 + _loc19_.x;
         _loc20_.y = 4 + _loc19_.y;
         addChild(_loc20_);
         var _loc21_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc21_.width = 285;
         _loc21_.height = 50;
         _loc21_.x = 5 + _loc2_.x;
         _loc21_.y = _loc19_.y + _loc19_.height;
         addChild(_loc21_);
         this.icoSkill1 = new Icon();
         this.icoSkill1.x = 10 + _loc21_.x;
         this.icoSkill1.y = 3 + _loc21_.y;
         addChild(this.icoSkill1);
         this.lblSkill1Des = new Label("",TextFormatLib.format_0xFFF5CE_12px);
         this.lblSkill1Des.x = 50 + _loc21_.x;
         this.lblSkill1Des.y = _loc21_.y + 2;
         this.lblSkill1Des.multiline = true;
         this.lblSkill1Des.width = 250;
         this.lblSkill1Des.wordWrap = true;
         addChild(this.lblSkill1Des);
         this.lblSkill1Name = new Label("",TextFormatLib.format_0xFFB932_12px);
         this.lblSkill1Name.autoSize = "center";
         this.lblSkill1Name.x = _loc21_.x - 18;
         this.lblSkill1Name.y = _loc21_.y + 31;
         this.lblSkill1Name.width = 86;
         addChild(this.lblSkill1Name);
         var _loc22_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc22_.width = 285;
         _loc22_.height = 50;
         _loc22_.x = _loc21_.x;
         _loc22_.y = _loc21_.y + 60;
         addChild(_loc22_);
         this.icoSkill2 = new Icon();
         this.icoSkill2.x = 10 + _loc22_.x;
         this.icoSkill2.y = 3 + _loc22_.y;
         addChild(this.icoSkill2);
         this.lblSkill2Des = new Label("",TextFormatLib.format_0xFFF5CE_12px);
         this.lblSkill2Des.x = 50 + _loc22_.x;
         this.lblSkill2Des.y = _loc22_.y + 2;
         this.lblSkill2Des.multiline = true;
         this.lblSkill2Des.width = 250;
         this.lblSkill2Des.wordWrap = true;
         addChild(this.lblSkill2Des);
         this.lblSkill2Name = new Label("",TextFormatLib.format_0xFFB932_12px);
         this.lblSkill2Name.autoSize = "center";
         this.lblSkill2Name.x = _loc22_.x - 18;
         this.lblSkill2Name.y = _loc22_.y + 31;
         this.lblSkill2Name.width = 86;
         addChild(this.lblSkill2Name);
         this.heroAnimation = new HeroStandAnimationWithToolTip();
         this.heroAnimation.x = 45;
         this.heroAnimation.y = 50;
         addChild(this.heroAnimation);
         this._heroNatureSkillSt = new HeroNatureSkillSlot();
         this._heroNatureSkillSt.x = 150;
         this._heroNatureSkillSt.y = 66;
         this._heroNatureSkillSt.visible = false;
         addChild(this._heroNatureSkillSt);
         this.lblLevel = new Label("",TextFormatLib.format_0xffb932_12px_verdana);
         this.lblLevel.x = 45;
         this.lblLevel.y = 50;
         addChild(this.lblLevel);
         this.lblChangeDes = new Label("",TextFormatLib.format_0x00FF00_12px);
         this.lblChangeDes.x = 45;
         this.lblChangeDes.y = 70;
         this.lblName = new Label("",TextFormatLib.format_0xffb932_12px);
         this.lblName.x = 95;
         this.lblName.y = 50;
         addChild(this.lblName);
         this.slot1 = new Slot();
         this.slot1.x = 20;
         this.slot1.y = 285;
         this.slotTemp1 = new SlotTemplete();
         this.slot1.setItem(this.slotTemp1);
         this.slot2 = new Slot();
         this.slot2.x = 75;
         this.slot2.y = 285;
         this.slotTemp2 = new SlotTemplete();
         this.slot2.setItem(this.slotTemp2);
         this.slot3 = new Slot();
         this.slot3.x = 135;
         this.slot3.y = 285;
         this.slotTemp3 = new SlotTemplete();
         this.slot3.setItem(this.slotTemp3);
         this.slots = new Array();
         this.slots.push(this.slot1);
         this.slots.push(this.slot2);
         this.slots.push(this.slot3);
         this.slotTemps = new Array();
         this.slotTemps.push(this.slotTemp1);
         this.slotTemps.push(this.slotTemp2);
         this.slotTemps.push(this.slotTemp3);
         addChild(this.slot1);
         addChild(this.slot2);
         addChild(this.slot3);
      }
   }
}

