package application.view.battleInfo.HeroPropertyPanel.property
{
   import application.model.BattleDataProxy;
   import application.model.BattleItemFactory;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.group.HeroDataUtil;
   import game.data.skill.SkillAndBuffXMLManager;
   import game.items.framework.items.DevilFruit;
   import game.items.framework.items.Equipment;
   import game.items.framework.items.Item;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.employeesList.ImageSelectAbleButton;
   import game.modules.user.view.HeroNatureSkillData;
   import game.mvc.AppFacade;
   import mmo.ui.control.customTooltip.CustomToolTipManager;
   import mmo.ui.control.slot.SlotItem;
   import model.GameResultModel;
   import model.PlayerListModel;
   import model.PlayerModel;
   import util.ChineseString;
   import util.Globalization;
   
   public class HeroInfoWinInnerControler
   {
      
      private var _ui:HeroInfoWindow;
      
      private var _selected:ImageSelectAbleButton;
      
      private var _showIndex:int = 1;
      
      private var _armyList:Array;
      
      private var _currentPageIndex:int;
      
      private var _maxPageIndex:Number;
      
      public var findPlayerModel:Function;
      
      public var findTeamList:Function;
      
      public var showAngryPoint:Boolean = true;
      
      private var curNatureSkillData:HeroNatureSkillData;
      
      public function HeroInfoWinInnerControler()
      {
         super();
         this.findPlayerModel = this.doFindPlayerModel;
         this.findTeamList = this.doFindTeamList;
      }
      
      public function dispose() : void
      {
         this._selected = null;
      }
      
      private function getURL(param1:uint) : String
      {
         var _loc2_:PlayerModel = this.findPlayerModel(param1);
         var _loc3_:String = "";
         if(_loc2_)
         {
            _loc3_ = HeroDataUtil.indexHeroSmallHeadImgBytid(_loc2_.modelid);
            return UrlManager.getHeroUrl(_loc3_);
         }
         throw new Error("::bug id : 2012-3-16 21:46:11");
      }
      
      private function refreshInfo(param1:uint) : void
      {
         var slotItem:SlotItem = null;
         var item:game.items.framework.items.Item = null;
         var showCardWindow:Boolean = false;
         var battleDataProxy:BattleDataProxy = null;
         var f:DevilFruit = null;
         var xml:XML = null;
         var devilFruitSkillArr:String = null;
         var isRole:Boolean = false;
         var id:uint = param1;
         var playeModel:PlayerModel = this.findPlayerModel(id);
         CurrentSelectHeroUtil.currentSelectedHeroInfoModel = playeModel;
         if(playeModel)
         {
            this._ui.level.text = "Lv." + playeModel.level;
            this._ui.nameOfHero.text = playeModel.name;
            this._ui.nameOfHero.x = this._ui.level.x + this._ui.level.width + 5;
            if(playeModel.currentHP >= 0)
            {
               this._ui.hp.updateProgressByVal(playeModel.currentHP,playeModel.maxHP);
               if(playeModel.maxHP >= 1000000)
               {
                  this._ui.hp.valueInfo.text = ChineseString.desNum(playeModel.currentHP,0) + "/" + ChineseString.desNum(playeModel.maxHP,0);
               }
               else
               {
                  this._ui.hp.valueInfo.text = playeModel.currentHP + "/" + playeModel.maxHP;
               }
            }
            else
            {
               this._ui.hp.updateProgressByVal(0,playeModel.maxHP);
            }
            if(!this.showAngryPoint)
            {
               this._ui.rage.visible = false;
            }
            else
            {
               this._ui.rage.updateProgressByVal(playeModel.currentAngryPoint,playeModel.maxAngryPoint);
            }
            this._ui.simpleSkill.text = Globalization.getString("trainHero.18") + ":" + SkillAndBuffXMLManager.indexSkillName(uint(playeModel.attackSkill));
            this._ui.rageSkill.text = Globalization.getString("trainHero.19") + ":" + SkillAndBuffXMLManager.indexSkillName(uint(playeModel.rageSkill));
            battleDataProxy = AppFacade.instance.retrieveProxy(BattleDataProxy.NAME) as BattleDataProxy;
            if(Boolean(battleDataProxy) && battleDataProxy.gameResult.type == GameResultModel.PUSH_TOWER)
            {
               this._ui.devilApple1.clearInfo();
               this._ui.devilApple2.visible = false;
               this._ui.devilApple3.visible = false;
               xml = XmlManager.tuitu_hero.elements().(@htid == playeModel.modelid)[0];
               devilFruitSkillArr = String(xml.@devilFruitSkill) == "" ? null : String(xml.@devilFruitSkill).split(",")[0];
               playeModel.daimonApple = Boolean(devilFruitSkillArr) && int(devilFruitSkillArr.split("|")[1]) != 0 ? [{
                  "item_id":int(devilFruitSkillArr.split("|")[1]),
                  "item_template_id":int(devilFruitSkillArr.split("|")[1])
               }] : null;
            }
            if(playeModel.daimonApple != null)
            {
               if(playeModel.daimonApple[0] != null && Boolean(playeModel.daimonApple[0].hasOwnProperty("item_id")))
               {
                  item = BattleItemFactory.creatItem(playeModel.daimonApple[0],false,false);
                  slotItem = new SlotItem();
                  slotItem.item = item;
                  slotItem.num = 1;
                  this._ui.devilApple1.setItem(slotItem,false,false,false,false);
                  this._ui.devilApple1.visible = true;
               }
               else
               {
                  this._ui.devilApple1.clearInfo();
                  this._ui.devilApple1.visible = false;
               }
               if(playeModel.daimonApple[1] != null && Boolean(playeModel.daimonApple[1].hasOwnProperty("item_id")))
               {
                  item = BattleItemFactory.creatItem(playeModel.daimonApple[1],false,false);
                  slotItem = new SlotItem();
                  slotItem.item = item;
                  slotItem.num = 1;
                  this._ui.devilApple2.setItem(slotItem,false,false,false,false);
                  this._ui.devilApple2.visible = true;
               }
               else
               {
                  this._ui.devilApple2.clearInfo();
                  this._ui.devilApple2.visible = false;
               }
               if(playeModel.daimonApple[2] != null && Boolean(playeModel.daimonApple[2].hasOwnProperty("item_id")))
               {
                  item = BattleItemFactory.creatItem(playeModel.daimonApple[2],false,false);
                  slotItem = new SlotItem();
                  slotItem.item = item;
                  slotItem.num = 1;
                  this._ui.devilApple3.setItem(slotItem,false,false,false,false);
                  this._ui.devilApple3.visible = true;
               }
               else
               {
                  this._ui.devilApple3.clearInfo();
                  this._ui.devilApple3.visible = false;
               }
            }
            this._ui.dress.visible = true;
            if(Boolean(playeModel) && Boolean(playeModel.dressList) && playeModel.dressList.counter > 0)
            {
               slotItem = new SlotItem();
               slotItem.item = playeModel.dressList.getDressAt(1);
               slotItem.num = 1;
               this._ui.dress.setItem(slotItem,false,false,false,false);
            }
            else
            {
               this._ui.dress.clearInfo();
               if(!HeroDataUtil.isRoleHero(playeModel.modelid))
               {
                  this._ui.dress.visible = false;
               }
            }
         }
         if(this._showIndex == 1)
         {
            isRole = false;
            if(HeroDataUtil.isRoleHero(playeModel.modelid))
            {
               isRole = true;
            }
            this.refreshInfoOfItemA(id,isRole);
         }
         else if(this._showIndex == 2)
         {
            this.refreshInfoOfItemB(id);
         }
         else if(this._showIndex == 3)
         {
            this.refreshInfoOfItemC(id);
         }
         this.refreshInfoOfItemD(id);
      }
      
      private function refreshInfoOfItemD(param1:int) : void
      {
         var curNatureId:int = 0;
         var xmlSkillUp:XML = null;
         var talentId:int = 0;
         var hid:int = param1;
         var playeModel:PlayerModel = this.findPlayerModel(hid);
         if(MainData.getInstance().manlyData.judeAfterTwoManlyHero(playeModel.modelid))
         {
            curNatureId = 0;
            if(playeModel.natureSkillLv > 1)
            {
               xmlSkillUp = XmlManager.heroTalentUpXml.elements().(@heroId == playeModel.modelid)[0];
               curNatureId = int(xmlSkillUp.@["idLevel_" + String(playeModel.natureSkillLv)]);
            }
            else
            {
               curNatureId = int(XmlManager.heroTemplete.children().(@htid == playeModel.modelid).attribute("talentId"));
            }
            if(this.curNatureSkillData != null)
            {
               this.curNatureSkillData = null;
            }
            this.curNatureSkillData = new HeroNatureSkillData();
            this.curNatureSkillData.setInfo(playeModel.modelid,curNatureId);
            this._ui.natureSkillIcon.setData(this.curNatureSkillData);
            this._ui.natureSkillIcon.visible = true;
         }
         else
         {
            talentId = int(XmlManager.tuitu_hero.children().(@htid == playeModel.modelid).attribute("talentId"));
            if(talentId != 0)
            {
               if(this.curNatureSkillData != null)
               {
                  this.curNatureSkillData = null;
               }
               this.curNatureSkillData = new HeroNatureSkillData();
               this.curNatureSkillData.setInfo(playeModel.modelid,talentId);
               this._ui.natureSkillIcon.setData(this.curNatureSkillData,false);
               this._ui.natureSkillIcon.visible = true;
            }
            else
            {
               this._ui.natureSkillIcon.visible = false;
            }
         }
      }
      
      private function refreshInfoOfItemC(param1:int) : void
      {
         this._ui.showByIndex(3);
         var _loc2_:PlayerModel = this.findPlayerModel(param1);
         if(!_loc2_ || !_loc2_.elements || _loc2_.elements.length == 0)
         {
            return;
         }
         this._ui.elementInfo.addItems(_loc2_.elements);
      }
      
      private function refreshInfoOfItemB(param1:uint) : void
      {
         this._ui.showByIndex(2);
         var _loc2_:PlayerModel = this.findPlayerModel(param1);
         if(!_loc2_ || !_loc2_.treasures || _loc2_.treasures.length == 0)
         {
            return;
         }
         this._ui.treasureInfo.addItems(_loc2_.treasures);
      }
      
      private function refreshInfoOfItemA(param1:uint, param2:Boolean) : void
      {
         var _loc4_:Equipment = null;
         var _loc5_:SlotItem = null;
         var _loc6_:game.items.framework.items.Item = null;
         this._ui.showByIndex(1,param2);
         var _loc3_:PlayerModel = this.findPlayerModel(param1);
         if(_loc3_)
         {
            if(_loc3_.equipInfo != null)
            {
               if(_loc3_.equipInfo[1] != null && Boolean(_loc3_.equipInfo[1].hasOwnProperty("item_template_id")))
               {
                  _loc6_ = BattleItemFactory.creatItem(_loc3_.equipInfo[1],false,false);
                  _loc5_ = new SlotItem();
                  _loc5_.item = _loc6_;
                  this._ui.weapon.setItem(_loc5_,false,false,false,false);
                  CustomToolTipManager.instance.remove(this._ui.weapon);
               }
               else
               {
                  this._ui.weapon.clearInfo();
               }
               if(_loc3_.equipInfo[2] != null && Boolean(_loc3_.equipInfo[2].hasOwnProperty("item_template_id")))
               {
                  _loc6_ = BattleItemFactory.creatItem(_loc3_.equipInfo[2],false,false);
                  _loc5_ = new SlotItem();
                  _loc5_.item = _loc6_;
                  this._ui.ring.setItem(_loc5_,false,false,false,false);
                  CustomToolTipManager.instance.remove(this._ui.ring);
               }
               else
               {
                  this._ui.ring.clearInfo();
               }
               if(_loc3_.equipInfo[3] != null && Boolean(_loc3_.equipInfo[3].hasOwnProperty("item_template_id")))
               {
                  _loc6_ = BattleItemFactory.creatItem(_loc3_.equipInfo[3],false,false);
                  _loc5_ = new SlotItem();
                  _loc5_.item = _loc6_;
                  this._ui.book.setItem(_loc5_,false,false,false,false);
                  CustomToolTipManager.instance.remove(this._ui.book);
               }
               else
               {
                  this._ui.book.clearInfo();
               }
               if(_loc3_.equipInfo[4] != null && Boolean(_loc3_.equipInfo[4].hasOwnProperty("item_template_id")))
               {
                  _loc6_ = BattleItemFactory.creatItem(_loc3_.equipInfo[4],false,false);
                  _loc5_ = new SlotItem();
                  _loc5_.item = _loc6_;
                  this._ui.cloth.setItem(_loc5_,false,false,false,false);
                  CustomToolTipManager.instance.remove(this._ui.cloth);
               }
               else
               {
                  this._ui.cloth.clearInfo();
               }
               if(_loc3_.equipInfo[5] != null && Boolean(_loc3_.equipInfo[5].hasOwnProperty("item_template_id")))
               {
                  _loc6_ = BattleItemFactory.creatItem(_loc3_.equipInfo[5],false,false);
                  _loc5_ = new SlotItem();
                  _loc5_.item = _loc6_;
                  this._ui.hat.setItem(_loc5_,false,false,false,false);
                  CustomToolTipManager.instance.remove(this._ui.hat);
               }
               else
               {
                  this._ui.hat.clearInfo();
               }
               if(_loc3_.equipInfo[6] != null && Boolean(_loc3_.equipInfo[6].hasOwnProperty("item_template_id")))
               {
                  _loc6_ = BattleItemFactory.creatItem(_loc3_.equipInfo[6],false,false);
                  _loc5_ = new SlotItem();
                  _loc5_.item = _loc6_;
                  this._ui.mantle.setItem(_loc5_,false,false,false,false);
                  CustomToolTipManager.instance.remove(this._ui.mantle);
               }
               else
               {
                  this._ui.mantle.clearInfo();
               }
               if(_loc3_.equipInfo[7] != null && Boolean(_loc3_.equipInfo[7].hasOwnProperty("item_template_id")))
               {
                  _loc6_ = BattleItemFactory.creatItem(_loc3_.equipInfo[7],false,false);
                  _loc5_ = new SlotItem();
                  _loc5_.item = _loc6_;
                  this._ui.necklace.setItem(_loc5_,false,false,false,false);
                  CustomToolTipManager.instance.remove(this._ui.necklace);
               }
               else
               {
                  this._ui.necklace.clearInfo();
               }
               if(_loc3_.partnerdress != null && Boolean(_loc3_.partnerdress[1].hasOwnProperty("item_template_id")))
               {
                  _loc6_ = BattleItemFactory.creatItem(_loc3_.partnerdress[1],false,false);
                  _loc5_ = new SlotItem();
                  _loc5_.item = _loc6_;
                  this._ui.partnerDress.setItem(_loc5_,false,false,false,false);
                  CustomToolTipManager.instance.remove(this._ui.partnerDress);
               }
               else
               {
                  this._ui.partnerDress.clearInfo();
               }
            }
            else
            {
               this._ui.weapon.clearInfo();
               this._ui.ring.clearInfo();
               this._ui.book.clearInfo();
               this._ui.cloth.clearInfo();
               this._ui.hat.clearInfo();
               this._ui.mantle.clearInfo();
               this._ui.necklace.clearInfo();
               this._ui.partnerDress.clearInfo();
            }
         }
      }
      
      private function onSelectCallBack(param1:ImageSelectAbleButton) : void
      {
         if(this._selected == null)
         {
            this._selected = param1;
            this.refreshInfo(this._selected.tid);
         }
         else
         {
            this._selected.selected = false;
            this._selected = param1;
            this._selected.selected = true;
            this.refreshInfo(this._selected.tid);
         }
      }
      
      public function get ui() : HeroInfoWindow
      {
         return this._ui;
      }
      
      public function set ui(param1:HeroInfoWindow) : void
      {
         this._ui = param1;
         this._ui.title = Globalization.getString("battle.52");
         this._armyList = this.findTeamList(this.ui.teamid);
         var _loc2_:int = 2;
         if(this._armyList)
         {
            _loc2_ = int(this._armyList.length);
         }
         if(_loc2_ > 5)
         {
            _loc2_ = 5;
         }
         this.ui.showItemA.addEventListener(MouseEvent.CLICK,this.onShowItemA);
         this.ui.showItemB.addEventListener(MouseEvent.CLICK,this.onShowItemB);
         this.ui.showItemC.addEventListener(MouseEvent.CLICK,this.onShowItemC);
         var _loc3_:int = 1;
         while(_loc3_ <= 5)
         {
            if(Boolean(this._armyList) && Boolean(this._armyList[_loc3_ - 1]))
            {
               (this.ui["img" + _loc3_] as ImageSelectAbleButton).imageURLgetter = this.getURL;
               (this.ui["img" + _loc3_] as ImageSelectAbleButton).tid = this._armyList[_loc3_ - 1];
               (this.ui["img" + _loc3_] as ImageSelectAbleButton).selectedChangeCallBack = this.onSelectCallBack;
               (this.ui["img" + _loc3_] as ImageSelectAbleButton).visible = true;
            }
            else
            {
               (this.ui["img" + _loc3_] as ImageSelectAbleButton).reset();
               (this.ui["img" + _loc3_] as ImageSelectAbleButton).visible = false;
            }
            _loc3_++;
         }
         if(Boolean(this._armyList) && this._armyList.length <= 5)
         {
            this.ui.leftBtn.enabled = false;
            this.ui.rightBtn.enabled = false;
         }
         else
         {
            this._currentPageIndex = 0;
            this._maxPageIndex = Math.floor(this._armyList.length / 5);
            this.ui.leftBtn.enabled = false;
            this.ui.leftBtn.addEventListener(MouseEvent.CLICK,this.onLeftBtnClick);
            this.ui.rightBtn.addEventListener(MouseEvent.CLICK,this.onRightBtnClick);
         }
         this._selected = this.ui["img1"] as ImageSelectAbleButton;
         (this.ui["img1"] as ImageSelectAbleButton).selected = true;
         this.refreshInfo(this._selected.tid);
      }
      
      private function onLeftBtnClick(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         --this._currentPageIndex;
         this.refreshCurrentPageButton();
         this.refreshCurrentPageItem();
      }
      
      private function onRightBtnClick(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         ++this._currentPageIndex;
         this.refreshCurrentPageButton();
         this.refreshCurrentPageItem();
      }
      
      private function refreshCurrentPageItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 1;
         while(_loc1_ <= 5)
         {
            _loc2_ = this._currentPageIndex * 5 + _loc1_ - 1;
            if(Boolean(this._armyList) && Boolean(this._armyList[_loc2_]))
            {
               (this.ui["img" + _loc1_] as ImageSelectAbleButton).imageURLgetter = this.getURL;
               (this.ui["img" + _loc1_] as ImageSelectAbleButton).tid = this._armyList[_loc2_];
               (this.ui["img" + _loc1_] as ImageSelectAbleButton).selectedChangeCallBack = this.onSelectCallBack;
               (this.ui["img" + _loc1_] as ImageSelectAbleButton).visible = true;
            }
            else
            {
               (this.ui["img" + _loc1_] as ImageSelectAbleButton).reset();
               (this.ui["img" + _loc1_] as ImageSelectAbleButton).visible = false;
            }
            _loc1_++;
         }
         this.onSelectCallBack(this.ui["img" + 1]);
      }
      
      private function refreshCurrentPageButton() : void
      {
         if(this._currentPageIndex < 0)
         {
            this._currentPageIndex = 0;
         }
         if(this._currentPageIndex >= this._maxPageIndex)
         {
            this._currentPageIndex = this._maxPageIndex;
         }
         if(this._currentPageIndex == 0)
         {
            if(this.ui.leftBtn.enabled)
            {
               this.ui.leftBtn.enabled = false;
            }
         }
         else if(!this.ui.leftBtn.enabled)
         {
            this.ui.leftBtn.enabled = true;
         }
         if(this._currentPageIndex >= this._maxPageIndex)
         {
            this._currentPageIndex = this._maxPageIndex;
            this.ui.rightBtn.enabled = false;
         }
         else if(!this.ui.rightBtn.enabled)
         {
            this.ui.rightBtn.enabled = true;
         }
      }
      
      protected function onShowItemA(param1:MouseEvent) : void
      {
         this._showIndex = 1;
         this._selected && this.refreshInfo(this._selected.tid);
      }
      
      protected function onShowItemB(param1:Event) : void
      {
         this._showIndex = 2;
         this._selected && this.refreshInfo(this._selected.tid);
      }
      
      protected function onShowItemC(param1:Event) : void
      {
         this._showIndex = 3;
         this._selected && this.refreshInfo(this._selected.tid);
      }
      
      public function doFindPlayerModel(param1:int) : PlayerModel
      {
         return PlayerListModel.instance.indexPlayer(param1);
      }
      
      public function doFindTeamList(param1:int = 2) : Array
      {
         if(param1 == 2)
         {
            return PlayerListModel.instance.teamBList;
         }
         return PlayerListModel.instance.teamAList;
      }
   }
}

