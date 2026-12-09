package game.modules.user.view.HeroInfoBoard.heroInfoPanel.friut
{
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.events.PageNavigatorEvent;
   import game.items.framework.items.DevilFruit;
   import game.items.framework.items.Item;
   import game.manager.UIManager;
   import game.modules.user.view.SelectAbleSlot;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.page.PageNavigator;
   import mmo.ui.control.slot.SlotItem;
   import mmo.ui.control.window.PopUpWindow;
   import util.DisplayHelper;
   import util.Globalization;
   import util.createLabel;
   
   public class DevilFruitChoosePanel extends PopUpWindow
   {
      
      public static const NAME:String = "DevilFruitChoosePanel";
      
      private var heroid:uint;
      
      private var positionOnHero:int;
      
      private var container:UIBox;
      
      private var _total:Array;
      
      private var slotList:Vector.<SelectAbleSlot>;
      
      private var pageItem:Vector.<game.items.framework.items.Item>;
      
      private var pageBtn:PageNavigator;
      
      private var okButton:Button;
      
      private var cancleButton:Button;
      
      private var _heroid:uint;
      
      private var _selectItem:SelectAbleSlot;
      
      private const eachPageNumber:uint = 10;
      
      private const rowNum:uint = 2;
      
      private const w:uint = 325;
      
      private const h:uint = 255;
      
      public function DevilFruitChoosePanel()
      {
         super(this.w,this.h);
         this.slotList = new Vector.<SelectAbleSlot>();
         this.pageItem = new Vector.<game.items.framework.items.Item>();
         this.title = Globalization.getString("hero.15");
         this.addContainer();
         this.addButtons();
      }
      
      public function update() : void
      {
         this._total = MainData.getInstance().bagData.userBag.getItemsByCondition(this.bagDevilFruitDataFilter);
         if(!this._total)
         {
            this._total = [];
         }
         this.pageBtn.init(1,Math.ceil(this._total.length / this.eachPageNumber));
         this.refreshCurrentPage();
         if(this.okButton)
         {
            this.okButton.enabled = false;
         }
      }
      
      protected function bagDevilFruitDataFilter(param1:game.items.framework.items.Item) : Boolean
      {
         if(param1 is DevilFruit)
         {
            return DevilFruit(param1).canEquipBySlot(this.positionOnHero);
         }
         return false;
      }
      
      private function addContainer() : void
      {
         var _loc3_:SelectAbleSlot = null;
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.x = 15;
         _loc1_.y = 10;
         _loc1_.setSize(285,145);
         this.pane.addChild(_loc1_);
         this.container = new UIBox();
         this.container.x = 26;
         this.container.y = 20;
         this.pane.addChild(this.container);
         this.container.styleToLine(5);
         this.container.rowSpace = 5;
         this.container.lineSpace = 5;
         var _loc2_:uint = 0;
         while(_loc2_ < this.eachPageNumber)
         {
            _loc3_ = new SelectAbleSlot();
            _loc3_.addEventListener(MouseEvent.CLICK,this.handleClickFruit);
            this.slotList.push(_loc3_);
            this.container.addChild(_loc3_);
            _loc2_++;
         }
         createLabel(Globalization.getString("hero.156"),15,160,285,pane,"center",TextFormatLib.format_0xFF0000_12px);
      }
      
      private function removeContainer() : void
      {
      }
      
      private function removePageInfoLabel() : void
      {
      }
      
      private function addButtons() : void
      {
         this.pageBtn = new PageNavigator();
         this.pane.addChild(this.pageBtn);
         this.pageBtn.x = 105;
         this.pageBtn.y = 125;
         this.pageBtn.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePageHandler);
         this.okButton = new Button(Globalization.getString("bag.7"),null,67);
         this.okButton.x = 68;
         this.okButton.y = 180;
         this.okButton.addEventListener(MouseEvent.CLICK,this.onChoose);
         this.pane.addChild(this.okButton);
         this.cancleButton = new Button(Globalization.getString("SetUpRole.cancel"),null,67);
         this.cancleButton.x = 158;
         this.cancleButton.y = 180;
         this.cancleButton.addEventListener(MouseEvent.CLICK,this.onClose);
         this.pane.addChild(this.cancleButton);
      }
      
      private function removeButtons() : void
      {
         this.pageBtn && this.pageBtn.dispose();
         DisplayHelper.removeFromStage(this.pageBtn);
         this.cancleButton && this.cancleButton.dispose();
         this.okButton && this.okButton.dispose();
         DisplayHelper.removeFromStage(this.cancleButton);
         DisplayHelper.removeFromStage(this.okButton);
      }
      
      private function sort(param1:DevilFruit, param2:DevilFruit) : int
      {
         if(param1.template.isFuse > param2.template.isFuse)
         {
            return -1;
         }
         if(param1.template.isFuse == param2.template.isFuse)
         {
            return 0;
         }
         return 1;
      }
      
      protected function refreshCurrentPage() : void
      {
         var _loc1_:game.items.framework.items.Item = null;
         var _loc4_:SlotItem = null;
         this.pageItem.length = 0;
         var _loc2_:int = this.pageBtn.currentPage - 1;
         this._total.sort(this.sort);
         var _loc3_:uint = 0;
         while(_loc3_ < this.eachPageNumber)
         {
            if(this._total.length > _loc2_ * this.eachPageNumber + _loc3_)
            {
               _loc1_ = this._total[_loc2_ * this.eachPageNumber + _loc3_];
            }
            else
            {
               _loc1_ = null;
            }
            this.pageItem.push(_loc1_);
            _loc4_ = new SlotItem();
            _loc4_.item = _loc1_;
            _loc4_.num = _loc1_ ? _loc1_.item_num : 0;
            _loc4_.gid = MainData.getInstance().bagData.userBag.getItemGid(_loc1_);
            this.slotList[_loc3_].clearInfo();
            this.slotList[_loc3_].setItem(_loc4_,false,false,false);
            _loc3_++;
         }
      }
      
      protected function onChoose(param1:MouseEvent) : void
      {
         var _loc2_:DevilFruit = null;
         if(Boolean(this._selectItem && this._selectItem.slotItem) && Boolean(this._selectItem.slotItem as SlotItem) && Boolean((this._selectItem.slotItem as SlotItem).item))
         {
            _loc2_ = (this._selectItem.slotItem as SlotItem).item as DevilFruit;
            AppFacade.instance.sendNotification(NoticeConst.HERO_ADD_DEVILFRUIT,[this.heroid,_loc2_.item_id,(this._selectItem.slotItem as SlotItem).gid,this.positionOnHero]);
         }
      }
      
      protected function onClose(param1:MouseEvent = null) : void
      {
         PopUpCenter.removePopUp(NAME);
      }
      
      protected function changePageHandler(param1:PageNavigatorEvent) : void
      {
         this.refreshCurrentPage();
      }
      
      protected function handleClickFruit(param1:MouseEvent) : void
      {
         var _loc2_:SelectAbleSlot = param1.currentTarget as SelectAbleSlot;
         if(_loc2_ == null || _loc2_.slotItem == null || (_loc2_.slotItem as SlotItem).item == null)
         {
            return;
         }
         if(Boolean(this._selectItem) && this._selectItem == _loc2_)
         {
            return;
         }
         if(this._selectItem)
         {
            this._selectItem.unSelect();
         }
         this._selectItem = _loc2_;
         this._selectItem.selectState();
         if(Boolean(this.okButton) && !this.okButton.enabled)
         {
            this.okButton.enabled = true;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
      
      override public function show(param1:Object) : void
      {
         if(Boolean(param1) && Boolean(param1 as Array) && (param1 as Array).length >= 2)
         {
            this.heroid = (param1 as Array)[0];
            this.positionOnHero = (param1 as Array)[1];
            this.update();
         }
         else
         {
            this.close();
         }
      }
   }
}

