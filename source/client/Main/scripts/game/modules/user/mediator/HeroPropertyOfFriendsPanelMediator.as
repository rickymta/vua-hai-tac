package game.modules.user.mediator
{
   import com.greensock.TweenLite;
   import com.greensock.TweenMax;
   import flash.display.Bitmap;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.geom.Point;
   import game.Environment;
   import game.data.MainData;
   import game.data.dressRoom.HeroImageDressADT;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroDetailData;
   import game.data.group.HeroGiftInfoADT;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.data.spirit.SpiritData;
   import game.events.SlotEvent;
   import game.items.ItemManager;
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.interfaces.IDressInterface;
   import game.items.framework.interfaces.IElementInterface;
   import game.items.framework.interfaces.IEquipmentInterface;
   import game.items.framework.interfaces.IPartnerDress;
   import game.items.framework.interfaces.ITreasureInterface;
   import game.items.framework.items.ElementItem;
   import game.items.framework.items.Equipment;
   import game.items.framework.items.FashionDress;
   import game.items.framework.items.Item;
   import game.items.framework.items.PartnerDress;
   import game.items.framework.items.TreasureItem;
   import game.items.framework.templates.Template_Dress;
   import game.items.framework.templates.Template_Element;
   import game.items.framework.templates.Template_Equipment;
   import game.items.framework.templates.Template_Treasure;
   import game.manager.AssetManager;
   import game.manager.KeyboardManager;
   import game.manager.XmlManager;
   import game.modules.bag.mediator.BagMenuLabelType;
   import game.modules.user.command.RidePetCommande;
   import game.modules.user.event.HeroesInfoPanelSlotEvent;
   import game.modules.user.model.AutoLoadSwfAnimationADT;
   import game.modules.user.model.RequestEquipItemADT;
   import game.modules.user.model.RequestUnEquipADT;
   import game.modules.user.view.DemonChoosePanel;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.ChangeChothQuickly.ChangeChothQuicklyComponent;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.friut.DevilFruitChoosePanel;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.learnSkill.skillTooltip;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.precious.PreciousTooltip;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.roleHeroTransfor.NumberHelper;
   import game.modules.user.view.HeroInfoWindowControlersUI;
   import game.modules.user.view.HeroNatureSkillData;
   import game.modules.user.view.HeroNatureSkillWin;
   import game.modules.user.view.PillExpPanel;
   import game.modules.user.view.RoleFriendsHeroesBoard;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.xmlParsers.affix.AffixManager;
   import game.xmlParsers.affix.IAffix;
   import game.xmlParsers.upgrade.UpgradeManager;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.infoMC.IconInfoMC;
   import mmo.ui.control.menu.Menu;
   import mmo.ui.control.slot.ElementSlot;
   import mmo.ui.control.slot.EquipmentSlot;
   import mmo.ui.control.slot.FashionDressSlot;
   import mmo.ui.control.slot.PartnerDressSlot;
   import mmo.ui.control.slot.SlotItem;
   import mmo.ui.control.slot.TreasureSlot;
   import mmo.ui.event.ListEvent;
   import mmo.utils.AutoLoadMovieClip;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import util.ChineseString;
   import util.Globalization;
   import util.HTMLForTextField;
   import util.openModule;
   
   public class HeroPropertyOfFriendsPanelMediator extends Mediator
   {
      
      public static const NAME:String = "HeroPropertyOfFriendsPanelMediator";
      
      private var _currentHeroId:uint;
      
      private var _currentSlot:EquipmentSlot;
      
      private var _fashionRoomData:Object = new Object();
      
      private const FIX:int = 4;
      
      private var _view:HeroInfoWindowControlersUI;
      
      private var _transFormAnimation:AutoLoadMovieClip;
      
      private var _rebirthAnimation:AutoLoadMovieClip;
      
      private var _pillExpPanel:PillExpPanel;
      
      public var isSendFashion:Boolean = true;
      
      private var curHeroNatureData:HeroNatureSkillData;
      
      public function HeroPropertyOfFriendsPanelMediator()
      {
         super(NAME);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [HeroesInfoMediator.REFRESH_HERO_PREPERTY,OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step17),NoticeConst.HIDE_CHOOSE_DEVIL_FRUIT_UI,NoticeConst.UPDATE_HEROES_PANEL,NoticeConst.SC_HERO_REBIRTH,NoticeConst.HERO_LEARN_TRANSER_ROLE_HERO_SUCCESS,NoticeConst.HERO_LEARN_SKILL_REFRESH,HeroesInfoMediator.REFRESH_HERO_SELECTES_CHANGE,NoticeConst.EXTEND_MAX_RECRUIT_HERO_NUM_SUCCESS,NoticeConst.SC_OPENDAIMONAPPLEBYITEM,NoticeConst.SC_FASHION_INFO_UPDATA,NoticeConst.SC_PILL_EXP];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var model:HeroDetailData = null;
         var mainPain:RoleFriendsHeroesBoard = null;
         var obj:Object = null;
         var expid2:int = 0;
         var need2:uint = 0;
         var adt1:AutoLoadSwfAnimationADT = null;
         var adt:AutoLoadSwfAnimationADT = null;
         var unRefreshProperty:Boolean = false;
         var talentId:int = 0;
         var xmlSkillUp:XML = null;
         var curSpirtData:SpiritData = null;
         var demonSkillData:SpiritData = null;
         var expid:int = 0;
         var need:uint = 0;
         var imageDress:Array = null;
         var manlyLv:int = 0;
         var gift:HeroGiftInfoADT = null;
         var len:int = 0;
         var skillY:int = 0;
         var elementState1:ElementItem = null;
         var elementState2:ElementItem = null;
         var tempId:String = null;
         var dressMaterialName:String = null;
         var elementbodyList:String = null;
         var temp:Template_Element = null;
         var level:int = 0;
         var i:uint = 0;
         var value:int = 0;
         var affix:IAffix = null;
         var elementbodyList2:String = null;
         var temp2:Template_Element = null;
         var level2:int = 0;
         var i2:uint = 0;
         var value2:int = 0;
         var affix2:IAffix = null;
         var upComp:Function = null;
         var onComp:Function = null;
         var notification:INotification = param1;
         var selectedChange:Boolean = false;
         if(!this._view)
         {
            mainPain = this.getViewComponent() as RoleFriendsHeroesBoard;
            this._view = mainPain.controlUI;
         }
         switch(notification.getName())
         {
            case NoticeConst.EXTEND_MAX_RECRUIT_HERO_NUM_SUCCESS:
               this._view.currentHeroNumber.text = MainData.getInstance().groupData.numHeros() + "/" + MainData.getInstance().groupData.maxHeroNum;
               break;
            case NoticeConst.HERO_LEARN_SKILL_REFRESH:
               model = MainData.getInstance().groupData.indexHeroByid(this._currentHeroId);
               this._view.simpleSkillValue.text = model.skillInfo.nomalSkill.name;
               this._view.killSkillValue.text = model.skillInfo.killSkill.name;
               this._view.simpleSkillTipArea.showString = model.skillInfo.nomalSkill;
               this._view.killSkillTipArea.showString = model.skillInfo.killSkill;
               break;
            case NoticeConst.HERO_LEARN_TRANSER_ROLE_HERO_SUCCESS:
               if(MainData.getInstance().groupData.roleModle.transfer_num >= Environment.MAX_TRANSFER_NUM)
               {
                  this._view.transfer.transferBtn.enabled = false;
                  this._view.transfer.showDisableTip();
               }
               if(Boolean(this._view.parent) && this._view.parent.visible == true)
               {
                  adt1 = new AutoLoadSwfAnimationADT();
                  adt1.className = "role_transform_animation";
                  adt1.swfPath = "swfs/groupHero/role_transform_animation.swf";
                  if(this._view.heroStand.standMC)
                  {
                     adt1.stagePostion = this._view.heroStand.localToGlobal(new Point(this._view.heroStand.standMC.x,this._view.heroStand.standMC.y));
                  }
                  else
                  {
                     adt1.stagePostion = this._view.heroStand.localToGlobal(new Point(60,200));
                  }
                  sendNotification(NoticeConst.PLAY_AUTO_LOAD_SWF_ANIMATION,adt1);
               }
               break;
            case NoticeConst.HIDE_CHOOSE_DEVIL_FRUIT_UI:
               this._view.devilFruit.heroid = this._currentHeroId;
               PopUpCenter.removePopUp(DevilFruitChoosePanel.NAME);
               break;
            case NoticeConst.SC_OPENDAIMONAPPLEBYITEM:
               this._view.devilFruit.heroid = this._currentHeroId;
               break;
            case OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step17):
               this._view.transfer.transferBtn.enabled = MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step17);
               this._view.transfer.learnSkillBtn.enabled = MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step17);
               break;
            case NoticeConst.SC_HERO_REBIRTH:
               if(Boolean(this._view.parent) && this._view.parent.visible == true)
               {
                  adt = new AutoLoadSwfAnimationADT();
                  adt.className = "hero_rebirth_animation";
                  adt.swfPath = "swfs/groupHero/hero_rebirth_animation.swf";
                  if(this._view.heroStand.standMC)
                  {
                     adt.stagePostion = this._view.heroStand.localToGlobal(new Point(this._view.heroStand.standMC.x,this._view.heroStand.standMC.y));
                  }
                  else
                  {
                     adt.stagePostion = this._view.heroStand.localToGlobal(new Point(60,200));
                  }
                  sendNotification(NoticeConst.PLAY_AUTO_LOAD_SWF_ANIMATION,adt);
               }
            case HeroesInfoMediator.REFRESH_HERO_SELECTES_CHANGE:
               selectedChange = true;
            case HeroesInfoMediator.REFRESH_HERO_PREPERTY:
               if(this.isSendFashion)
               {
                  sendNotification(NoticeConst.CS_REQUEST_FASHION_ROOM);
                  this.isSendFashion = false;
               }
               unRefreshProperty = notification.getBody() as Boolean;
               Menu.hide();
               IconInfoMC.hide();
               if(notification.getBody() as uint > 0)
               {
                  this._currentHeroId = notification.getBody() as uint;
               }
               model = MainData.getInstance().groupData.indexHeroByid(this._currentHeroId);
               if(!model.isRole)
               {
                  if(this.curHeroNatureData != null)
                  {
                     this.curHeroNatureData = null;
                  }
                  talentId = 0;
                  talentId = int(XmlManager.heroTemplete.children().(@htid == model.htid).attribute("talentId"));
                  if(talentId != 0)
                  {
                     xmlSkillUp = XmlManager.heroTalentUpXml.elements().(@heroId == model.htid)[0];
                     if(model.skillLevel > 1)
                     {
                        talentId = int(xmlSkillUp.@["idLevel_" + String(model.skillLevel)]);
                     }
                     this.curHeroNatureData = new HeroNatureSkillData();
                     this.curHeroNatureData.setInfo(model.htid,talentId);
                     this._view.natureSkillIcon.setData(this.curHeroNatureData);
                     this._view.natureSkillIcon.addEventListener(MouseEvent.CLICK,this.natureSkillHandler);
                     this._view.natureSkillIcon.visible = true;
                  }
                  else
                  {
                     this._view.natureSkillIcon.visible = false;
                  }
                  if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step63))
                  {
                     this._view.demonIcon.visible = true;
                  }
                  else
                  {
                     this._view.demonIcon.visible = false;
                  }
                  if(Boolean(model.elveInfo) && model.elveInfo.elveid != 0)
                  {
                     curSpirtData = MainData.getInstance().spiritGroupData.getPetDataByPetID(model.elveInfo.elveid);
                     this._view.demonIcon.demonBtn.filters = [];
                     this._view.demonIcon.addEventListener(MouseEvent.CLICK,this.demonIconHandler);
                     this._view.demonIcon.setData(curSpirtData);
                     this._view.demonIcon.demonBtn.unSetToolTip();
                  }
                  else
                  {
                     this._view.demonIcon.addEventListener(MouseEvent.CLICK,this.demonIconHandler);
                     this._view.demonIcon.demonBtn.filters = [FilterLib.enbaleFilter];
                     this._view.demonIcon.setData(null);
                     this._view.demonIcon.demonBtn.setToolTip(Globalization.getString("spirit.68"));
                  }
               }
               else
               {
                  this._view.natureSkillIcon.visible = false;
                  if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step63))
                  {
                     this._view.demonIcon.visible = true;
                  }
                  else
                  {
                     this._view.demonIcon.visible = false;
                  }
                  demonSkillData = MainData.getInstance().spiritGroupData.curPet;
                  if(demonSkillData)
                  {
                     this._view.demonIcon.demonBtn.filters = [];
                     this._view.demonIcon.addEventListener(MouseEvent.CLICK,this.demonIconHandler);
                     this._view.demonIcon.setData(demonSkillData);
                     this._view.demonIcon.demonBtn.unSetToolTip();
                  }
                  else
                  {
                     this._view.demonIcon.addEventListener(MouseEvent.CLICK,this.demonIconHandler);
                     this._view.demonIcon.demonBtn.filters = [FilterLib.enbaleFilter];
                     this._view.demonIcon.setData(null);
                     this._view.demonIcon.demonBtn.setToolTip(Globalization.getString("spirit.68"));
                  }
               }
               this._fashionRoomData.model = model;
               if(model)
               {
                  this._view.goodWillToolTipArea.tooltipClass = PreciousTooltip;
                  this._view.goodWillToolTipArea.showString = model.htid;
                  if(!model.isPreciousLevelOverMax)
                  {
                     this._view.heartLabel.text = model.preciousLevelString;
                  }
                  else
                  {
                     this._view.heartLabel.text = "Lv.max";
                  }
                  if(!selectedChange && !unRefreshProperty)
                  {
                     model.refreshData();
                  }
                  if(model.nameColor == 16777215)
                  {
                     this._view.levelAndName.text = "Lv." + model.level + "  " + model.name;
                  }
                  else
                  {
                     this._view.levelAndName.htmlText = HTMLForTextField.getFontTag("Lv." + model.level + "  ",16759090,12,"Verdana") + HTMLForTextField.getFontTag(model.name,model.nameColor,12,"Verdana");
                  }
                  this._view.hpProgressbar.updateProgressByVal(model.curHp,model.maxHp,true);
                  if(model.curHp > model.maxHp)
                  {
                     this._view.hpProgressbar.valueInfo.text = model.curHp + "/" + model.maxHp;
                  }
                  expid = HeroDataUtil.getHeroExpListid(model.htid);
                  need = uint(UpgradeManager.instance.getNeedExpBylevel(expid,model.level + 1));
                  this._view.expProgressBar.updateProgressByVal(model.exp,need,false);
                  this._view.expProgressBar.valueInfo.text = "exp:" + ChineseString.desNumInSingle(model.exp) + "/" + ChineseString.desNumInSingle(need);
                  this._view.ziZhiValue.text = HeroDataUtil.getHeroStarLevel(model.htid).toString();
                  this._view.ziZhiSkin.x = this._view.ziZhiValue.x + this._view.ziZhiValue.width;
                  this._view.currentHeroNumber.text = MainData.getInstance().groupData.numHeros() + "/" + MainData.getInstance().groupData.maxHeroNum;
                  imageDress = MainData.getInstance().userData.imageDress;
                  if(Boolean(imageDress) && imageDress.length > 0)
                  {
                     tempId = imageDress[0].template_id;
                     dressMaterialName = HeroImageDressADT.getImageDressMaterial(int(tempId),model.htid);
                     if(dressMaterialName == "")
                     {
                        this._view.heroStand.refresh(model.htid);
                     }
                     else
                     {
                        this._view.heroStand.refreshWithSWFName(dressMaterialName,model.htid);
                     }
                  }
                  else
                  {
                     this._view.heroStand.refresh(model.htid);
                  }
                  manlyLv = model.territoryLv;
                  this._view.heroStand.refreshRoleManlyMC(manlyLv);
                  if(model.isRole)
                  {
                     this._view.fashionDress.visible = true;
                     this._view.partnerDress.visible = false;
                     this._view.showFashionRoomBtton.visible = true;
                     this._view.ridPet.visible = true;
                     this._view.pillBtn.visible = false;
                     this._view.resetBtnPoint(true);
                  }
                  else
                  {
                     this._view.fashionDress.visible = false;
                     this._view.partnerDress.visible = true;
                     this._view.showFashionRoomBtton.visible = false;
                     this._view.ridPet.visible = false;
                     this._view.pillBtn.visible = true;
                     this._view.resetBtnPoint(false);
                  }
                  this._view.showFashionRoomBtton.addEventListener(MouseEvent.CLICK,this.handleShowFashoinRoomClick);
                  this._view.showFashionRoomBtton.setToolTip(Globalization.getString("fashionRoom.2"));
                  this._view.pillBtn.addEventListener(MouseEvent.CLICK,this.usePillHandler);
                  this._view.slotWeapon.x = 516;
                  this._view.slotWeapon.y = 86;
                  this._view.slotRing.x = 516;
                  this._view.slotRing.y = 144;
                  this._view.slotBook.x = 516;
                  this._view.slotBook.y = 202;
                  this._view.strengthAreaTip.showString = Globalization.getString("hero.84");
                  this._view.agileAreaTip.showString = Globalization.getString("hero.85");
                  this._view.magicAreaTip.showString = Globalization.getString("hero.86");
                  this._view.strengthTotalValue.text = Math.floor(model.strength).toString();
                  this._view.magicTotalValue.text = Math.floor(model.intelligence).toString();
                  this._view.agileTotalValue.text = Math.floor(model.agile).toString();
                  this._view.strengthDetailValue.text = "(" + model.baseStrength + " + " + NumberHelper.getNumberString((model.strength * 100 - Math.floor(model.baseStrength) * 100) / 100,2) + ")";
                  this._view.agileDetailValue.text = "(" + model.baseAgile + " + " + NumberHelper.getNumberString((model.agile * 100 - Math.floor(model.baseAgile) * 100) / 100,2) + ")";
                  this._view.magicDetailValue.text = "(" + model.baseIntelligence + " + " + NumberHelper.getNumberString((model.intelligence * 100 - Math.floor(model.baseIntelligence) * 100) / 100,2) + ")";
                  gift = model.giftProperty;
                  this._view.attackGiftValue.value = NumberHelper.getNumberString(gift.valueOfAtt,this.FIX);
                  this._view.attackGiftValue.text = gift.stringOfAtt;
                  !this._view.attackGiftValue.visible && (this._view.attackGiftValue.visible = true);
                  this._view.killGiftValue.value = NumberHelper.getNumberString(gift.valueOfKill,this.FIX);
                  this._view.killGiftValue.text = gift.stringOfKill;
                  !this._view.killGiftValue.visible && (this._view.killGiftValue.visible = true);
                  this._view.magicAttackGiftValue.value = NumberHelper.getNumberString(gift.valueOfMgi,this.FIX);
                  this._view.magicAttackGiftValue.text = gift.stringOfMgi;
                  !this._view.magicAttackGiftValue.visible && (this._view.magicAttackGiftValue.visible = true);
                  this._view.phyDenfenseGiftValue.value = NumberHelper.getNumberString(gift.valueOfAttDef,this.FIX);
                  this._view.phyDenfenseGiftValue.text = gift.stringOfAttDef;
                  !this._view.phyDenfenseGiftValue.visible && (this._view.phyDenfenseGiftValue.visible = true);
                  this._view.killDefGiftValue.value = NumberHelper.getNumberString(gift.valueOfKillDef,this.FIX);
                  this._view.killDefGiftValue.text = gift.stringOfKillDef;
                  !this._view.killDefGiftValue.visible && (this._view.killDefGiftValue.visible = true);
                  this._view.magicDefGiftValue.value = NumberHelper.getNumberString(gift.valueOfMgiDef,this.FIX);
                  this._view.magicDefGiftValue.text = gift.stringOfMgiDef;
                  !this._view.magicDefGiftValue.visible && (this._view.magicDefGiftValue.visible = true);
                  this._view.attackValue.text = "" + model.physicalattack;
                  this._view.killValue.text = "" + model.killattack;
                  this._view.magicAttackValue.text = "" + model.magicattack;
                  this._view.phyDefenseValue.text = "" + model.physicaldefend;
                  this._view.killDefenseValue.text = "" + model.killdefend;
                  this._view.magicDefenseValue.text = "" + model.magicdefend;
                  this._view.simpleSkillValue.text = model.skillInfo.nomalSkill.name;
                  this._view.killSkillValue.text = model.skillInfo.killSkill.name;
                  this._view.simpleSkillTipArea.tooltipClass = skillTooltip;
                  this._view.killSkillTipArea.tooltipClass = skillTooltip;
                  this._view.simpleSkillTipArea.showString = model.skillInfo.nomalSkill;
                  this._view.killSkillTipArea.showString = model.skillInfo.killSkill;
                  this._view.windAttackLabel.text = Math.floor(model.windAttack).toString();
                  this._view.thunderAttackLabel.text = Math.floor(model.thuderAttack).toString();
                  this._view.waterAttackLabel.text = Math.floor(model.waterAttack).toString();
                  this._view.fireAttackLabel.text = Math.floor(model.fireAttack).toString();
                  this._view.windDefendLabel.text = Math.floor(model.windDefend).toString();
                  this._view.thunderDefendLabel.text = Math.floor(model.thuderDefend).toString();
                  this._view.waterDefendLabel.text = Math.floor(model.waterDefend).toString();
                  this._view.fireDefendLabel.text = Math.floor(model.fireDefend).toString();
                  skillY = 285;
                  this._view.elementStateLabel1.text = "";
                  elementState1 = model.getElementAt(this._view.elementStateSlot1.equipClass);
                  if(elementState1)
                  {
                     elementbodyList = "";
                     temp = elementState1.template as Template_Element;
                     len = temp.numProperties + 1;
                     level = elementState1 ? elementState1.level : 1;
                     i = 1;
                     while(i < len)
                     {
                        value = temp["value" + i] + temp["lv_addValue_" + i] * (level - 1);
                        affix = AffixManager.creatAffix(temp["property" + i],value);
                        elementbodyList += "" + affix.print() + "\n";
                        i++;
                     }
                     this._view.elementStateLabel1.htmlText = temp.skillName + "：<font color=\'#00ff00\'>" + elementbodyList + "</font>";
                     skillY += 16;
                  }
                  this._view.elementStateLabel2.text = "";
                  elementState2 = model.getElementAt(this._view.elementStateSlot2.equipClass);
                  if(elementState2)
                  {
                     elementbodyList2 = "";
                     temp2 = elementState2.template as Template_Element;
                     len = temp2.numProperties + 1;
                     level2 = elementState2 ? elementState2.level : 1;
                     i2 = 1;
                     while(i2 < len)
                     {
                        value2 = temp2["value" + i2] + temp2["lv_addValue_" + i2] * (level2 - 1);
                        affix2 = AffixManager.creatAffix(temp2["property" + i2],value2);
                        elementbodyList2 += "" + affix2.print() + "\n";
                        i2++;
                     }
                     this._view.elementStateLabel2.htmlText = temp2.skillName + "：<font color=\'#00ff00\'>" + elementbodyList2 + "</font>";
                     this._view.elementStateLabel2.y = skillY;
                  }
                  this._view.bagItemPage.dropEquipCallBack = this.onBagSlotDropItem;
                  this._view.bagItemPage.doubleClickEquipCallBack = this.onBagSlotItemDoubleClick;
                  this.setItem(this._view.slotHat,model.getEquipmentAt(this._view.slotHat.equipClass) as Equipment);
                  this.setItem(this._view.slotMantle,model.getEquipmentAt(this._view.slotMantle.equipClass) as Equipment);
                  this.setItem(this._view.slotWeapon,model.getEquipmentAt(this._view.slotWeapon.equipClass) as Equipment);
                  this.setItem(this._view.slotCloth,model.getEquipmentAt(this._view.slotCloth.equipClass) as Equipment);
                  this.setItem(this._view.slotBook,model.getEquipmentAt(this._view.slotBook.equipClass) as Equipment);
                  this.setItem(this._view.slotRing,model.getEquipmentAt(this._view.slotRing.equipClass) as Equipment);
                  this.setItem(this._view.slotNecklace,model.getEquipmentAt(this._view.slotNecklace.equipClass) as Equipment);
                  this._view.equipDropArea.dragOutCallBack = this.onDragOut;
                  this._view.equipDropArea.dragOverCallBack = this.onDragOver;
                  this._view.equipDropArea.dropCallBack = this.onDrop;
                  this.setItem(this._view.fashionDress,model.getDress());
                  this.setItem(this._view.partnerDress,model.partnerDress);
                  this.setItem(this._view.treasure1,model.getTreasureAt(this._view.treasure1.equipClass));
                  this.setItem(this._view.treasure2,model.getTreasureAt(this._view.treasure2.equipClass));
                  this.setItem(this._view.treasure3,model.getTreasureAt(this._view.treasure3.equipClass));
                  this.setItem(this._view.treasure4,model.getTreasureAt(this._view.treasure4.equipClass));
                  this.setItem(this._view.treasure5,model.getTreasureAt(this._view.treasure5.equipClass));
                  this.setItem(this._view.treasure6,model.getTreasureAt(this._view.treasure6.equipClass));
                  this.setItem(this._view.elementAttackSlot,model.getElementAt(this._view.elementAttackSlot.equipClass));
                  this.setItem(this._view.elementDefendSlot1,model.getElementAt(this._view.elementDefendSlot1.equipClass));
                  this.setItem(this._view.elementDefendSlot2,model.getElementAt(this._view.elementDefendSlot2.equipClass));
                  this.setItem(this._view.elementDefendSlot3,model.getElementAt(this._view.elementDefendSlot3.equipClass));
                  this.setItem(this._view.elementDefendSlot4,model.getElementAt(this._view.elementDefendSlot4.equipClass));
                  this.setItem(this._view.elementLifeSlot,model.getElementAt(this._view.elementLifeSlot.equipClass));
                  this.setItem(this._view.elementStateSlot1,model.getElementAt(this._view.elementStateSlot1.equipClass));
                  this.setItem(this._view.elementStateSlot2,model.getElementAt(this._view.elementStateSlot2.equipClass));
                  if(model.isRole)
                  {
                     this._view.transfer.visible = true;
                     this._view.transfer.transferBtn.enabled = MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step17);
                     this._view.transfer.learnSkillBtn.enabled = MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step17);
                     if(MainData.getInstance().groupData.roleModle.transfer_num >= Environment.MAX_TRANSFER_NUM)
                     {
                        this._view.transfer.transferBtn.enabled = false;
                        this._view.transfer.showDisableTip();
                     }
                     else
                     {
                        this._view.transfer.disposeDisableTip();
                     }
                     if(this._view.rebirth.visible)
                     {
                        this._view.rebirth.visible = false;
                     }
                     (this.getViewComponent() as RoleFriendsHeroesBoard).skinLayer.rebirthBackSkin.tileString = Globalization.getString("hero.34");
                  }
                  else
                  {
                     this._view.transfer.visible = false;
                     this._view.rebirth.visible = true;
                     this._view.rebirth.heroid = model.hid;
                     (this.getViewComponent() as RoleFriendsHeroesBoard).skinLayer.rebirthBackSkin.tileString = Globalization.getString("trainHero.21");
                  }
                  this._view.devilFruit.heroid = model.hid;
                  if(!this._view.ridPet.hasEventListener(MouseEvent.CLICK))
                  {
                     this._view.ridPet.addEventListener(MouseEvent.CLICK,this.openRidPetClick);
                  }
                  if(!this._view.changeClothBtn.hasEventListener(MouseEvent.CLICK))
                  {
                     this._view.changeClothBtn.addEventListener(MouseEvent.CLICK,this.handleQuickChangeCloth);
                  }
                  if(!this._view.showRoleBtn.hasEventListener(MouseEvent.CLICK))
                  {
                     this._view.showRoleBtn.addEventListener(MouseEvent.CLICK,this.handleShowRole);
                  }
               }
               break;
            case NoticeConst.SC_FASHION_INFO_UPDATA:
               obj = notification.getBody();
               this._fashionRoomData.obj = obj;
               this.isSendFashion = true;
               if(obj.count != 0)
               {
                  upComp = function():void
                  {
                     TweenLite.to(_view.showFashionRoomBtton,1,{
                        "y":306,
                        "onComplete":onComp
                     });
                  };
                  onComp = function():void
                  {
                     TweenLite.to(_view.showFashionRoomBtton,1,{
                        "y":316,
                        "onComplete":upComp
                     });
                  };
                  upComp();
               }
               break;
            case NoticeConst.SC_PILL_EXP:
               this.expBallToExp();
               model = MainData.getInstance().groupData.indexHeroByid(int(notification.getBody()));
               expid2 = HeroDataUtil.getHeroExpListid(model.htid);
               need2 = uint(UpgradeManager.instance.getNeedExpBylevel(expid2,model.level + 1));
               this._view.expProgressBar.updateProgressByVal(model.exp,need2,false);
               this._view.expProgressBar.valueInfo.text = "exp:" + ChineseString.desNumInSingle(model.exp) + "/" + ChineseString.desNumInSingle(need2);
               this._pillExpPanel.usePillUpdate();
               this._pillExpPanel.batchPillUpdate();
         }
      }
      
      private function demonIconHandler(param1:MouseEvent) : void
      {
         var _loc2_:DemonChoosePanel = new DemonChoosePanel();
         PopUpCenter.addPopUp(DemonChoosePanel.NAME,_loc2_,true,true,this._currentHeroId);
      }
      
      private function natureSkillHandler(param1:MouseEvent) : void
      {
         var _loc2_:HeroNatureSkillWin = new HeroNatureSkillWin();
         PopUpCenter.addPopUp(HeroNatureSkillWin.NAME,_loc2_,true,true,{
            "skill":param1.currentTarget._skill,
            "heroId":this.currentHeroid
         });
      }
      
      private function setItem(param1:EquipmentSlot, param2:game.items.framework.items.Item = null) : void
      {
         var _loc3_:SlotItem = null;
         if(param2)
         {
            _loc3_ = new SlotItem();
            _loc3_.item = param2;
            param1.setItem(_loc3_,true);
            param1.heroid = this._currentHeroId;
            param1.addEventListener(SlotEvent.DOCLICK,this.dealClick_Handler);
         }
         else
         {
            _loc3_ = new SlotItem();
            _loc3_.item = null;
            param1.setItem(_loc3_,false);
            param1.removeEventListener(SlotEvent.DOCLICK,this.dealClick_Handler);
         }
         param1.addEventListener(EquipmentSlot.OUT_EVT_NAME,this.handleUnEquipItem);
         param1.addEventListener(MouseEvent.DOUBLE_CLICK,this.handleUnEquipItem);
         param1.addEventListener(HeroesInfoPanelSlotEvent.NAME,this.handleEquipItemEvt);
         param1.addEventListener(SlotEvent.DESTROYITEM,this.handleUnEquipItem);
      }
      
      protected function dealClick_Handler(param1:MouseEvent) : void
      {
         var _loc3_:Point = null;
         var _loc4_:Array = null;
         var _loc2_:SlotItem = SlotItem((param1.currentTarget as EquipmentSlot).slotItem);
         if(KeyboardManager.instance.isKeyDown(17))
         {
            sendNotification(NoticeConst.CHAT_SHOWITEM,_loc2_.item);
         }
         else
         {
            Menu.createMenu().addEventListener(ListEvent.selected_Change,this.selectChange_Handler);
            _loc3_ = (param1.currentTarget as EquipmentSlot).localToGlobal(new Point(param1.localX,param1.localY));
            _loc4_ = this.getMenuData(_loc2_.item,(param1.currentTarget as EquipmentSlot).equipClass);
            (_loc4_) && Menu.show(_loc3_.x,_loc3_.y,_loc4_);
         }
      }
      
      private function selectChange_Handler(param1:ListEvent) : void
      {
         var _loc4_:RequestUnEquipADT = null;
         Menu.hide();
         var _loc2_:Object = param1.data;
         var _loc3_:IBasicInterface = ItemManager.getInstance().getItemInstanceByID(_loc2_.item.item_id).template;
         switch(_loc2_.type)
         {
            case BagMenuLabelType.SHOW_ITEM:
               sendNotification(NoticeConst.CHAT_SHOWITEM,ItemManager.getInstance().getItemInstanceByID(_loc2_.item.item_id));
               break;
            case BagMenuLabelType.UNEQUIP_ITEM:
               if(_loc2_.equipClass > 0)
               {
                  _loc4_ = new RequestUnEquipADT();
                  _loc4_.hid = this._currentHeroId;
                  _loc4_.equipClass = _loc2_.equipClass;
                  _loc4_.itemid = _loc2_.item.item_id;
                  if(_loc2_.item is TreasureItem)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.CS_REQUEST_UNEQUIP_TREASURE,_loc4_);
                  }
                  else if(_loc2_.item is Equipment)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.CS_UNEUIP_ITEM,_loc4_);
                  }
                  else if(_loc2_.item is FashionDress)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.CS_REQUEST_UNEQUIP_DRESS,_loc4_);
                  }
                  else if(_loc2_.item is ElementItem)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.CS_REQUEST_UNEQUIP_ELEMENT,_loc4_);
                  }
                  else if(_loc2_.item is PartnerDress)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.CS_REMOVEPARTNERDRESSITEM,_loc4_);
                  }
               }
         }
      }
      
      private function getMenuData(param1:game.items.framework.items.Item, param2:uint) : Array
      {
         if(param1 == null)
         {
            return null;
         }
         var _loc3_:Array = [];
         if(param1.template is Template_Equipment || param1.template is Template_Treasure || param1.template is Template_Dress || param1.template is Template_Element)
         {
            _loc3_.push({
               "label":Globalization.getString("hero.87"),
               "item":param1,
               "equipClass":param2,
               "type":BagMenuLabelType.UNEQUIP_ITEM
            });
            _loc3_.push({
               "label":Globalization.zhanshi,
               "item":param1,
               "equipClass":param2,
               "type":BagMenuLabelType.SHOW_ITEM,
               "itemClass":param1.itemClass
            });
         }
         return _loc3_;
      }
      
      private function getTreasureSlotByClass(param1:int) : TreasureSlot
      {
         switch(param1)
         {
            case 1:
               return this.viewComponent.controlUI.treasure1;
            case 2:
               return this.viewComponent.controlUI.treasure2;
            case 3:
               return this.viewComponent.controlUI.treasure3;
            case 4:
               return this.viewComponent.controlUI.treasure4;
            case 5:
               return this.viewComponent.controlUI.treasure5;
            case 6:
               return this.viewComponent.controlUI.treasure6;
            default:
               return null;
         }
      }
      
      private function getElementSlotByClass(param1:int) : ElementSlot
      {
         switch(param1)
         {
            case 1:
               return this.viewComponent.controlUI.elementAttackSlot;
            case 2:
               return this.viewComponent.controlUI.elementDefendSlot1;
            case 3:
               return this.viewComponent.controlUI.elementDefendSlot2;
            case 4:
               return this.viewComponent.controlUI.elementDefendSlot3;
            case 5:
               return this.viewComponent.controlUI.elementDefendSlot4;
            case 6:
               return this.viewComponent.controlUI.elementLifeSlot;
            case 7:
               return this.viewComponent.controlUI.elementStateSlot1;
            case 8:
               return this.viewComponent.controlUI.elementStateSlot2;
            default:
               return null;
         }
      }
      
      private function getDressSlotByClass(param1:int) : FashionDressSlot
      {
         return this._view.fashionDress;
      }
      
      private function getParterDressSlotByClass(param1:int) : PartnerDressSlot
      {
         return this._view.partnerDress;
      }
      
      private function getEquipmentSlotByClass(param1:int) : EquipmentSlot
      {
         switch(param1)
         {
            case 1:
               return this.viewComponent.controlUI.slotWeapon;
            case 2:
               return this.viewComponent.controlUI.slotRing;
            case 3:
               return this.viewComponent.controlUI.slotBook;
            case 4:
               return this.viewComponent.controlUI.slotCloth;
            case 5:
               return this.viewComponent.controlUI.slotHat;
            case 6:
               return this.viewComponent.controlUI.slotMantle;
            case 7:
               return this.viewComponent.controlUI.slotNecklace;
            default:
               return null;
         }
      }
      
      protected function handleShowRole(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.CHAT_SHOWHERO,MainData.getInstance().groupData.indexHeroByid(this._currentHeroId));
      }
      
      protected function openRidPetClick(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step57))
         {
            sendNotification(NoticeConst.CS_GET_RIDE_INFO);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("petSys.137"),
               "textFormat":TextFormatLib.red_14px
            });
         }
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_GET_RIDE_INFO,RidePetCommande);
      }
      
      protected function handleQuickChangeCloth(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:ChangeChothQuicklyComponent = new ChangeChothQuicklyComponent();
         PopUpCenter.addPopUp("QuickChangeClothWindow",_loc2_,true,true,{
            "heroID":this._currentHeroId,
            "index":(this._view.treasureUI.visible ? 1 : 0)
         });
      }
      
      protected function handleShowFashoinRoomClick(param1:MouseEvent) : void
      {
         TweenLite.killTweensOf(this._view.showFashionRoomBtton);
         openModule(ModuleName.MODULE_FASHION_ROOM,true,this._fashionRoomData,true,true);
      }
      
      private function usePillHandler(param1:MouseEvent) : void
      {
         if(!MainData.getInstance().shipData.getRoomByRoomID(3))
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("hero.161"),
               "textFormat":TextFormatLib.format_0xff0000_12px
            });
            return;
         }
         if(PopUpCenter.containsWin(PillExpPanel.NAME))
         {
            PopUpCenter.removePopUp(PillExpPanel.NAME);
         }
         else
         {
            this._pillExpPanel = new PillExpPanel();
            PopUpCenter.addPopUp(PillExpPanel.NAME,this._pillExpPanel,true,true,this._currentHeroId);
            this._pillExpPanel.x += 60;
            this._pillExpPanel.y -= 50;
         }
      }
      
      private function onBagSlotItemDoubleClick(param1:game.items.framework.items.Item) : void
      {
         var _loc2_:int = int(param1.template["type"]);
         var _loc3_:RequestEquipItemADT = new RequestEquipItemADT();
         _loc3_.hid = this._currentHeroId;
         _loc3_.equipClass = _loc2_;
         _loc3_.itemid = param1.item_id;
         _loc3_.item = param1;
         if(param1.template is Template_Treasure)
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_REQUEST_EQUIP_TREASURE,_loc3_);
         }
         else if(param1 is Equipment)
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_EUIP_ITEM,_loc3_);
         }
         else if(param1 is FashionDress)
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_REQUEST_EQUIP_DRESS,_loc3_);
         }
         else if(param1 is ElementItem)
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_REQUEST_EQUIP_ELEMENT,_loc3_);
         }
         else if(param1 is PartnerDress)
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_ADDPARTNERDRESSITEM,_loc3_);
         }
      }
      
      private function onBagSlotDropItem(param1:game.items.framework.items.Item) : void
      {
         var _loc2_:RequestUnEquipADT = null;
         var _loc3_:IEquipmentInterface = null;
         if(param1)
         {
            _loc2_ = new RequestUnEquipADT();
            if(param1.template as IEquipmentInterface)
            {
               _loc3_ = param1.template as IEquipmentInterface;
               _loc2_.hid = this._currentHeroId;
               _loc2_.equipClass = _loc3_.type;
               AppFacade.instance.sendNotification(NoticeConst.CS_UNEUIP_ITEM,_loc2_);
            }
            else if(param1.template is IDressInterface)
            {
               _loc2_.hid = this._currentHeroId;
               _loc2_.equipClass = (param1.template as IDressInterface).type;
               AppFacade.instance.sendNotification(NoticeConst.CS_REQUEST_UNEQUIP_DRESS,_loc2_);
            }
            else if(param1.template is ITreasureInterface)
            {
               _loc2_.hid = this._currentHeroId;
               _loc2_.equipClass = param1.template["type"];
               AppFacade.instance.sendNotification(NoticeConst.CS_REQUEST_UNEQUIP_TREASURE,_loc2_);
            }
            else if(param1.template is IPartnerDress)
            {
               _loc2_.hid = this._currentHeroId;
               _loc2_.equipClass = param1.template["type"];
               AppFacade.instance.sendNotification(NoticeConst.CS_REMOVEPARTNERDRESSITEM,_loc2_);
            }
         }
      }
      
      private function onDragOut(param1:SlotItem) : void
      {
         if(this._currentSlot)
         {
            this._currentSlot.filters = [];
            this._currentSlot = null;
         }
      }
      
      private function onDragOver(param1:SlotItem) : void
      {
         var _loc2_:int = 0;
         if(param1)
         {
            if(param1.item.template is IEquipmentInterface)
            {
               _loc2_ = (param1.item.template as IEquipmentInterface).type;
               if(this._currentSlot)
               {
                  this._currentSlot.filters = [];
               }
               this._currentSlot = this.getEquipmentSlotByClass(_loc2_);
               this._currentSlot.filters = [new GlowFilter(16711680,1)];
            }
            else if(param1.item.template is IDressInterface)
            {
               _loc2_ = (param1.item.template as IDressInterface).type;
               if(this._currentSlot)
               {
                  this._currentSlot.filters = [];
               }
               this._currentSlot = this.getDressSlotByClass(_loc2_);
               this._currentSlot.filters = [new GlowFilter(16711680,1)];
            }
            else if(param1.item.template is ITreasureInterface)
            {
               _loc2_ = (param1.item.template as ITreasureInterface).type;
               if(this._currentSlot)
               {
                  this._currentSlot.filters = [];
               }
               this._currentSlot = this.getTreasureSlotByClass(_loc2_);
               this._currentSlot.filters = [new GlowFilter(16711680,1)];
            }
            else if(param1.item.template is IElementInterface)
            {
               _loc2_ = (param1.item.template as IElementInterface).type;
               if(this._currentSlot)
               {
                  this._currentSlot.filters = [];
               }
               this._currentSlot = this.getElementSlotByClass(_loc2_);
               this._currentSlot.filters = [new GlowFilter(16711680,1)];
            }
         }
      }
      
      private function onDrop(param1:SlotItem) : void
      {
         var _loc2_:int = 0;
         var _loc3_:EquipmentSlot = null;
         var _loc4_:String = null;
         var _loc5_:RequestEquipItemADT = null;
         if(this._currentSlot)
         {
            this._currentSlot.filters = [];
         }
         if(param1)
         {
            _loc2_ = int(param1.item.template["type"]);
            _loc4_ = "";
            _loc5_ = new RequestEquipItemADT();
            if(param1.item.template is IEquipmentInterface)
            {
               _loc3_ = this.getEquipmentSlotByClass(_loc2_);
               _loc4_ = NoticeConst.CS_EUIP_ITEM;
            }
            else if(param1.item.template is IDressInterface)
            {
               _loc3_ = this.getDressSlotByClass(_loc2_);
               _loc4_ = NoticeConst.CS_REQUEST_EQUIP_DRESS;
            }
            else if(param1.item.template is ITreasureInterface)
            {
               _loc3_ = this.getTreasureSlotByClass(_loc2_);
               _loc4_ = NoticeConst.CS_REQUEST_EQUIP_TREASURE;
            }
            else if(param1.item.template is IElementInterface)
            {
               _loc3_ = this.getElementSlotByClass(_loc2_);
               _loc4_ = NoticeConst.CS_REQUEST_EQUIP_ELEMENT;
            }
            else if(param1.item.template is IPartnerDress)
            {
               _loc3_ = this.getParterDressSlotByClass(_loc2_);
               _loc4_ = NoticeConst.CS_ADDPARTNERDRESSITEM;
            }
            if(Boolean(_loc3_.slotItem as SlotItem && (_loc3_.slotItem as SlotItem).item) && Boolean((_loc3_.slotItem as SlotItem).item.item_id != param1.item.item_id) || (_loc3_.slotItem as SlotItem).item == null)
            {
               _loc5_.hid = this._currentHeroId;
               _loc5_.equipClass = _loc2_;
               _loc5_.itemid = param1.item.item_id;
               _loc5_.item = param1.item;
               _loc4_ && AppFacade.instance.sendNotification(_loc4_,_loc5_);
            }
         }
      }
      
      private function handleEquipItemEvt(param1:HeroesInfoPanelSlotEvent) : void
      {
         var _loc3_:RequestEquipItemADT = null;
         var _loc2_:EquipmentSlot = param1.target as EquipmentSlot;
         if(_loc2_)
         {
            _loc3_ = new RequestEquipItemADT();
            _loc3_.hid = this._currentHeroId;
            _loc3_.equipClass = _loc2_.equipClass;
            _loc3_.itemid = param1.item.item_id;
            _loc3_.item = param1.item;
            if(param1.item is Equipment)
            {
               AppFacade.instance.sendNotification(NoticeConst.CS_EUIP_ITEM,_loc3_);
            }
            else if(param1.item is TreasureItem)
            {
               AppFacade.instance.sendNotification(NoticeConst.CS_REQUEST_EQUIP_TREASURE,_loc3_);
            }
            else if(param1.item is FashionDress)
            {
               AppFacade.instance.sendNotification(NoticeConst.CS_REQUEST_EQUIP_DRESS,_loc3_);
            }
            else if(param1.item is ElementItem)
            {
               AppFacade.instance.sendNotification(NoticeConst.CS_REQUEST_EQUIP_ELEMENT,_loc3_);
            }
            else if(param1.item is PartnerDress)
            {
               AppFacade.instance.sendNotification(NoticeConst.CS_ADDPARTNERDRESSITEM,_loc3_);
            }
         }
      }
      
      protected function handleUnEquipItem(param1:Event) : void
      {
         var _loc4_:int = 0;
         var _loc5_:RequestUnEquipADT = null;
         var _loc2_:EquipmentSlot = param1.currentTarget as EquipmentSlot;
         var _loc3_:SlotItem = _loc2_.slotItem as SlotItem;
         if(Boolean(_loc2_) && Boolean(_loc3_))
         {
            _loc4_ = int(_loc3_.item.template["type"]);
            _loc5_ = new RequestUnEquipADT();
            _loc5_.hid = this._currentHeroId;
            _loc5_.equipClass = _loc4_;
            if(_loc3_.item is Equipment)
            {
               AppFacade.instance.sendNotification(NoticeConst.CS_UNEUIP_ITEM,_loc5_);
            }
            else if(_loc3_.item is TreasureItem)
            {
               AppFacade.instance.sendNotification(NoticeConst.CS_REQUEST_UNEQUIP_TREASURE,_loc5_);
            }
            else if(_loc3_.item is FashionDress)
            {
               AppFacade.instance.sendNotification(NoticeConst.CS_REQUEST_UNEQUIP_DRESS,_loc5_);
            }
            else if(_loc3_.item is ElementItem)
            {
               AppFacade.instance.sendNotification(NoticeConst.CS_REQUEST_UNEQUIP_ELEMENT,_loc5_);
            }
            else if(_loc3_.item is PartnerDress)
            {
               AppFacade.instance.sendNotification(NoticeConst.CS_REMOVEPARTNERDRESSITEM,_loc5_);
            }
         }
      }
      
      public function get currentHeroStandGlobalPosition() : Point
      {
         var _loc1_:Point = new Point();
         if(Boolean(this._view) && Boolean(this._view.levelAndName))
         {
            _loc1_ = this._view.localToGlobal(new Point(this._view.levelAndName.x + 100,this._view.levelAndName.y + 40));
         }
         return _loc1_;
      }
      
      public function get currentHeroid() : uint
      {
         return this._currentHeroId;
      }
      
      public function expBallToExp() : void
      {
         var _loc3_:Bitmap = null;
         var _loc1_:Point = this._view.expProgressBar.localToGlobal(new Point(40,-10));
         var _loc2_:int = 0;
         while(_loc2_ < 4)
         {
            _loc3_ = AssetManager.getImg("grainYellow");
            _loc3_.x = this._pillExpPanel.curPoint.x;
            _loc3_.y = this._pillExpPanel.curPoint.y;
            Core.stg.addChild(_loc3_);
            TweenMax.to(_loc3_,0.2 + _loc2_ * 0.2,{
               "x":_loc1_.x,
               "y":_loc1_.y,
               "visible":false,
               "onComplete":this.expBallComplete,
               "onCompleteParams":[_loc3_]
            });
            _loc2_++;
         }
      }
      
      private function expBallComplete(param1:Bitmap) : void
      {
         param1.parent && param1.parent.removeChild(param1);
         param1.bitmapData.dispose();
         param1 = null;
      }
   }
}

