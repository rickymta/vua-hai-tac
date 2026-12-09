package game.modules.user.view.HeroInfoBoard.heroInfoPanel.ChangeChothQuickly
{
   import flash.display.Bitmap;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import game.data.MainData;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroDetailData;
   import game.items.framework.interfaces.IElementInterface;
   import game.items.framework.interfaces.IEquipmentInterface;
   import game.items.framework.interfaces.ITreasureInterface;
   import game.items.framework.items.ElementItem;
   import game.items.framework.items.Equipment;
   import game.items.framework.items.TreasureItem;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.modules.user.event.HeroEquipDropEvent;
   import game.modules.user.view.HeroInfoBoard.HeroInfoPanelBlockBackSkin;
   import game.modules.user.view.RoleFriendsEquipDropArea;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.infoMC.IconInfoMC;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.EquipmentSlot;
   import mmo.ui.control.slot.SlotItem;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import org.puremvc.as3.patterns.facade.Facade;
   import util.DisplayHelper;
   import util.Globalization;
   
   public class ChangeChothQuicklyComponent extends PopUpWindow
   {
      
      private var _box:UIBox;
      
      private var _selectHeroid:uint;
      
      private var _okButton:Button;
      
      private var _leftHeroList:HeroImgListComponent;
      
      private var _leftHeroEquip:HeroEquipListOfChangeCloth;
      
      private var _leftHeroTreasure:HeroTreasureListOfChangeCloth;
      
      private var _leftHeroElement:HeroElementListOfChangeCloth;
      
      private var _leftDropArea:RoleFriendsEquipDropArea;
      
      private var _rightHeroList:HeroImgListComponent;
      
      private var _rightHeroEquip:HeroEquipListOfChangeCloth;
      
      private var _rightHeroTreasure:HeroTreasureListOfChangeCloth;
      
      private var _rightHeroElement:HeroElementListOfChangeCloth;
      
      private var _rightDropArea:RoleFriendsEquipDropArea;
      
      private var _leftSelect:uint = 0;
      
      private var _rightSelect:uint = 0;
      
      private var _leftHeroListBlock:HeroInfoPanelBlockBackSkin;
      
      private var _leftEquipListBlock:HeroInfoPanelBlockBackSkin;
      
      private var _rightHeroListBlock:HeroInfoPanelBlockBackSkin;
      
      private var _rightEquipListBlock:HeroInfoPanelBlockBackSkin;
      
      private var _leftSelectedHeroHead:Icon;
      
      private var _rightSelectedHeroHead:Icon;
      
      private var _leftSelectedHeroHeadBackSkin:UISkin;
      
      private var _rightSelectedHeroHeadBackSkin:UISkin;
      
      private var _icon:Bitmap;
      
      private var _dataList:Array;
      
      private var _leftSelectSlot:EquipmentSlot;
      
      private var _rightSelectSlot:EquipmentSlot;
      
      private var _tabBar:TabPane;
      
      private var _txt_notice:Label;
      
      public function ChangeChothQuicklyComponent()
      {
         super(600,405);
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         this.addSkin();
         var _loc2_:UISkin = UIManager.getUISkin("tab_bg");
         _loc2_.width = 326;
         _loc2_.x = -1;
         _loc2_.y = 3;
         pane.addChild(_loc2_);
         this._tabBar = new TabPane([Globalization.getString("hero.139"),Globalization.getString("treasureItem.5"),Globalization.getString("hero.162")],0,66);
         this._tabBar.y = 20;
         this._tabBar.x = 5;
         this.addBox();
         this.addHeroList();
         pane.addChild(this._tabBar);
         this.addButtons();
         this.addIcons();
         var _loc3_:uint = uint(param1.heroID);
         if(_loc3_ > 0)
         {
            this._leftHeroList.setSelectByHeroid(_loc3_);
            this._rightHeroList.setSelectByPosition(0);
         }
         else
         {
            this._leftHeroList.setSelectByPosition(0);
            this._rightHeroList.setSelectByPosition(0);
         }
         this._tabBar.selectedIndex = param1.index;
      }
      
      private function addIcons() : void
      {
         this._icon = new Bitmap();
         this.addChild(this._icon);
         this._icon.x = 253;
         this._icon.y = 130;
         var _loc1_:String = UrlManager.getHeroFriendsUrl("exchange.png");
         if(Core.dataLib.chkData(_loc1_))
         {
            this._icon.bitmapData = Core.dataLib.getImgData(_loc1_);
         }
         else
         {
            Core.dataLib.load([_loc1_],this.complete_Handler);
         }
         this._leftSelectedHeroHeadBackSkin = UIManager.getUISkin("slot_bg");
         this._leftSelectedHeroHeadBackSkin.x = 275;
         this._leftSelectedHeroHeadBackSkin.y = 75;
         this._leftSelectedHeroHeadBackSkin.width = 50;
         this._leftSelectedHeroHeadBackSkin.height = 50;
         this.addChild(this._leftSelectedHeroHeadBackSkin);
         this._rightSelectedHeroHeadBackSkin = UIManager.getUISkin("slot_bg");
         this._rightSelectedHeroHeadBackSkin.x = 275;
         this._rightSelectedHeroHeadBackSkin.y = 204;
         this._rightSelectedHeroHeadBackSkin.width = 50;
         this._rightSelectedHeroHeadBackSkin.height = 50;
         this.addChild(this._rightSelectedHeroHeadBackSkin);
         this._leftSelectedHeroHead = new Icon();
         this._leftSelectedHeroHead.x = 275;
         this._leftSelectedHeroHead.y = 75;
         this.addChild(this._leftSelectedHeroHead);
         this._rightSelectedHeroHead = new Icon();
         this._rightSelectedHeroHead.x = 275;
         this._rightSelectedHeroHead.y = 204;
         this.addChild(this._rightSelectedHeroHead);
      }
      
      private function complete_Handler() : void
      {
         var _loc1_:String = UrlManager.getHeroFriendsUrl("exchange.png");
         this._icon && (this._icon.bitmapData = Core.dataLib.getImgData(_loc1_));
      }
      
      private function addSkin() : void
      {
         this._leftHeroListBlock = new HeroInfoPanelBlockBackSkin();
         this._leftHeroListBlock.tileString = Globalization.getString("copy.7");
         this._leftHeroListBlock.x = 11;
         this._leftHeroListBlock.y = 25;
         this._leftHeroListBlock.width = 117;
         this._leftHeroListBlock.height = 328;
         this.pane.addChild(this._leftHeroListBlock);
         this._rightHeroListBlock = new HeroInfoPanelBlockBackSkin();
         this._rightHeroListBlock.tileString = Globalization.getString("copy.7");
         this._rightHeroListBlock.x = 462;
         this._rightHeroListBlock.y = 25;
         this._rightHeroListBlock.width = 117;
         this._rightHeroListBlock.height = 328;
         this.pane.addChild(this._rightHeroListBlock);
         this._leftEquipListBlock = new HeroInfoPanelBlockBackSkin();
         this._leftEquipListBlock.tileString = Globalization.getString("Strengthen.51");
         this._leftEquipListBlock.x = 133;
         this._leftEquipListBlock.y = 25;
         this._leftEquipListBlock.width = 113;
         this._leftEquipListBlock.height = 328;
         this.pane.addChild(this._leftEquipListBlock);
         this._rightEquipListBlock = new HeroInfoPanelBlockBackSkin();
         this._rightEquipListBlock.tileString = Globalization.getString("Strengthen.51");
         this._rightEquipListBlock.x = 342;
         this._rightEquipListBlock.y = 25;
         this._rightEquipListBlock.width = 113;
         this._rightEquipListBlock.height = 328;
         this.pane.addChild(this._rightEquipListBlock);
      }
      
      private function addBox() : void
      {
         this._box = new UIBox();
         this._box.rowSpace = 5;
         this._box.styleToLine(6);
         this.addChild(this._box);
         this._box.x = 40;
         this._box.y = 80;
      }
      
      private function removeBox() : void
      {
         DisplayHelper.removeFromStage(this._box);
         this._box = null;
      }
      
      private function addHeroList() : void
      {
         this._leftHeroList = new HeroImgListComponent(Globalization.getString("copy.7"));
         this.pane.addChild(this._leftHeroList);
         this._leftHeroList.x = 17;
         this._leftHeroList.y = 27;
         this._leftHeroList.addEventListener(HeroSelectedEvent.HERO_SELECTED_EVENT,this.onLeftSelectedChange);
         this._rightHeroList = new HeroImgListComponent(Globalization.getString("copy.7"));
         this.pane.addChild(this._rightHeroList);
         this._rightHeroList.x = 469;
         this._rightHeroList.y = 27;
         this._rightHeroList.addEventListener(HeroSelectedEvent.HERO_SELECTED_EVENT,this.onRightSelectedChange);
         this._leftDropArea = new RoleFriendsEquipDropArea(115,335,0);
         this.pane.addChild(this._leftDropArea);
         this._leftDropArea.x = 130;
         this._leftDropArea.y = 27;
         this._leftDropArea.dragOverCallBack = this.onLeftDragOver;
         this._leftDropArea.dragOutCallBack = this.onLeftDragOut;
         this._leftDropArea.dropCallBack = this.onLeftDrop;
         this._leftHeroEquip = new HeroEquipListOfChangeCloth();
         this._tabBar.addToTab(this._leftHeroEquip,0);
         this._leftHeroEquip.x = 127;
         this._leftHeroEquip.y = 1;
         this._leftHeroEquip.addEventListener(HeroEquipDropEvent.HERO_EQUIP_DROP_EVENT,this.handleLeftDrapEvet);
         this._leftHeroTreasure = new HeroTreasureListOfChangeCloth();
         this._tabBar.addToTab(this._leftHeroTreasure,1);
         this._leftHeroTreasure.x = 127;
         this._leftHeroTreasure.y = 1;
         this._leftHeroElement = new HeroElementListOfChangeCloth();
         this._tabBar.addToTab(this._leftHeroElement,2);
         this._leftHeroElement.x = 127;
         this._leftHeroElement.y = 1;
         this._rightDropArea = new RoleFriendsEquipDropArea(115,335,0);
         this.pane.addChild(this._rightDropArea);
         this._rightDropArea.x = 336;
         this._rightDropArea.y = 27;
         this._rightDropArea.dragOverCallBack = this.onRightDragOver;
         this._rightDropArea.dragOutCallBack = this.onRightDragOut;
         this._rightDropArea.dropCallBack = this.onRightDrop;
         this._rightHeroEquip = new HeroEquipListOfChangeCloth();
         this._tabBar.addToTab(this._rightHeroEquip,0);
         this._rightHeroEquip.x = 336;
         this._rightHeroEquip.y = 1;
         this._rightHeroEquip.addEventListener(HeroEquipDropEvent.HERO_EQUIP_DROP_EVENT,this.handleRightDrapEvet);
         this._rightHeroTreasure = new HeroTreasureListOfChangeCloth();
         this._tabBar.addToTab(this._rightHeroTreasure,1);
         this._rightHeroTreasure.x = 336;
         this._rightHeroTreasure.y = 1;
         this._rightHeroElement = new HeroElementListOfChangeCloth();
         this._tabBar.addToTab(this._rightHeroElement,2);
         this._rightHeroElement.x = 336;
         this._rightHeroElement.y = 1;
      }
      
      private function getHeroHeadImgURL(param1:uint) : String
      {
         var _loc2_:String = "";
         _loc2_ = HeroDataUtil.indexHeroSmallHeadImgBytid(param1);
         return UrlManager.getHeroUrl(_loc2_);
      }
      
      private function onLeftDragOut(param1:SlotItem) : void
      {
         if(this._leftSelectSlot)
         {
            this._leftSelectSlot.filters = [];
            this._leftSelectSlot = null;
         }
      }
      
      private function onLeftDragOver(param1:SlotItem) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(!param1)
         {
            return;
         }
         if(this._leftSelectSlot)
         {
            this._leftSelectSlot.filters = [];
         }
         if(param1.item is TreasureItem)
         {
            _loc2_ = (param1.item.template as ITreasureInterface).type;
            this._leftSelectSlot = this._leftHeroTreasure.getSlotByClass(_loc2_);
         }
         else if(param1.item is Equipment)
         {
            _loc3_ = (param1.item.template as IEquipmentInterface).type;
            this._leftSelectSlot = this._leftHeroEquip.getSlotByClass(_loc3_);
         }
         else if(param1.item is ElementItem)
         {
            _loc4_ = (param1.item.template as IElementInterface).type;
            this._leftSelectSlot = this._leftHeroElement.getSlotByClass(_loc4_);
         }
         this._leftSelectSlot.filters = [new GlowFilter(16711680,1)];
      }
      
      private function onLeftDrop(param1:SlotItem) : void
      {
         var _loc2_:EquipmentSlot = null;
         var _loc3_:String = null;
         var _loc4_:int = 0;
         var _loc5_:Array = null;
         if(this._leftSelectSlot)
         {
            this._leftSelectSlot.filters = [];
         }
         if(this._rightSelect > 0 && this._leftSelect > 0)
         {
            if(!param1)
            {
               return;
            }
            _loc3_ = "";
            _loc4_ = int(param1.item.template["type"]);
            if(param1.item is Equipment)
            {
               _loc2_ = this._leftHeroEquip.getSlotByClass(_loc4_);
               _loc3_ = NoticeConst.CS_EUIP_EXCHANGE;
            }
            else if(param1.item is TreasureItem)
            {
               _loc2_ = this._leftHeroTreasure.getSlotByClass(_loc4_);
               _loc3_ = NoticeConst.CS_TREASURE_EXCHANGE;
            }
            else if(param1.item is ElementItem)
            {
               _loc2_ = this._leftHeroElement.getSlotByClass(_loc4_);
               _loc3_ = NoticeConst.CS_ELEMENT_EXCHANGE;
            }
            if((_loc2_.slotItem as SlotItem).item == null || Boolean(_loc2_.slotItem as SlotItem && (_loc2_.slotItem as SlotItem).item) && Boolean((_loc2_.slotItem as SlotItem).item.item_id != param1.item.item_id))
            {
               _loc5_ = [this._rightSelect,this._leftSelect,_loc4_];
               _loc2_ && AppFacade.instance.sendNotification(_loc3_,_loc5_);
            }
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("hero.12"),
               "textFormat":TextFormatLib.format_0xff0000_12px
            });
         }
      }
      
      private function onRightDragOut(param1:SlotItem) : void
      {
         if(this._rightSelectSlot)
         {
            this._rightSelectSlot.filters = [];
            this._rightSelectSlot = null;
         }
      }
      
      private function onRightDragOver(param1:SlotItem) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(!param1)
         {
            return;
         }
         if(this._rightSelectSlot)
         {
            this._rightSelectSlot.filters = [];
         }
         if(param1.item is TreasureItem)
         {
            _loc2_ = (param1.item.template as ITreasureInterface).type;
            this._rightSelectSlot = this._rightHeroTreasure.getSlotByClass(_loc2_);
         }
         else if(param1.item is Equipment)
         {
            _loc3_ = (param1.item.template as IEquipmentInterface).type;
            this._rightSelectSlot = this._rightHeroEquip.getSlotByClass(_loc3_);
         }
         else if(param1.item is ElementItem)
         {
            _loc4_ = (param1.item.template as IElementInterface).type;
            this._rightSelectSlot = this._rightHeroElement.getSlotByClass(_loc4_);
         }
         this._rightSelectSlot.filters = [new GlowFilter(16711680,1)];
      }
      
      private function onRightDrop(param1:SlotItem) : void
      {
         var _loc2_:EquipmentSlot = null;
         var _loc3_:String = null;
         var _loc4_:int = 0;
         var _loc5_:Array = null;
         if(this._rightSelectSlot)
         {
            this._rightSelectSlot.filters = [];
         }
         if(this._rightSelect > 0 && this._leftSelect > 0)
         {
            if(!param1)
            {
               return;
            }
            _loc3_ = "";
            _loc4_ = int(param1.item.template["type"]);
            if(param1.item is Equipment)
            {
               _loc2_ = this._rightHeroEquip.getSlotByClass(_loc4_);
               _loc3_ = NoticeConst.CS_EUIP_EXCHANGE;
            }
            else if(param1.item is TreasureItem)
            {
               _loc2_ = this._rightHeroTreasure.getSlotByClass(_loc4_);
               _loc3_ = NoticeConst.CS_TREASURE_EXCHANGE;
            }
            else if(param1.item is ElementItem)
            {
               _loc2_ = this._rightHeroElement.getSlotByClass(_loc4_);
               _loc3_ = NoticeConst.CS_ELEMENT_EXCHANGE;
            }
            if((_loc2_.slotItem as SlotItem).item == null || Boolean(_loc2_.slotItem as SlotItem && (_loc2_.slotItem as SlotItem).item) && Boolean((_loc2_.slotItem as SlotItem).item.item_id != param1.item.item_id))
            {
               _loc5_ = [this._leftSelect,this._rightSelect,_loc4_];
               _loc2_ && AppFacade.instance.sendNotification(_loc3_,_loc5_);
            }
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("hero.12"),
               "textFormat":TextFormatLib.format_0xff0000_12px
            });
         }
      }
      
      private function handleLeftDrapEvet(param1:HeroEquipDropEvent) : void
      {
         var _loc2_:Array = null;
         var _loc3_:Array = null;
         param1.stopImmediatePropagation();
         if(this._rightSelect > 0 && this._leftSelect > 0)
         {
            _loc2_ = param1.data as Array;
            _loc3_ = [this._rightSelect,this._leftSelect,_loc2_[1]];
            Facade.getInstance().sendNotification(NoticeConst.CS_EUIP_EXCHANGE,_loc3_);
         }
      }
      
      private function handleRightDrapEvet(param1:HeroEquipDropEvent) : void
      {
         var _loc2_:Array = null;
         var _loc3_:Array = null;
         param1.stopImmediatePropagation();
         if(this._rightSelect > 0 && this._leftSelect > 0)
         {
            _loc2_ = param1.data as Array;
            _loc3_ = [this._leftSelect,this._rightSelect,_loc2_[1]];
            Facade.getInstance().sendNotification(NoticeConst.CS_EUIP_EXCHANGE,_loc3_);
         }
      }
      
      protected function onRightSelectedChange(param1:HeroSelectedEvent) : void
      {
         var _loc2_:HeroDetailData = null;
         param1.stopImmediatePropagation();
         if(param1.selected)
         {
            this._rightSelect = param1.uid;
            _loc2_ = MainData.getInstance().groupData.getHeroDataByHeroID(this._rightSelect);
            if(_loc2_)
            {
               this._rightHeroEquip.heroData = _loc2_;
               this._rightHeroTreasure.heroData = _loc2_;
               this._rightHeroElement.heroData = _loc2_;
            }
            this._rightSelectedHeroHead.setData(this.getHeroHeadImgURL(_loc2_.htid));
         }
         else
         {
            if(this._okButton.enabled)
            {
               this._okButton.enabled = false;
            }
            this._rightHeroEquip.reset();
            this._rightHeroTreasure.reset();
            this._rightSelect = 0;
            this._rightSelectedHeroHead.clear();
         }
         this.checkEquip();
      }
      
      protected function onLeftSelectedChange(param1:HeroSelectedEvent) : void
      {
         var _loc2_:HeroDetailData = null;
         param1.stopImmediatePropagation();
         if(param1.selected)
         {
            this._leftSelect = param1.uid;
            _loc2_ = MainData.getInstance().groupData.getHeroDataByHeroID(this._leftSelect);
            if(_loc2_)
            {
               this._leftHeroEquip.heroData = _loc2_;
               this._leftHeroTreasure.heroData = _loc2_;
               this._leftHeroElement.heroData = _loc2_;
               this._leftSelectedHeroHead.setData(this.getHeroHeadImgURL(_loc2_.htid));
            }
         }
         else
         {
            if(this._okButton.enabled)
            {
               this._okButton.enabled = false;
            }
            this._leftHeroEquip.reset();
            this._leftHeroTreasure.reset();
            this._leftSelect = 0;
            this._leftSelectedHeroHead.clear();
         }
         this.checkEquip();
      }
      
      private function checkEquip() : void
      {
         if(this._leftSelect > 0 && this._rightSelect > 0)
         {
            this._okButton.enabled = true;
         }
      }
      
      private function removeHeroList() : void
      {
         if(this._leftHeroEquip)
         {
            DisplayHelper.removeFromStage(this._leftHeroEquip);
            this._leftHeroEquip.dispose();
            this._leftHeroEquip = null;
         }
         if(this._leftHeroList)
         {
            DisplayHelper.removeFromStage(this._leftHeroList);
            this._leftHeroList.dispose();
            this._leftHeroList = null;
         }
         if(this._rightHeroEquip)
         {
            DisplayHelper.removeFromStage(this._rightHeroEquip);
            this._rightHeroEquip.dispose();
            this._rightHeroEquip = null;
         }
         if(this._rightHeroList)
         {
            DisplayHelper.removeFromStage(this._rightHeroList);
            this._rightHeroList.dispose();
            this._rightHeroList = null;
         }
      }
      
      private function addButtons() : void
      {
         this._okButton = new Button(Globalization.getString("hero.13"),null,75);
         this.pane.addChild(this._okButton);
         this._okButton.x = 256;
         this._okButton.y = 238;
         this._okButton.addEventListener(MouseEvent.CLICK,this.onChangeAllClick);
         this._okButton.enabled = false;
         this._txt_notice = new Label("",TextFormatLib.format_0x00FF00_12px);
         this._txt_notice.htmlText = Globalization.getString("hero.148");
         this._txt_notice.x = 245;
         this._txt_notice.y = 274;
         this.pane.addChild(this._txt_notice);
      }
      
      protected function onChangeAllClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Array = null;
         param1.stopImmediatePropagation();
         if(this._leftSelect > 0 && this._rightSelect > 0)
         {
            _loc2_ = this._tabBar.selectedIndex == 0;
            if(this._leftSelect == this._rightSelect)
            {
               Facade.getInstance().sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("hero.147"),
                  "textFormat":TextFormatLib.format_0xff0000_12px
               });
               return;
            }
            _loc3_ = [this._leftSelect,this._rightSelect];
            if(!MainData.getInstance().groupData.isAllEquipCanExchange(this._leftSelect,this._rightSelect))
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("hero.14"),
                  "textFormat":TextFormatLib.greenbig_14px
               });
               return;
            }
            if(!MainData.getInstance().groupData.isAllTreasureCanExchange(this._leftSelect,this._rightSelect))
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("hero.142"),
                  "textFormat":TextFormatLib.greenbig_14px
               });
               return;
            }
            if(!MainData.getInstance().groupData.isAllElementCanExchange(this._leftSelect,this._rightSelect))
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("hero.188"),
                  "textFormat":TextFormatLib.greenbig_14px
               });
               return;
            }
            Facade.getInstance().sendNotification(NoticeConst.CS_TREASURE_AND_EQUIP_EXCHANGE_ALL,_loc3_);
         }
      }
      
      private function removeButtons() : void
      {
         DisplayHelper.removeFromStage(this._okButton);
         this._okButton = null;
         DisplayHelper.removeFromStage(this._txt_notice);
         this._txt_notice = null;
      }
      
      override public function dispose() : void
      {
         IconInfoMC.hide();
         this.removeHeroList();
         this.removeBox();
         this.removeButtons();
         super.dispose();
      }
   }
}

