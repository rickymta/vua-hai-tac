package game.modules.user.mediator
{
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.data.MainData;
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
   import game.manager.KeyboardManager;
   import game.modules.bag.mediator.BagMenuLabelType;
   import game.modules.user.model.RequestEquipItemADT;
   import game.modules.user.view.HeroInfoWindowControlersUI;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ui.control.menu.Menu;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import mmo.ui.event.ListEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import util.Globalization;
   
   public class HeroBagEquipmentsOfFrendsPanelMediator extends Mediator
   {
      
      public static const NAME:String = "HeroBagEquipmentsOfFrendsPanelMediator";
      
      private var _currentPage:uint;
      
      private var _totalPage:uint;
      
      private var _freshData:Array;
      
      private var _pageItemNum:uint = 15;
      
      private var MIN_PAGE_VALUE:uint = 1;
      
      public function HeroBagEquipmentsOfFrendsPanelMediator(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [HeroesInfoMediator.REFRESH_HERO_BAG];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:HeroInfoWindowControlersUI = null;
         switch(param1.getName())
         {
            case HeroesInfoMediator.REFRESH_HERO_BAG:
               _loc2_ = this.viewComponent as HeroInfoWindowControlersUI;
               if(_loc2_)
               {
                  if(_loc2_.equipUI.visible)
                  {
                     this.regetHeroEquipes();
                     this._currentPage = 0;
                  }
                  else if(_loc2_.treasureUI.visible)
                  {
                     this.regetHeroTreasures();
                     this._currentPage = 0;
                  }
                  else if(_loc2_.elementSlotUI.visible)
                  {
                     this.regetHeroElements();
                     this._currentPage = 0;
                  }
                  this.refreshPageIndexer(this._freshData);
                  this.refreshPageData(this._freshData);
                  this.setPageButtonesEnable();
               }
         }
      }
      
      private function refreshPageIndexer(param1:Array) : void
      {
         this._totalPage = Math.ceil(param1.length / this._pageItemNum);
         if(this._currentPage == 0 || this._currentPage * this._pageItemNum < this._totalPage)
         {
            this._currentPage = this.MIN_PAGE_VALUE;
         }
         var _loc2_:HeroInfoWindowControlersUI = this.viewComponent as HeroInfoWindowControlersUI;
         _loc2_.bagEquipIndexer.leftCallBack = this.onPageToLeft;
         _loc2_.bagEquipIndexer.rightCallBack = this.onPageToRight;
         _loc2_.bagEquipIndexer.pageInfo.text = this._currentPage + "/" + this._totalPage;
         _loc2_.bagEquipIndexer.leftButton.enabled = true;
         _loc2_.bagEquipIndexer.rightButton.enabled = true;
      }
      
      private function regetHeroEquipes() : void
      {
         var _loc1_:int = MainData.getInstance().bagData.userBag.getLastGridsNum();
         this._freshData = MainData.getInstance().bagData.userBag.getItemsByCondition(this.equipmentsFilter);
         this._freshData.sortOn(["quality","lvLimit","type"],[Array.DESCENDING,Array.DESCENDING,Array.NUMERIC]);
         var _loc2_:uint = uint(MainData.getInstance().bagData.userBag.currentGrids);
         if(_loc1_ > 0)
         {
            this._freshData.length += _loc1_;
         }
      }
      
      private function regetHeroTreasures() : void
      {
         var _loc1_:int = MainData.getInstance().bagData.userBag.getLastGridsNum();
         this._freshData = MainData.getInstance().bagData.userBag.getItemsByCondition(this.treasuresFilter);
         this._freshData.sortOn(["quality","lvLimit","type"],[Array.DESCENDING,Array.DESCENDING,Array.NUMERIC]);
         var _loc2_:uint = uint(MainData.getInstance().bagData.userBag.currentGrids);
         if(_loc1_ > 0)
         {
            this._freshData.length += _loc1_;
         }
      }
      
      private function regetHeroElements() : void
      {
         var _loc1_:int = MainData.getInstance().bagData.userBag.getLastGridsNum();
         this._freshData = MainData.getInstance().bagData.userBag.getItemsByCondition(this.elementsFilter);
         this._freshData.sortOn(["quality","lvLimit","type"],[Array.DESCENDING,Array.DESCENDING,Array.NUMERIC]);
         var _loc2_:uint = uint(MainData.getInstance().bagData.userBag.currentGrids);
         if(_loc1_ > 0)
         {
            this._freshData.length += _loc1_;
         }
      }
      
      protected function equipmentsFilter(param1:game.items.framework.items.Item) : Boolean
      {
         if(param1.template is IEquipmentInterface || param1.template is IDressInterface || param1.template is IPartnerDress)
         {
            return true;
         }
         return false;
      }
      
      protected function treasuresFilter(param1:game.items.framework.items.Item) : Boolean
      {
         if(param1.template is ITreasureInterface)
         {
            return true;
         }
         return false;
      }
      
      protected function elementsFilter(param1:game.items.framework.items.Item) : Boolean
      {
         if(param1.template is IElementInterface)
         {
            if(Template_Element(param1.template).type > 0)
            {
               return true;
            }
         }
         return false;
      }
      
      private function onPageToLeft() : void
      {
         if(this._currentPage > this.MIN_PAGE_VALUE)
         {
            --this._currentPage;
         }
         this.setPageButtonesEnable();
         var _loc1_:HeroInfoWindowControlersUI = this.viewComponent as HeroInfoWindowControlersUI;
         _loc1_.bagEquipIndexer.pageInfo.text = this._currentPage + "/" + this._totalPage;
         this.refreshPageData(this._freshData);
      }
      
      private function onPageToRight() : void
      {
         if(this._currentPage < this._totalPage)
         {
            ++this._currentPage;
         }
         this.setPageButtonesEnable();
         var _loc1_:HeroInfoWindowControlersUI = this.viewComponent as HeroInfoWindowControlersUI;
         _loc1_.bagEquipIndexer.pageInfo.text = this._currentPage + "/" + this._totalPage;
         this.refreshPageData(this._freshData);
      }
      
      private function refreshPageData(param1:Array) : void
      {
         var _loc2_:HeroInfoWindowControlersUI = this.viewComponent as HeroInfoWindowControlersUI;
         if(param1.length > (this._currentPage - 1) * this._pageItemNum)
         {
            _loc2_.bagItemPage.refreshData(param1.slice((this._currentPage - 1) * this._pageItemNum,this._currentPage * this._pageItemNum));
         }
         else
         {
            _loc2_.bagItemPage.refreshData([]);
         }
      }
      
      private function setPageButtonesEnable() : void
      {
         var _loc1_:HeroInfoWindowControlersUI = this.viewComponent as HeroInfoWindowControlersUI;
         if(this._currentPage == this.MIN_PAGE_VALUE)
         {
            _loc1_.bagEquipIndexer.leftButton.enabled = false;
         }
         else if(!_loc1_.bagEquipIndexer.leftButton.enabled)
         {
            _loc1_.bagEquipIndexer.leftButton.enabled = true;
         }
         if(this._currentPage == this._totalPage)
         {
            _loc1_.bagEquipIndexer.rightButton.enabled = false;
         }
         else if(!_loc1_.bagEquipIndexer.rightButton.enabled)
         {
            _loc1_.bagEquipIndexer.rightButton.enabled = true;
         }
      }
      
      override public function setViewComponent(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         super.setViewComponent(param1);
         var _loc2_:HeroInfoWindowControlersUI = this.viewComponent as HeroInfoWindowControlersUI;
         if(_loc2_)
         {
            _loc3_ = int(_loc2_.bagItemPage.pageBox.length);
            _loc4_ = 0;
            while(_loc4_ < _loc3_)
            {
               _loc2_.bagItemPage.pageBox[_loc4_].addEventListener(SlotEvent.DOCLICK,this.dealClick_Handler);
               _loc4_++;
            }
         }
      }
      
      private function menuSelectChange_Handler(param1:ListEvent) : void
      {
         var _loc4_:HeroPropertyOfFriendsPanelMediator = null;
         Menu.hide();
         var _loc2_:Object = param1.data;
         var _loc3_:IBasicInterface = ItemManager.getInstance().getItemInstanceByID(_loc2_.item.item_id).template;
         var _loc5_:RequestEquipItemADT = new RequestEquipItemADT();
         switch(_loc2_.type)
         {
            case BagMenuLabelType.SHOW_ITEM:
               sendNotification(NoticeConst.CHAT_SHOWITEM,ItemManager.getInstance().getItemInstanceByID(_loc2_.item.item_id));
               break;
            case BagMenuLabelType.EQUIP_ITEM:
               if(_loc2_.item)
               {
                  _loc4_ = AppFacade.instance.retrieveMediator(HeroPropertyOfFriendsPanelMediator.NAME) as HeroPropertyOfFriendsPanelMediator;
                  if(_loc4_)
                  {
                     _loc5_.hid = _loc4_.currentHeroid;
                     _loc5_.itemid = _loc2_.item.item_id;
                     _loc5_.equipClass = _loc2_.equipClass;
                     _loc5_.item = _loc2_.item;
                     if(_loc2_.item is Equipment)
                     {
                        AppFacade.instance.sendNotification(NoticeConst.CS_EUIP_ITEM,_loc5_);
                     }
                     else if(_loc2_.item is TreasureItem)
                     {
                        AppFacade.instance.sendNotification(NoticeConst.CS_REQUEST_EQUIP_TREASURE,_loc5_);
                     }
                     else if(_loc2_.item is FashionDress)
                     {
                        AppFacade.instance.sendNotification(NoticeConst.CS_REQUEST_EQUIP_DRESS,_loc5_);
                     }
                     else if(_loc2_.item is ElementItem)
                     {
                        AppFacade.instance.sendNotification(NoticeConst.CS_REQUEST_EQUIP_ELEMENT,_loc5_);
                     }
                     else if(_loc2_.item is PartnerDress)
                     {
                        AppFacade.instance.sendNotification(NoticeConst.CS_ADDPARTNERDRESSITEM,_loc5_);
                     }
                  }
               }
         }
      }
      
      protected function dealClick_Handler(param1:MouseEvent) : void
      {
         var _loc3_:Point = null;
         var _loc4_:Array = null;
         var _loc2_:SlotItem = SlotItem((param1.currentTarget as Slot).slotItem);
         if(KeyboardManager.instance.isKeyDown(17))
         {
            sendNotification(NoticeConst.CHAT_SHOWITEM,_loc2_.item);
         }
         else
         {
            Menu.createMenu().addEventListener(ListEvent.selected_Change,this.menuSelectChange_Handler);
            _loc3_ = (param1.currentTarget as Slot).localToGlobal(new Point(param1.localX,param1.localY));
            if(Boolean(_loc2_) && Boolean(_loc2_.item))
            {
               _loc4_ = this.getMenuData(_loc2_.item,_loc2_.item.template["type"]);
               (_loc4_) && Menu.show(_loc3_.x,_loc3_.y,_loc4_);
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
               "label":Globalization.getString("bag.5"),
               "item":param1,
               "equipClass":param2,
               "type":BagMenuLabelType.EQUIP_ITEM
            });
            _loc3_.push({
               "label":Globalization.zhanshi,
               "item":param1,
               "equipClass":param2,
               "type":BagMenuLabelType.SHOW_ITEM
            });
         }
         return _loc3_;
      }
   }
}

