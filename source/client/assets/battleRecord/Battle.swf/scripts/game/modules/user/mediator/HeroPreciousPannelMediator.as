package game.modules.user.mediator
{
   import flash.display.Bitmap;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.geom.Point;
   import game.Environment;
   import game.data.MainData;
   import game.data.dressRoom.HeroImageDressADT;
   import game.data.group.HeroDetailData;
   import game.data.group.HeroGoodWillClassItem;
   import game.data.group.HeroPropertyADT;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.items.framework.interfaces.IEquipmentInterface;
   import game.items.framework.interfaces.ITreasureInterface;
   import game.items.framework.items.Equipment;
   import game.items.framework.items.FashionDress;
   import game.items.framework.items.Item;
   import game.items.framework.templates.Template_GoodWill;
   import game.modules.user.model.AutoLoadSwfAnimationADT;
   import game.modules.user.model.HeroEquipItemProxy;
   import game.modules.user.model.PageInfoADT;
   import game.modules.user.model.RequestSendAllGiftADT;
   import game.modules.user.model.RequestSendGiftADT;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.precious.HeroPreciouseControlUI;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.precious.HeroPreciousePage;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.precious.HeroPreciouseSendGoldWindow;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.precious.PreciousTooltip;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.EquipmentSlot;
   import mmo.ui.control.slot.FashionDressSlot;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import mmo.ui.control.slot.TreasureSlot;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import util.ChineseString;
   import util.Globalization;
   import util.HTMLForTextField;
   
   public class HeroPreciousPannelMediator extends Mediator
   {
      
      public static const NAME:String = "HeroPreciousPannelMediator";
      
      public static const HeroPreciousPannelHeroListRefresh:String = "HeroPreciousPannelHeroListRefresh";
      
      public static const HeroPreciousPannelRefreshGoodWill:String = "HeroPreciousPannelRefreshGoodWill";
      
      public static const HeroPreciousLevelUp:String = "HeroPreciousLevelUp";
      
      public static const HeroPreciousExpUp:String = "HeroPreciousExpUp";
      
      public static const HeroPreciousPannelRefreshGoodWillBox:String = "HeroPreciousPannelRefreshGoodWillBox";
      
      public static const HeroPreciousPannelRefreshSendGiftGoldLevel:String = "HeroPreciousPannelRefreshSendGiftGoldLevel";
      
      private var _currentSelected:uint = 0;
      
      private var _currentSelectedModel:HeroDetailData;
      
      private var _currentPageOfBag:int = 0;
      
      private var _maxPageOfBag:int;
      
      private var _heroCurrentPage:int = 0;
      
      private var _heromaxPage:int = 0;
      
      private var _currentSlot:EquipmentSlot;
      
      private var _likeItem:HeroGoodWillClassItem;
      
      private var _unlikeItem:HeroGoodWillClassItem;
      
      private var _allEquip:Array;
      
      private var _totalPage:uint;
      
      private var _pageItemNum:uint = 15;
      
      private var MIN_PAGE_VALUE:uint = 1;
      
      private var _sendGiftLastLevel:uint = 0;
      
      public function HeroPreciousPannelMediator()
      {
         super(NAME);
      }
      
      public function getItemPostion(param1:uint) : Point
      {
         return this.ui.bagItemPage.getItemSlotPosition(param1);
      }
      
      public function getItemImg(param1:uint) : Bitmap
      {
         var _loc2_:Slot = this.ui.bagItemPage.getItemSlot(param1);
         if(_loc2_ == null)
         {
            return new Bitmap();
         }
         return new Bitmap(_loc2_._itemImg.bitmapData.clone());
      }
      
      public function getHeroStandPoint() : Point
      {
         return this.ui.heroStand.getHeroStandPosition();
      }
      
      public function getHeroStandFeetPosition() : Point
      {
         return this.ui.heroStand.getHeroStandFeetPosition();
      }
      
      override public function listNotificationInterests() : Array
      {
         return [HeroPreciousPannelHeroListRefresh,HeroPreciousLevelUp,HeroPreciousExpUp,HeroPreciousPannelRefreshGoodWill,HeroPreciousPannelRefreshGoodWillBox,NoticeConst.EXTEND_MAX_RECRUIT_HERO_NUM_SUCCESS,NoticeConst.HERO_LEARN_TRANSER_ROLE_HERO_SUCCESS,NoticeConst.SC_HERO_REBIRTH,HeroPreciousPannelRefreshSendGiftGoldLevel,NoticeConst.PRECIOUSE_INHERIT_SUCCESS];
      }
      
      override public function setViewComponent(param1:Object) : void
      {
         super.setViewComponent(param1);
         if(this.ui)
         {
            if(MainData.getInstance().groupData.maxHeroNum < Environment.MAX_RECRUIT_HERO_NUM)
            {
               if(!this.ui.addHeroesMaxNumButton.hasEventListener(MouseEvent.CLICK))
               {
                  this.ui.addHeroesMaxNumButton.addEventListener(MouseEvent.CLICK,this.onAddHeroMaxNumClick);
               }
            }
            else
            {
               this.ui.addHeroesMaxNumButton.removeEventListener(MouseEvent.CLICK,this.onAddHeroMaxNumClick);
               this.ui.addHeroesMaxNumButton.enabled = false;
            }
            this.ui.indexer.leftCallBack = this.onHeroLeftPageButtonClick;
            this.ui.indexer.rightCallBack = this.onHeroRightPageButtonClick;
         }
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:AutoLoadSwfAnimationADT = null;
         var _loc3_:AutoLoadSwfAnimationADT = null;
         var _loc4_:AutoLoadSwfAnimationADT = null;
         var _loc5_:AutoLoadSwfAnimationADT = null;
         var _loc6_:AutoLoadSwfAnimationADT = null;
         var _loc7_:PageInfoADT = null;
         switch(param1.getName())
         {
            case HeroPreciousPannelRefreshSendGiftGoldLevel:
               this._sendGiftLastLevel = param1.getBody() as uint;
               break;
            case HeroPreciousLevelUp:
               _loc2_ = new AutoLoadSwfAnimationADT();
               _loc2_.className = "goodwill_level_up";
               _loc2_.swfPath = "swfs/groupHero/hero_goodwill_level_up.swf";
               if(this.ui.heroStand.standMC)
               {
                  _loc2_.stagePostion = this.ui.heroStand.localToGlobal(new Point(this.ui.heroStand.standMC.x,this.ui.heroStand.standMC.y));
               }
               else
               {
                  _loc2_.stagePostion = this.ui.heroStand.localToGlobal(new Point(60,200));
               }
               sendNotification(NoticeConst.PLAY_AUTO_LOAD_SWF_ANIMATION,_loc2_);
               _loc3_ = new AutoLoadSwfAnimationADT();
               _loc3_.className = "goodwill_exp_up";
               _loc3_.swfPath = "swfs/groupHero/hero_goodwill_exp_up.swf";
               if(this.ui.heroStand.standMC)
               {
                  _loc3_.stagePostion = this.ui.heroStand.localToGlobal(new Point(this.ui.heroStand.standMC.x,this.ui.heroStand.standMC.y));
               }
               else
               {
                  _loc3_.stagePostion = this.ui.heroStand.localToGlobal(new Point(60,200));
               }
               sendNotification(NoticeConst.PLAY_AUTO_LOAD_SWF_ANIMATION,_loc3_);
               break;
            case HeroPreciousExpUp:
               _loc4_ = new AutoLoadSwfAnimationADT();
               _loc4_.className = "goodwill_exp_up";
               _loc4_.swfPath = "swfs/groupHero/hero_goodwill_exp_up.swf";
               if(this.ui.heroStand.standMC)
               {
                  _loc4_.stagePostion = this.ui.heroStand.localToGlobal(new Point(this.ui.heroStand.standMC.x,this.ui.heroStand.standMC.y));
               }
               else
               {
                  _loc4_.stagePostion = this.ui.heroStand.localToGlobal(new Point(60,200));
               }
               sendNotification(NoticeConst.PLAY_AUTO_LOAD_SWF_ANIMATION,_loc4_);
               break;
            case NoticeConst.PRECIOUSE_INHERIT_SUCCESS:
               this.refreshHeroPageItems(true);
               this.refreshHeroProperties(true);
               break;
            case HeroPreciousPannelRefreshGoodWill:
               this.refreshHeroProperties(true);
               break;
            case HeroPreciousPannelRefreshGoodWillBox:
               this.refreshHeroProperties(true);
               break;
            case NoticeConst.HERO_LEARN_TRANSER_ROLE_HERO_SUCCESS:
               this.refreshHeroProperties(false);
               if(MainData.getInstance().groupData.roleModle.transfer_num >= Environment.MAX_TRANSFER_NUM)
               {
                  this.ui.transfer.transferBtn.enabled = false;
                  this.ui.transfer.showDisableTip();
               }
               if(Boolean(this.ui.parent) && this.ui.parent.visible == true)
               {
                  _loc5_ = new AutoLoadSwfAnimationADT();
                  _loc5_.className = "role_transform_animation";
                  _loc5_.swfPath = "swfs/groupHero/role_transform_animation.swf";
                  if(this.ui.heroStand.standMC)
                  {
                     _loc5_.stagePostion = this.ui.heroStand.localToGlobal(new Point(this.ui.heroStand.standMC.x,this.ui.heroStand.standMC.y));
                  }
                  else
                  {
                     _loc5_.stagePostion = this.ui.heroStand.localToGlobal(new Point(60,200));
                  }
                  sendNotification(NoticeConst.PLAY_AUTO_LOAD_SWF_ANIMATION,_loc5_);
               }
            case NoticeConst.SC_HERO_REBIRTH:
               this.refreshHeroProperties(false);
               if(Boolean(this.ui.parent) && this.ui.parent.visible == true)
               {
                  _loc6_ = new AutoLoadSwfAnimationADT();
                  _loc6_.className = "hero_rebirth_animation";
                  _loc6_.swfPath = "swfs/groupHero/hero_rebirth_animation.swf";
                  if(this.ui.heroStand.standMC)
                  {
                     _loc6_.stagePostion = this.ui.heroStand.localToGlobal(new Point(this.ui.heroStand.standMC.x,this.ui.heroStand.standMC.y));
                  }
                  else
                  {
                     _loc6_.stagePostion = this.ui.heroStand.localToGlobal(new Point(60,200));
                  }
                  sendNotification(NoticeConst.PLAY_AUTO_LOAD_SWF_ANIMATION,_loc6_);
               }
               break;
            case HeroPreciousPannelHeroListRefresh:
               _loc7_ = param1.getBody() as PageInfoADT;
               if(_loc7_)
               {
                  this._currentSelected = _loc7_.selectedHid;
                  this._heroCurrentPage = _loc7_.pageNum;
                  this.refreshHeroPageItems(true);
                  break;
               }
               throw new Error("::bug id : 2012-7-18 13:44:51");
            case NoticeConst.EXTEND_MAX_RECRUIT_HERO_NUM_SUCCESS:
               this.refreshHeroPageItems();
               this.refreshHeroProperties();
         }
      }
      
      private function getCurrentSeleHeroModel() : HeroDetailData
      {
         var _loc1_:HeroDetailData = null;
         if(this._currentSelected == 0 || MainData.getInstance().groupData.getHeroDataByHeroID(this._currentSelected) == null)
         {
            this._currentSelected = MainData.getInstance().groupData.roleModle.hid;
            _loc1_ = MainData.getInstance().groupData.roleModle;
         }
         else
         {
            _loc1_ = MainData.getInstance().groupData.getHeroDataByHeroID(this._currentSelected);
         }
         this._currentSelectedModel = _loc1_;
         return _loc1_;
      }
      
      private function caculateHeroPageNum() : void
      {
         this._heromaxPage = Math.ceil(MainData.getInstance().groupData.numHeros() / MainData.getInstance().groupData.baseHeroMaxNum);
         this.ui.indexer.pageInfo.text = this._heroCurrentPage + 1 + "/" + this._heromaxPage;
      }
      
      private function checkCurrentBagPageInfo() : void
      {
         if(this._currentPageOfBag >= this._maxPageOfBag)
         {
            this._currentPageOfBag = 0;
         }
         if(this._currentPageOfBag < 0)
         {
            this._currentPageOfBag = 0;
         }
      }
      
      private function refreshHeroPageItems(param1:Boolean = false) : void
      {
         var _loc2_:Vector.<Object> = MainData.getInstance().groupData.getHeroidObjectList(this._heroCurrentPage * 10,10);
         if(Boolean(_loc2_) && _loc2_.length > 0)
         {
            if(!param1 || _loc2_.indexOf(this._currentSelected) < 0)
            {
               this._currentSelected = _loc2_[0] as uint;
            }
         }
         else
         {
            this._currentSelected = 0;
         }
         this.ui.indexer.pageInfo.text = this._heroCurrentPage + 1 + "/" + this._heromaxPage;
         this.ui.board.refreshData(_loc2_);
         this.ui.board.selectedChangeCallBack = this.onHeroSelectChange;
         if(this._currentSelected > 0)
         {
            this.ui.board.setSeletedByHeroid(this._currentSelected);
         }
         this.getCurrentSeleHeroModel();
      }
      
      private function refreshBagPageIndexer() : void
      {
         this._maxPageOfBag = Math.ceil(this._allEquip.length / this._pageItemNum);
         if(this._currentPageOfBag == 0 || this._currentPageOfBag * this._pageItemNum < this._maxPageOfBag)
         {
            this._currentPageOfBag = this.MIN_PAGE_VALUE;
         }
         this.ui.bagEquipIndexer.leftCallBack = this.onBagPageToLeft;
         this.ui.bagEquipIndexer.rightCallBack = this.onBagPageToRight;
         this.ui.bagEquipIndexer.pageInfo.text = this._currentPageOfBag + "/" + this._maxPageOfBag;
         this.ui.bagEquipIndexer.leftButton.enabled = true;
         this.ui.bagEquipIndexer.rightButton.enabled = true;
      }
      
      private function regetAllBagEquipes() : void
      {
         var _loc1_:int = MainData.getInstance().bagData.userBag.getLastGridsNum();
         this._allEquip = MainData.getInstance().bagData.userBag.getItemsByCondition(this.bagDataFilter);
         var _loc2_:uint = uint(MainData.getInstance().bagData.userBag.currentGrids);
         var _loc3_:int = int(this._allEquip.length);
         this._allEquip.sort(this.sortFuncton);
         if(_loc1_ > 0)
         {
            this._allEquip.length += _loc1_;
         }
         if(this._allEquip == null || this._allEquip.length == 0)
         {
            this.ui.sendAllGift.enabled = false;
         }
         else
         {
            this.ui.sendAllGift.enabled = true;
         }
      }
      
      private function sortFuncton(param1:game.items.framework.items.Item, param2:game.items.framework.items.Item) : int
      {
         var _loc3_:uint = 0;
         var _loc4_:uint = 0;
         var _loc5_:int = 0;
         var _loc6_:HeroDetailData = this._currentSelectedModel;
         if(_loc6_)
         {
            _loc5_ = int(_loc6_.preciousType);
            if(_loc6_.preciousType == (param1.template as Template_GoodWill).gift_type)
            {
               _loc3_ = 1;
            }
            if(_loc6_.preciousType == (param2.template as Template_GoodWill).gift_type)
            {
               _loc4_ = 1;
            }
         }
         var _loc7_:uint = (1000 - (param1.template as Template_GoodWill).gift_type) * 1000 + 1000 - (param1.template as Template_GoodWill).quality + 1000000 * _loc3_;
         var _loc8_:uint = (1000 - (param2.template as Template_GoodWill).gift_type) * 1000 + 1000 - (param2.template as Template_GoodWill).quality + 1000000 * _loc4_;
         if(_loc7_ <= _loc8_)
         {
            return 1;
         }
         return -1;
      }
      
      protected function bagDataFilter(param1:game.items.framework.items.Item) : Boolean
      {
         if(param1.template is Template_GoodWill)
         {
            return true;
         }
         return false;
      }
      
      private function refreshBagCurrentPageUI() : void
      {
         if(this._allEquip.length > (this._currentPageOfBag - 1) * this._pageItemNum)
         {
            this.ui.bagItemPage.refreshData(this._allEquip.slice((this._currentPageOfBag - 1) * this._pageItemNum,this._currentPageOfBag * this._pageItemNum));
         }
         else
         {
            this.ui.bagItemPage.refreshData([]);
         }
      }
      
      private function onBagPageToLeft() : void
      {
         if(this._currentPageOfBag > this.MIN_PAGE_VALUE)
         {
            --this._currentPageOfBag;
         }
         this.setBagPageButtonesEnable();
         this.ui.bagEquipIndexer.pageInfo.text = this._currentPageOfBag + "/" + this._maxPageOfBag;
         this.refreshBagCurrentPageUI();
      }
      
      private function onBagPageToRight() : void
      {
         if(this._currentPageOfBag < this._maxPageOfBag)
         {
            ++this._currentPageOfBag;
         }
         this.setBagPageButtonesEnable();
         this.ui.bagEquipIndexer.pageInfo.text = this._currentPageOfBag + "/" + this._maxPageOfBag;
         this.refreshBagCurrentPageUI();
      }
      
      private function setBagPageButtonesEnable() : void
      {
         if(this._currentPageOfBag == this.MIN_PAGE_VALUE)
         {
            this.ui.bagEquipIndexer.leftButton.enabled = false;
         }
         else if(!this.ui.bagEquipIndexer.leftButton.enabled)
         {
            this.ui.bagEquipIndexer.leftButton.enabled = true;
         }
         if(this._currentPageOfBag == this._maxPageOfBag)
         {
            this.ui.bagEquipIndexer.rightButton.enabled = false;
         }
         else if(!this.ui.bagEquipIndexer.rightButton.enabled)
         {
            this.ui.bagEquipIndexer.rightButton.enabled = true;
         }
      }
      
      private function refreshHeroProperties(param1:Boolean = false) : void
      {
         var _loc3_:HeroDetailData = null;
         var _loc5_:uint = 0;
         var _loc6_:Array = null;
         var _loc7_:int = 0;
         var _loc8_:Vector.<HeroPropertyADT> = null;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:String = null;
         var _loc13_:String = null;
         var _loc2_:Boolean = false;
         _loc3_ = this.getCurrentSeleHeroModel();
         var _loc4_:Boolean = _loc3_.isPreciousLevelOverMax;
         if(_loc3_)
         {
            _loc3_.refreshData();
            if(_loc3_.nameColor == 16777215)
            {
               this.ui.levelAndName.text = "Lv." + _loc3_.level + "  " + _loc3_.name;
            }
            else
            {
               this.ui.levelAndName.htmlText = HTMLForTextField.getFontTag("Lv." + _loc3_.level + "  ",16759090,12,"Verdana") + HTMLForTextField.getFontTag(_loc3_.name,_loc3_.nameColor,12,"Verdana");
            }
            _loc5_ = _loc3_.preciousNextLevelExp;
            if(Math.floor(_loc3_.preciousCurrentExp) / _loc5_ < this.ui.expProgressBar.currentPencent)
            {
               this.ui.expProgressBar.updateProgressByVal(0,_loc5_,param1);
            }
            if(!_loc4_)
            {
               this.ui.expProgressBar.updateProgressByVal(Math.floor(_loc3_.preciousCurrentExp),_loc5_,param1);
               this.ui.expProgressBar.titleString(ChineseString.desNumInSingle(Math.floor(_loc3_.preciousCurrentExp)) + "/" + ChineseString.desNumInSingle(_loc5_));
               this.ui.heartLabel.text = "Lv." + _loc3_.preciousLevel;
            }
            else
            {
               this.ui.heartLabel.text = "Lv.max";
               this.ui.expProgressBar.updateProgressByVal(100,100,false);
               this.ui.expProgressBar.titleString("max");
            }
            this.ui.currentHeroNumber.text = MainData.getInstance().groupData.numHeros() + "/" + MainData.getInstance().groupData.maxHeroNum;
            _loc6_ = MainData.getInstance().userData.imageDress;
            if((Boolean(_loc6_)) && _loc6_.length > 0)
            {
               _loc12_ = _loc6_[0].template_id;
               _loc13_ = HeroImageDressADT.getImageDressMaterial(int(_loc12_),_loc3_.htid);
               if(_loc13_ == "")
               {
                  this.ui.heroStand.refresh(_loc3_.htid);
               }
               else
               {
                  this.ui.heroStand.refreshWithSWFName(_loc13_,_loc3_.htid);
               }
            }
            else
            {
               this.ui.heroStand.refresh(_loc3_.htid);
            }
            _loc7_ = _loc3_.territoryLv;
            this.ui.heroStand.refreshRoleManlyMC(_loc7_);
            if(_loc3_.isRole)
            {
               if(this.ui.fashionDress.visible == false)
               {
                  this.ui.fashionDress.visible = true;
               }
            }
            else if(this.ui.fashionDress.visible)
            {
               this.ui.fashionDress.visible = false;
            }
            if(this.ui.fashionDress.visible)
            {
               this.ui.slotWeapon.x = 516;
               this.ui.slotWeapon.y = 86;
               this.ui.slotRing.x = 516;
               this.ui.slotRing.y = 144;
               this.ui.slotBook.x = 516;
               this.ui.slotBook.y = 202;
            }
            else
            {
               this.ui.slotWeapon.x = 516;
               this.ui.slotWeapon.y = 112;
               this.ui.slotRing.x = 516;
               this.ui.slotRing.y = 171;
               this.ui.slotBook.x = 516;
               this.ui.slotBook.y = 230;
            }
            this.ui.bagItemPage.doubleClickEquipCallBack = this.onBagSlotItemDoubleClick;
            this.setEquip(this.ui.slotHat,_loc3_.getEquipmentAt(this.ui.slotHat.equipClass) as Equipment);
            this.setEquip(this.ui.slotMantle,_loc3_.getEquipmentAt(this.ui.slotMantle.equipClass) as Equipment);
            this.setEquip(this.ui.slotWeapon,_loc3_.getEquipmentAt(this.ui.slotWeapon.equipClass) as Equipment);
            this.setEquip(this.ui.slotCloth,_loc3_.getEquipmentAt(this.ui.slotCloth.equipClass) as Equipment);
            this.setEquip(this.ui.slotBook,_loc3_.getEquipmentAt(this.ui.slotBook.equipClass) as Equipment);
            this.setEquip(this.ui.slotRing,_loc3_.getEquipmentAt(this.ui.slotRing.equipClass) as Equipment);
            this.setEquip(this.ui.slotNecklace,_loc3_.getEquipmentAt(this.ui.slotNecklace.equipClass) as Equipment);
            this.setDress(this.ui.fashionDress,_loc3_.getDress());
            this.ui.equipDropArea.dragOutCallBack = this.onDragOut;
            this.ui.equipDropArea.dragOverCallBack = this.onDragOver;
            this.ui.equipDropArea.dropCallBack = this.onDrop;
            if(_loc3_.isRole)
            {
               (this.getViewComponent() as HeroPreciousePage).backSkin.block1.setTitle(Globalization.getString("hero.110"));
               (this.getViewComponent() as HeroPreciousePage).backSkin.block2.setTitle(Globalization.getString("hero.113"));
               this.ui.transfer.visible = true;
               this.ui.transfer.transferBtn.enabled = MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step17);
               this.ui.transfer.learnSkillBtn.enabled = MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step17);
               if(MainData.getInstance().groupData.roleModle.transfer_num >= Environment.MAX_TRANSFER_NUM)
               {
                  this.ui.transfer.transferBtn.enabled = false;
                  this.ui.transfer.showDisableTip();
               }
               else
               {
                  this.ui.transfer.disposeDisableTip();
               }
               if(this.ui.rebirth.visible)
               {
                  this.ui.rebirth.visible = false;
               }
               (this.getViewComponent() as HeroPreciousePage).backSkin.rebirthBackSkin.tileString = Globalization.getString("hero.34");
            }
            else
            {
               (this.getViewComponent() as HeroPreciousePage).backSkin.block1.setTitle(Globalization.getString("hero.3"));
               (this.getViewComponent() as HeroPreciousePage).backSkin.block2.setTitle(Globalization.getString("hero.4"));
               this.ui.transfer.visible = false;
               this.ui.rebirth.visible = true;
               this.ui.rebirth.heroid = _loc3_.hid;
               (this.getViewComponent() as HeroPreciousePage).backSkin.rebirthBackSkin.tileString = Globalization.getString("trainHero.21");
            }
            if(!this.ui.changeClothBtn.hasEventListener(MouseEvent.CLICK))
            {
               this.ui.changeClothBtn.addEventListener(MouseEvent.CLICK,this.handleGiftGoldClick);
            }
            if(!this.ui.showRoleBtn.hasEventListener(MouseEvent.CLICK))
            {
               this.ui.showRoleBtn.addEventListener(MouseEvent.CLICK,this.handleShowRole);
            }
            _loc8_ = _loc3_.preciouseAddPropertiesList;
            _loc9_ = int(_loc8_.length);
            _loc10_ = 1;
            while(_loc10_ <= 4)
            {
               if(_loc10_ <= _loc9_)
               {
                  if((this.ui["currentLevelAddPropertyName" + _loc10_] as Label).visible == false)
                  {
                     (this.ui["currentLevelAddPropertyName" + _loc10_] as Label).visible = true;
                  }
                  (this.ui["currentLevelAddPropertyName" + _loc10_] as Label).htmlText = HTMLForTextField.getFontTag(_loc8_[_loc10_ - 1].propertyName,16772489,12) + ": " + HTMLForTextField.getFontTag(_loc8_[_loc10_ - 1].propertyValue.toString(),65280,12);
                  (this.ui["currentLevelAddPropertyValue" + _loc10_] as Label).visible = false;
               }
               else
               {
                  (this.ui["currentLevelAddPropertyName" + _loc10_] as Label).visible = false;
                  (this.ui["currentLevelAddPropertyValue" + _loc10_] as Label).visible = false;
               }
               _loc10_++;
            }
            _loc8_ = _loc3_.preciouseAddPropertiesListOfNextLevel;
            _loc9_ = int(_loc8_.length);
            _loc11_ = 1;
            while(_loc11_ <= 4)
            {
               if(_loc11_ <= _loc9_ && !_loc4_)
               {
                  if((this.ui["upLevelAddPropertyName" + _loc11_] as Label).visible == false)
                  {
                     (this.ui["upLevelAddPropertyName" + _loc11_] as Label).visible = true;
                  }
                  (this.ui["upLevelAddPropertyName" + _loc11_] as Label).htmlText = HTMLForTextField.getFontTag(_loc8_[_loc11_ - 1].propertyName,16772489,12) + ": " + HTMLForTextField.getFontTag(_loc8_[_loc11_ - 1].propertyValue.toString(),65280,12);
                  (this.ui["upLevelAddPropertyValue" + _loc11_] as Label).visible = false;
               }
               else
               {
                  (this.ui["upLevelAddPropertyName" + _loc11_] as Label).visible = false;
                  (this.ui["upLevelAddPropertyValue" + _loc11_] as Label).visible = false;
               }
               _loc11_++;
            }
            if(!_loc4_)
            {
               this.ui.upLevelNeedTransLabel.visible = true;
               this.ui.upLevelNeedTransValue.visible = true;
               this.ui.nextLevelAddPropertytitle.x = 139;
               this.ui.nextLevelAddPropertytitle.y = 180;
               this.ui.nextLevelAddPropertytitle.text = Globalization.getString("hero.32");
               if(_loc3_.isRole)
               {
                  this.ui.upLevelNeedTransValue.htmlText = HTMLForTextField.getFontTag(Globalization.getString("copy.1"),16759090,12) + ":" + HTMLForTextField.getFontTag(_loc3_.preciouseNeedTransNum.toString(),65280,12);
               }
               else
               {
                  this.ui.upLevelNeedTransValue.htmlText = HTMLForTextField.getFontTag(Globalization.getString("trainHero.21"),16759090,12) + ":" + HTMLForTextField.getFontTag(_loc3_.preciouseNeedTransNum.toString(),65280,12);
               }
            }
            else
            {
               this.ui.upLevelNeedTransLabel.visible = false;
               this.ui.upLevelNeedTransValue.visible = false;
               this.ui.nextLevelAddPropertytitle.text = Globalization.getString("user.8");
               this.ui.nextLevelAddPropertytitle.x = 139 + 13;
               this.ui.nextLevelAddPropertytitle.y = 180 + 13;
            }
            this.ui.needPreciouseLevelValue.htmlText = HTMLForTextField.getFontTag(Globalization.getString("copy.1") + ": " + _loc3_.learnGoodWillSkillNeedLevel,65280,12);
            this.regetAllBagEquipes();
            this.refreshBagPageIndexer();
            this.refreshBagCurrentPageUI();
            this.setBagPageButtonesEnable();
            this.checkCurrentBagPageInfo();
            this._heromaxPage = Math.ceil(MainData.getInstance().groupData.numHeros() / MainData.getInstance().groupData.baseHeroMaxNum);
            this.ui.indexer.pageInfo.text = this._heroCurrentPage + 1 + "/" + this._heromaxPage;
            if(_loc3_.preciousType > 0)
            {
               if(this._likeItem == null)
               {
                  this._likeItem = new HeroGoodWillClassItem();
               }
               this._likeItem.id = _loc3_.preciousType.toString();
               this.ui.likeSlot.ini(this._likeItem);
            }
            else
            {
               this.ui.likeSlot.reset();
            }
            if(_loc3_.unPreciousType > 0)
            {
               if(this._unlikeItem == null)
               {
                  this._unlikeItem = new HeroGoodWillClassItem();
               }
               this._unlikeItem.id = _loc3_.unPreciousType.toString();
               this.ui.hateSlot.ini(this._unlikeItem);
            }
            else
            {
               this.ui.hateSlot.reset();
            }
            if(_loc3_.isRole)
            {
               this.ui.skillName.text = Globalization.getString("user.8");
               this.ui.skillSlot.reset();
               this.ui.learnSkillBtn.enabled = false;
               this.ui.learnSkillBtn.visible = false;
               this.ui.skillSlot.visible = false;
               this.ui.needPreciouseLevelLabel.visible = false;
               this.ui.needPreciouseLevelValue.visible = false;
            }
            else
            {
               this.ui.needPreciouseLevelLabel.visible = true;
               this.ui.needPreciouseLevelValue.visible = true;
               this.ui.learnSkillBtn.enabled = true;
               this.ui.learnSkillBtn.visible = true;
               this.ui.skillSlot.visible = true;
               if(MainData.getInstance().groupData.roleModle.hasLearnSkill(_loc3_.techSkill.id))
               {
                  this.ui.learnSkillBtn.text = Globalization.getString("hero.118");
               }
               else
               {
                  this.ui.learnSkillBtn.text = Globalization.getString("hero.6");
               }
               if(Boolean(_loc3_.techSkill) && _loc3_.techSkill.id > 0)
               {
                  this.ui.skillName.text = _loc3_.techSkill.name;
                  this.ui.skillSlot.tid = _loc3_.techSkill.id;
               }
               else
               {
                  this.ui.skillName.text = Globalization.getString("user.8");
                  this.ui.skillSlot.reset();
                  this.ui.learnSkillBtn.enabled = false;
                  this.ui.learnSkillBtn.visible = false;
                  this.ui.skillSlot.visible = false;
                  this.ui.needPreciouseLevelLabel.visible = false;
                  this.ui.needPreciouseLevelValue.visible = false;
               }
               this.ui.learnSkillBtn.removeEventListener(MouseEvent.CLICK,this.onLearnSkillClick);
               if(_loc3_.learnGoodWillSkillNeedLevel <= _loc3_.preciousLevel)
               {
                  this.ui.learnSkillBtn.enabled = true;
                  this.ui.learnSkillBtn.addEventListener(MouseEvent.CLICK,this.onLearnSkillClick);
               }
               else
               {
                  this.ui.learnSkillBtn.enabled = false;
               }
               if(MainData.getInstance().groupData.roleModle.hasLearnSkill(_loc3_.techSkill.id))
               {
                  this.ui.learnSkillBtn.enabled = false;
               }
            }
            this.ui.preciouseInherit.addEventListener(MouseEvent.CLICK,this.onPreciouseInheritButtonClick);
            this.ui.goodWillToolTipArea.tooltipClass = PreciousTooltip;
            this.ui.goodWillToolTipArea.showString = _loc3_.htid;
            this.ui.sendAllGift.addEventListener(MouseEvent.CLICK,this.onSendAllGiftBtnClick);
         }
      }
      
      private function setDress(param1:FashionDressSlot, param2:FashionDress = null) : void
      {
         var _loc3_:SlotItem = null;
         if(param2)
         {
            _loc3_ = new SlotItem();
            _loc3_.item = param2;
            param1.setItem(_loc3_,true);
            param1.heroid = this._currentSelected;
         }
         else
         {
            _loc3_ = new SlotItem();
            _loc3_.item = null;
            param1.setItem(_loc3_,false);
         }
      }
      
      private function setEquip(param1:EquipmentSlot, param2:Equipment = null) : void
      {
         var _loc3_:SlotItem = null;
         if(param2)
         {
            _loc3_ = new SlotItem();
            _loc3_.item = param2;
            param1.setItem(_loc3_,false,false);
            param1.heroid = this._currentSelected;
         }
         else
         {
            _loc3_ = new SlotItem();
            _loc3_.item = null;
            param1.setItem(_loc3_,false,false);
         }
      }
      
      private function getSlotByClass(param1:int) : EquipmentSlot
      {
         switch(param1)
         {
            case 1:
               return this.ui.slotWeapon;
            case 2:
               return this.ui.slotRing;
            case 3:
               return this.ui.slotBook;
            case 4:
               return this.ui.slotCloth;
            case 5:
               return this.ui.slotHat;
            case 6:
               return this.ui.slotMantle;
            case 7:
               return this.ui.slotNecklace;
            default:
               return null;
         }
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
      
      private function onSendAllGiftBtnClick(param1:MouseEvent) : void
      {
         var _loc2_:HeroDetailData = null;
         var _loc3_:uint = 0;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc6_:uint = 0;
         var _loc7_:int = 0;
         var _loc8_:RequestSendAllGiftADT = null;
         var _loc9_:uint = 0;
         if(!this.canSendGift())
         {
            return;
         }
         _loc2_ = this.getCurrentSeleHeroModel();
         if(Boolean(_loc2_) && Boolean(this._allEquip) && Boolean(this._allEquip.length))
         {
            _loc3_ = _loc2_.unPreciousType;
            _loc4_ = [];
            _loc5_ = int(this._allEquip.length);
            _loc6_ = 0;
            _loc7_ = 0;
            while(_loc7_ < _loc5_)
            {
               if(this._allEquip[_loc7_])
               {
                  _loc6_++;
               }
               if(Boolean(this._allEquip[_loc7_]) && this._allEquip[_loc7_].template.gift_type != _loc3_)
               {
                  _loc4_.push(this._allEquip[_loc7_]);
               }
               _loc7_++;
            }
            if(_loc4_.length)
            {
               _loc8_ = new RequestSendAllGiftADT();
               _loc8_.to = _loc2_.hid;
               _loc8_.goodLevel = this._sendGiftLastLevel;
               _loc8_.likeItemPercent = _loc2_.preciousPercent;
               _loc8_.likeType = _loc2_.preciousType;
               _loc8_.allItem = _loc4_;
               _loc9_ = _loc8_.refreshPreciouseBaseAddValue();
               this.sendNotification(NoticeConst.SHOW_SEND_ALL_GIFT_WINDOW,_loc8_);
            }
            else if(_loc6_ > 0)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("hero.137"),
                  "textFormat":TextFormatLib.red_14px
               });
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("hero.138"),
                  "textFormat":TextFormatLib.red_14px
               });
            }
         }
      }
      
      private function onPreciouseInheritButtonClick(param1:MouseEvent) : void
      {
         var _loc2_:HeroDetailData = null;
         if(MainData.getInstance().groupData.roleModle.level >= 35)
         {
            if(MainData.getInstance().groupData.idList.length > 2)
            {
               _loc2_ = MainData.getInstance().groupData.indexHeroByid(this._currentSelected);
               if(_loc2_)
               {
                  if(_loc2_.isRole)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.SHOW_PRECISOUE_INHERIT_WINDOW,MainData.getInstance().groupData.idList[1]);
                  }
                  else
                  {
                     AppFacade.instance.sendNotification(NoticeConst.SHOW_PRECISOUE_INHERIT_WINDOW,this._currentSelected);
                  }
               }
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("hero.131"),
                  "textFormat":TextFormatLib.red_14px
               });
            }
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("hero.130"),
               "textFormat":TextFormatLib.red_14px
            });
         }
      }
      
      private function onHeroSelectChange(param1:uint) : void
      {
         this._currentSelected = param1;
         this.getCurrentSeleHeroModel();
         this.refreshHeroProperties();
      }
      
      protected function onAddHeroMaxNumClick(param1:MouseEvent) : void
      {
         this.sendNotification(NoticeConst.SHOW_EXTENDS_MAX_HEROES_NUM_WINDOW);
      }
      
      private function onHeroLeftPageButtonClick() : void
      {
         var _loc1_:int = this._heroCurrentPage;
         if(MainData.getInstance().groupData.maxHeroNum > MainData.getInstance().groupData.baseHeroMaxNum && MainData.getInstance().groupData.numHeros() > MainData.getInstance().groupData.baseHeroMaxNum)
         {
            --this._heroCurrentPage;
            if(this._heroCurrentPage < 0)
            {
               this._heroCurrentPage = 0;
            }
            if(_loc1_ != this._heroCurrentPage)
            {
               this.refreshHeroPageItems();
            }
         }
      }
      
      private function onHeroRightPageButtonClick() : void
      {
         var _loc1_:int = this._heroCurrentPage;
         if(MainData.getInstance().groupData.maxHeroNum > MainData.getInstance().groupData.baseHeroMaxNum && MainData.getInstance().groupData.numHeros() > MainData.getInstance().groupData.baseHeroMaxNum)
         {
            ++this._heroCurrentPage;
            if(this._heroCurrentPage >= this._heromaxPage)
            {
               this._heroCurrentPage = this._heromaxPage - 1;
            }
            if(_loc1_ != this._heroCurrentPage)
            {
               this.refreshHeroPageItems();
            }
         }
      }
      
      protected function handleShowRole(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.CHAT_SHOWHERO,MainData.getInstance().groupData.indexHeroByid(this._currentSelected));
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
               this._currentSlot = this.getSlotByClass(_loc2_);
               this._currentSlot.filters = [new GlowFilter(16711680,1)];
            }
            if(param1.item.template is ITreasureInterface)
            {
               _loc2_ = (param1.item.template as ITreasureInterface).type;
               if(this._currentSlot)
               {
                  this._currentSlot.filters = [];
               }
               this._currentSlot = this.getTreasureSlotByClass(_loc2_);
               this._currentSlot.filters = [new GlowFilter(16711680,1)];
            }
         }
      }
      
      private function onDrop(param1:SlotItem) : void
      {
         var _loc2_:RequestSendGiftADT = null;
         if(this._currentSlot)
         {
            this._currentSlot.filters = [];
         }
         if(!this.canSendGift())
         {
            return;
         }
         if(param1)
         {
            if(param1.item.template is Template_GoodWill)
            {
               _loc2_ = new RequestSendGiftADT();
               _loc2_.hid = this._currentSelected;
               _loc2_.itemid = param1.item.item_id;
               _loc2_.itemNum = param1.item.item_num;
               _loc2_.gid = MainData.getInstance().bagData.userBag.getItemGid(param1.item);
               _loc2_.item = param1.item;
               _loc2_.goodLevel = this._sendGiftLastLevel;
               this.sendNotification(NoticeConst.SHOW_SEND_GIFT_TO_HEROE_WINDOW,_loc2_);
            }
         }
      }
      
      private function canSendGift() : Boolean
      {
         var _loc1_:HeroDetailData = null;
         if(MainData.getInstance().groupData.roleModle.level >= 35)
         {
            _loc1_ = MainData.getInstance().groupData.getHeroDataByHeroID(this._currentSelected);
            if(_loc1_.isPreciousLevelOverMax)
            {
               if(!_loc1_.isRole)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("hero.149"),
                     "textFormat":TextFormatLib.red_14px
                  });
               }
               else
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("hero.150"),
                     "textFormat":TextFormatLib.red_14px
                  });
               }
               return false;
            }
            return true;
         }
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("hero.112"),
            "textFormat":TextFormatLib.red_14px
         });
         return false;
      }
      
      protected function handleGiftGoldClick(param1:MouseEvent) : void
      {
         if(this.canSendGift())
         {
            if(MainData.getInstance().userData.fressSendGoldLeftTime > 0 || MainData.getInstance().userData.canSendGoldLeftTime > 0)
            {
               PopUpCenter.addPopUp(HeroPreciouseSendGoldWindow.NAME,new HeroPreciouseSendGoldWindow(),true,true,this._currentSelected);
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("hero.120"),
                  "textFormat":TextFormatLib.red_14px
               });
            }
         }
      }
      
      private function onBagSlotItemDoubleClick(param1:game.items.framework.items.Item) : void
      {
         var _loc2_:RequestSendGiftADT = null;
         if(!this.canSendGift())
         {
            return;
         }
         if(param1)
         {
            _loc2_ = new RequestSendGiftADT();
            _loc2_.hid = this._currentSelected;
            _loc2_.itemid = param1.item_id;
            _loc2_.itemNum = param1.item_num;
            _loc2_.gid = MainData.getInstance().bagData.userBag.getItemGid(param1);
            _loc2_.item = param1;
            _loc2_.goodLevel = this._sendGiftLastLevel;
            this.sendNotification(NoticeConst.SHOW_SEND_GIFT_TO_HEROE_WINDOW,_loc2_);
         }
      }
      
      protected function onLearnSkillClick(param1:MouseEvent) : void
      {
         var _loc2_:HeroEquipItemProxy = null;
         var _loc3_:HeroDetailData = null;
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step17))
         {
            _loc2_ = AppFacade.instance.retrieveProxy(HeroEquipItemProxy.NAME) as HeroEquipItemProxy;
            if(_loc2_)
            {
               _loc3_ = MainData.getInstance().groupData.indexHeroByid(this._currentSelected);
               if(Boolean(_loc3_) && Boolean(_loc3_.techSkill))
               {
                  _loc2_.learnGoodWillSkill(this._currentSelected,_loc3_.techSkill.id);
               }
            }
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("hero.122"),
               "textFormat":TextFormatLib.red_14px
            });
         }
      }
      
      private function get ui() : HeroPreciouseControlUI
      {
         return (this.getViewComponent() as HeroPreciousePage).ui;
      }
      
      public function get pageInfoADT() : PageInfoADT
      {
         var _loc1_:PageInfoADT = new PageInfoADT();
         _loc1_.selectedHid = this._currentSelected;
         _loc1_.pageNum = this._heroCurrentPage;
         return _loc1_;
      }
   }
}

