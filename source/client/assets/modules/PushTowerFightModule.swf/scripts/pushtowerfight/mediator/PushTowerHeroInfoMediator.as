package pushtowerfight.mediator
{
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   import game.data.PirateMediator;
   import game.data.group.HeroDataUtil;
   import game.data.skill.SkillAndBuffXMLManager;
   import game.items.framework.items.DevilFruit;
   import game.items.framework.items.Item;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.employeesList.ImageSelectAbleButton;
   import mmo.ui.control.slot.SlotItem;
   import pushtowerfight.view.formation.PushTowerHeroInfoWindow;
   import util.ChineseString;
   import util.Globalization;
   
   public class PushTowerHeroInfoMediator extends PirateMediator
   {
      
      public static var NAME:String = "PushTowerHeroInfoMediator";
      
      private var _ui:PushTowerHeroInfoWindow;
      
      private var _selected:ImageSelectAbleButton;
      
      private var _showItemA:Boolean = true;
      
      private var armyList:Array;
      
      private var currentPageIndex:int;
      
      private var maxPageIndex:Number;
      
      private var heroDic:Dictionary;
      
      public function PushTowerHeroInfoMediator(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
         this._ui = param2 as PushTowerHeroInfoWindow;
         this._ui.showHander = this.showHander;
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
         this._ui = null;
      }
      
      private function getURL(param1:uint) : String
      {
         var _loc2_:Object = this.heroDic[param1];
         var _loc3_:String = "";
         if(_loc2_)
         {
            _loc3_ = HeroDataUtil.indexHeroSmallHeadImgBytid(param1);
            return UrlManager.getHeroUrl(_loc3_);
         }
         throw new Error("::bug id : 2012-3-16 21:46:11");
      }
      
      private function refreshInfo(param1:uint) : void
      {
         var _loc3_:SlotItem = null;
         var _loc4_:Item = null;
         var _loc5_:DevilFruit = null;
         var _loc2_:Object = this.heroDic[param1];
         if(_loc2_)
         {
            this._ui.level.text = "Lv." + _loc2_.level;
            this._ui.nameOfHero.text = _loc2_.name;
            this._ui.nameOfHero.x = this._ui.level.x + this._ui.level.width + 5;
            if(_loc2_.currentHP >= 0)
            {
               this._ui.hp.updateProgressByVal(_loc2_.currentHP,_loc2_.maxHP);
               if(_loc2_.maxHP >= 1000000)
               {
                  this._ui.hp.valueInfo.text = ChineseString.desNum(_loc2_.currentHP,0) + "/" + ChineseString.desNum(_loc2_.maxHP,0);
               }
               else
               {
                  this._ui.hp.valueInfo.text = _loc2_.currentHP + "/" + _loc2_.maxHP;
               }
            }
            else
            {
               this._ui.hp.updateProgressByVal(0,_loc2_.maxHP);
            }
            this._ui.rage.updateProgressByVal(_loc2_.currentAngryPoint,_loc2_.maxAngryPoint);
            this._ui.simpleSkill.text = Globalization.getString("trainHero.18") + ":" + SkillAndBuffXMLManager.indexSkillName(uint(_loc2_.attackSkill));
            this._ui.rageSkill.text = Globalization.getString("trainHero.19") + ":" + SkillAndBuffXMLManager.indexSkillName(uint(_loc2_.rageSkill));
            this._ui.devilApple1.clearInfo();
            this._ui.devilApple2.clearInfo();
            this._ui.devilApple3.clearInfo();
            this._ui.devilApple2.visible = false;
            this._ui.devilApple3.visible = false;
            if(_loc2_.daimonApple != null)
            {
               if(_loc2_.daimonApple[0] != null && Boolean(_loc2_.daimonApple[0].hasOwnProperty("item_id")))
               {
                  _loc4_ = PushTowerItemFactory.creatItem(_loc2_.daimonApple[0],false,false);
                  _loc3_ = new SlotItem();
                  _loc3_.item = _loc4_;
                  _loc3_.num = 1;
                  this._ui.devilApple1.setItem(_loc3_,false,false,false,false);
                  this._ui.devilApple1.visible = true;
               }
               else
               {
                  this._ui.devilApple1.clearInfo();
                  this._ui.devilApple1.visible = false;
               }
               if(_loc2_.daimonApple[1] != null && Boolean(_loc2_.daimonApple[1].hasOwnProperty("item_id")))
               {
                  _loc4_ = PushTowerItemFactory.creatItem(_loc2_.daimonApple[1],false,false);
                  _loc3_ = new SlotItem();
                  _loc3_.item = _loc4_;
                  _loc3_.num = 1;
                  this._ui.devilApple2.setItem(_loc3_,false,false,false,false);
                  this._ui.devilApple2.visible = true;
               }
               else
               {
                  this._ui.devilApple2.clearInfo();
                  this._ui.devilApple2.visible = false;
               }
               if(_loc2_.daimonApple[2] != null && Boolean(_loc2_.daimonApple[2].hasOwnProperty("item_id")))
               {
                  _loc4_ = PushTowerItemFactory.creatItem(_loc2_.daimonApple[2],false,false);
                  _loc3_ = new SlotItem();
                  _loc3_.item = _loc4_;
                  _loc3_.num = 1;
                  this._ui.devilApple3.setItem(_loc3_,false,false,false,false);
                  this._ui.devilApple3.visible = true;
               }
               else
               {
                  this._ui.devilApple3.clearInfo();
                  this._ui.devilApple3.visible = false;
               }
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
      
      public function showHander(param1:Object = null) : void
      {
         var i:int;
         var htid:int = 0;
         var num:int = 0;
         var xml:XML = null;
         var one:Object = null;
         var devilFruitSkillArr:String = null;
         var data:Object = param1;
         this._ui.title = Globalization.getString("battle.52");
         this.heroDic = new Dictionary();
         this.armyList = [];
         for each(htid in data)
         {
            xml = XmlManager.tuitu_hero.elements().(@htid == htid)[0];
            one = {};
            one.level = int(xml.@level);
            one.name = String(xml.@name);
            one.currentHP = int(xml.@hp);
            one.maxHP = int(xml.@hp);
            one.currentAngryPoint = int(xml.@rage);
            one.maxAngryPoint = int(xml.@rage);
            one.attackSkill = int(String(xml.@normalAtk).split(",")[0]);
            one.rageSkill = int(xml.@rageAtkSkill);
            devilFruitSkillArr = String(xml.@devilFruitSkill) == "" ? null : String(xml.@devilFruitSkill).split(",")[0];
            one.daimonApple = Boolean(devilFruitSkillArr) && int(devilFruitSkillArr.split("|")[1]) != 0 ? [{
               "item_id":int(devilFruitSkillArr.split("|")[1]),
               "item_template_id":int(devilFruitSkillArr.split("|")[1])
            }] : null;
            this.heroDic[htid] = one;
            this.armyList.push(one);
         }
         num = 2;
         if(this.armyList)
         {
            num = int(this.armyList.length);
         }
         if(num > 5)
         {
            num = 5;
         }
         i = 1;
         while(i <= 5)
         {
            if(Boolean(this.armyList) && Boolean(this.armyList[i - 1]))
            {
               (this._ui["img" + i] as ImageSelectAbleButton).imageURLgetter = this.getURL;
               (this._ui["img" + i] as ImageSelectAbleButton).tid = data[i - 1];
               (this._ui["img" + i] as ImageSelectAbleButton).selectedChangeCallBack = this.onSelectCallBack;
               (this._ui["img" + i] as ImageSelectAbleButton).visible = true;
            }
            else
            {
               (this._ui["img" + i] as ImageSelectAbleButton).reset();
               (this._ui["img" + i] as ImageSelectAbleButton).visible = false;
            }
            i++;
         }
         if(Boolean(this.armyList) && this.armyList.length <= 5)
         {
            this._ui.leftBtn.enabled = false;
            this._ui.rightBtn.enabled = false;
         }
         else
         {
            this.currentPageIndex = 0;
            this.maxPageIndex = Math.floor(this.armyList.length / 5);
            this._ui.leftBtn.enabled = false;
            this._ui.leftBtn.addEventListener(MouseEvent.CLICK,this.onLeftBtnClick);
            this._ui.rightBtn.addEventListener(MouseEvent.CLICK,this.onRightBtnClick);
         }
         this._selected = this._ui["img1"] as ImageSelectAbleButton;
         (this._ui["img1"] as ImageSelectAbleButton).selected = true;
         this.refreshInfo(this._selected.tid);
      }
      
      private function onLeftBtnClick(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         --this.currentPageIndex;
         this.refreshCurrentPageButton();
         this.refreshCurrentPageItem();
      }
      
      private function onRightBtnClick(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         ++this.currentPageIndex;
         this.refreshCurrentPageButton();
         this.refreshCurrentPageItem();
      }
      
      private function refreshCurrentPageItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 1;
         while(_loc1_ <= 5)
         {
            _loc2_ = this.currentPageIndex * 5 + _loc1_ - 1;
            if(Boolean(this.armyList) && Boolean(this.armyList[_loc2_]))
            {
               (this._ui["img" + _loc1_] as ImageSelectAbleButton).imageURLgetter = this.getURL;
               (this._ui["img" + _loc1_] as ImageSelectAbleButton).tid = this.armyList[_loc2_];
               (this._ui["img" + _loc1_] as ImageSelectAbleButton).selectedChangeCallBack = this.onSelectCallBack;
               (this._ui["img" + _loc1_] as ImageSelectAbleButton).visible = true;
            }
            else
            {
               (this._ui["img" + _loc1_] as ImageSelectAbleButton).reset();
               (this._ui["img" + _loc1_] as ImageSelectAbleButton).visible = false;
            }
            _loc1_++;
         }
         this.onSelectCallBack(this._ui["img" + 1]);
      }
      
      private function refreshCurrentPageButton() : void
      {
         if(this.currentPageIndex < 0)
         {
            this.currentPageIndex = 0;
         }
         if(this.currentPageIndex >= this.maxPageIndex)
         {
            this.currentPageIndex = this.maxPageIndex;
         }
         if(this.currentPageIndex == 0)
         {
            if(this._ui.leftBtn.enabled)
            {
               this._ui.leftBtn.enabled = false;
            }
         }
         else if(!this._ui.leftBtn.enabled)
         {
            this._ui.leftBtn.enabled = true;
         }
         if(this.currentPageIndex >= this.maxPageIndex)
         {
            this.currentPageIndex = this.maxPageIndex;
            this._ui.rightBtn.enabled = false;
         }
         else if(!this._ui.rightBtn.enabled)
         {
            this._ui.rightBtn.enabled = true;
         }
      }
   }
}

