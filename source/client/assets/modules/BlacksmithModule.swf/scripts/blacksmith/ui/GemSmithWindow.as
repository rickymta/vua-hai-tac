package blacksmith.ui
{
   import blacksmith.manage.TreasureSmithManager;
   import blacksmith.mediator.GemSmithMediator;
   import blacksmith.ui.gemRefresh.GemEquipmentList;
   import blacksmith.ui.gemRefresh.GemRefreshPanel;
   import blacksmith.ui.gemRefresh.GemSmithHelpWin;
   import flash.events.DataEvent;
   import flash.events.MouseEvent;
   import game.items.ItemManager;
   import game.items.framework.interfaces.IGemInterface;
   import game.items.framework.items.Gem;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class GemSmithWindow extends PopUpWindow
   {
      
      public var heroList:HeroListPanel;
      
      public var gemEquipmentList:GemEquipmentList;
      
      public var unuseEquipment:UnusedEquipmentList;
      
      public var gemRefreshPanel:GemRefreshPanel;
      
      private var _helpBtn:ImgButton;
      
      private var _selectSlot:Slot;
      
      public var isHeroGem:Boolean;
      
      public function GemSmithWindow()
      {
         super(890,538);
         setTitleImageData(AssetManager.getImgData("title_gemSmith"),-21);
         this.isLive = false;
         TreasureSmithManager.setPropertyNameDic();
         this.heroList = new HeroListPanel(340,302);
         this.heroList.x = 7;
         pane.addChild(this.heroList);
         this.gemEquipmentList = new GemEquipmentList(340);
         pane.addChild(this.gemEquipmentList);
         this.gemEquipmentList.x = 126;
         this.gemEquipmentList.addEventListener(MouseEvent.CLICK,this.onEquipPanelClick);
         this.unuseEquipment = new UnusedEquipmentList(231,140,4,2,0,Globalization.getString("gemSmith.2"));
         pane.addChild(this.unuseEquipment);
         this.unuseEquipment.x = 7;
         this.unuseEquipment.y = this.heroList.height + 6;
         this.unuseEquipment.addEventListener(UnusedEquipmentList.SELECT_EQUIP,this.onSelectBagTreasureHandler);
         this.gemRefreshPanel = new GemRefreshPanel();
         this.gemRefreshPanel.x = 245;
         pane.addChild(this.gemRefreshPanel);
         this._helpBtn = new ImgButton(UIManager.getMultiUISkin("soul_Help_button"));
         this._helpBtn.x = 810;
         this._helpBtn.y = 15;
         pane.addChild(this._helpBtn);
         this._helpBtn.addEventListener(MouseEvent.CLICK,this.onHelpBtnClick);
         AppFacade.instance.registerMediator(new GemSmithMediator(this));
      }
      
      private function onHelpBtnClick(param1:MouseEvent) : void
      {
         var _loc2_:GemSmithHelpWin = new GemSmithHelpWin();
         PopUpCenter.addPopUp(GemSmithHelpWin.NAME,_loc2_,true,true);
      }
      
      private function onEquipPanelClick(param1:MouseEvent) : void
      {
         var _loc2_:Slot = param1.target as Slot;
         if(_loc2_)
         {
            if(_loc2_.slotItem)
            {
               this._selectSlot && (this._selectSlot.select = false);
               this.gemRefreshPanel.resetLayerStatus();
               this.unuseEquipment.clearSelect();
               _loc2_.select = true;
               this.gemEquipmentList.selectItemId = SlotItem(_loc2_.slotItem).item.item_id;
               this.updateRefreshPanel(_loc2_);
               this._selectSlot = _loc2_;
               this.isHeroGem = true;
            }
            param1.stopImmediatePropagation();
         }
      }
      
      private function onSelectBagTreasureHandler(param1:DataEvent) : void
      {
         var _loc2_:Gem = ItemManager.getInstance().getItemInstanceByID(int(param1.data)) as Gem;
         if(_loc2_)
         {
            this._selectSlot && (this._selectSlot.select = false);
            if(_loc2_.template is IGemInterface && _loc2_.quality >= 8)
            {
               this.gemRefreshPanel.resetLayerStatus();
               this.gemRefreshPanel.setRefreshData(_loc2_);
               this.isHeroGem = false;
            }
         }
      }
      
      private function updateRefreshPanel(param1:Slot) : void
      {
         var _loc2_:SlotItem = param1.slotItem as SlotItem;
         if(!_loc2_)
         {
            return;
         }
         var _loc3_:Gem = _loc2_.item as Gem;
         if(_loc3_.template is IGemInterface)
         {
            this.gemRefreshPanel.setRefreshData(_loc3_);
         }
      }
      
      override public function get posHeight() : Number
      {
         return 518;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         TreasureSmithManager.deletePropertyNameDic();
         AppFacade.instance.removeMediator(GemSmithMediator.NAME);
      }
   }
}

