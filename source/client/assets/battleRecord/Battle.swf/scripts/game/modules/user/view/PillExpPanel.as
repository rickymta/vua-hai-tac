package game.modules.user.view
{
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.data.MainData;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroDetailData;
   import game.events.PageNavigatorEvent;
   import game.items.framework.items.Item;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.rooms.framework.rooms.Room;
   import game.xmlParsers.upgrade.UpgradeManager;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.page.PageNavigator;
   import mmo.ui.control.slot.SlotItem;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class PillExpPanel extends PopUpWindow
   {
      
      public static const NAME:String = "game.modules.user.view.PillExpPanel";
      
      private const eachPageNumber:uint = 10;
      
      private var _heroId:uint;
      
      private var _container:UIBox;
      
      private var _slotList:Vector.<SelectAbleSlot>;
      
      private var _pageItem:Vector.<game.items.framework.items.Item>;
      
      private var _totalPillItem:Array;
      
      private var _selectItem:SelectAbleSlot;
      
      private var _pageBtn:PageNavigator;
      
      private var _useButton:Button;
      
      private var _batchButton:Button;
      
      private var _isBatch:Boolean;
      
      private var _curPoint:Point;
      
      private var _prePoint:Point;
      
      public function PillExpPanel()
      {
         super(325,245);
         this.isLive = false;
         this._slotList = new Vector.<SelectAbleSlot>();
         this._pageItem = new Vector.<game.items.framework.items.Item>();
         this.addContainer();
      }
      
      private function addContainer() : void
      {
         var _loc3_:SelectAbleSlot = null;
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.x = 15;
         _loc1_.y = 10;
         _loc1_.setSize(285,145);
         this.pane.addChild(_loc1_);
         this._container = new UIBox();
         this._container.x = 26;
         this._container.y = 20;
         this.pane.addChild(this._container);
         this._container.styleToLine(5);
         this._container.rowSpace = 5;
         this._container.lineSpace = 5;
         var _loc2_:uint = 0;
         while(_loc2_ < this.eachPageNumber)
         {
            _loc3_ = new SelectAbleSlot();
            _loc3_.addEventListener(MouseEvent.CLICK,this.handleClickPill);
            this._slotList.push(_loc3_);
            this._container.addChild(_loc3_);
            _loc2_++;
         }
         this._pageBtn = new PageNavigator();
         this.pane.addChild(this._pageBtn);
         this._pageBtn.x = 105;
         this._pageBtn.y = 125;
         this._pageBtn.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePageHandler);
         this._useButton = new Button(Globalization.getString("bag.7"),null,67);
         this._useButton.x = 80;
         this._useButton.y = 160;
         this._useButton.addEventListener(MouseEvent.CLICK,this.onUseHandler);
         this.pane.addChild(this._useButton);
         this._batchButton = new Button(Globalization.getString("menu.9"),null,80);
         this._batchButton.x = 160;
         this._batchButton.y = 160;
         this._batchButton.addEventListener(MouseEvent.CLICK,this.onBatchHandler);
         this.pane.addChild(this._batchButton);
      }
      
      protected function handleClickPill(param1:MouseEvent) : void
      {
         var _loc3_:game.items.framework.items.Item = null;
         var _loc2_:SelectAbleSlot = param1.currentTarget as SelectAbleSlot;
         if(_loc2_ == null || _loc2_.slotItem == null || (_loc2_.slotItem as SlotItem).item == null)
         {
            return;
         }
         if(Boolean(this._selectItem) && this._selectItem == _loc2_)
         {
            return;
         }
         if(this._isBatch)
         {
            return;
         }
         if(this._selectItem)
         {
            this._selectItem.unSelect();
         }
         this._selectItem = _loc2_;
         this._selectItem.selectState();
         _loc3_ = (this._selectItem.slotItem as SlotItem).item;
         if(Boolean(this._useButton) && !this._useButton.enabled)
         {
            this._useButton.enabled = true;
         }
         if(Boolean(this._batchButton) && Boolean(!this._batchButton.enabled) && _loc3_.item_num > 1)
         {
            this._batchButton.enabled = true;
         }
      }
      
      protected function onUseHandler(param1:MouseEvent) : void
      {
         var myLevel:int;
         var heroData:HeroDetailData;
         var gid:int = 0;
         var item:game.items.framework.items.Item = null;
         var htid:int = 0;
         var trainRoom:Room = null;
         var roomLevel:int = 0;
         var expTo:int = 0;
         var levelTo:uint = 0;
         var surplusExp:int = 0;
         var needExp:int = 0;
         var event:MouseEvent = param1;
         if(event)
         {
            this._isBatch = false;
         }
         myLevel = MainData.getInstance().groupData.roleModle.level;
         heroData = MainData.getInstance().groupData.indexHeroByid(this._heroId);
         if(heroData.level >= myLevel)
         {
            this._isBatch = false;
            Core.stg.removeEventListener(MouseEvent.CLICK,this.stopBatchPill);
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("hero.159"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(Boolean(this._selectItem && this._selectItem.slotItem) && Boolean(this._selectItem.slotItem as SlotItem) && Boolean((this._selectItem.slotItem as SlotItem).item))
         {
            gid = this._selectItem.slotItem.gid;
            item = MainData.getInstance().bagData.userBag.getGridByIndex(gid);
            if(item.item_num <= 0)
            {
               this._isBatch = false;
               Core.stg.removeEventListener(MouseEvent.CLICK,this.stopBatchPill);
               return;
            }
            htid = heroData.htid;
            trainRoom = MainData.getInstance().shipData.getRoomByRoomID(3);
            roomLevel = trainRoom.level;
            expTo = heroData.exp + item.template.pillExp * roomLevel;
            levelTo = uint(heroData.level);
            surplusExp = 0;
            while(true)
            {
               if(levelTo >= myLevel)
               {
                  surplusExp = expTo;
                  break;
               }
               needExp = UpgradeManager.instance.getNeedExpBylevel(HeroDataUtil.getHeroExpListid(htid),levelTo + 1);
               if(needExp > expTo)
               {
                  break;
               }
               levelTo += 1;
               expTo -= needExp;
            }
            if(surplusExp > 0)
            {
               PopUpCenter.confirmWin(Globalization.getString("hero.160"),function():void
               {
                  AppFacade.instance.sendNotification(NoticeConst.CS_PILL_EXP,[_heroId,gid]);
               },null,0,true);
            }
            else
            {
               AppFacade.instance.sendNotification(NoticeConst.CS_PILL_EXP,[this._heroId,gid]);
            }
         }
      }
      
      private function onBatchHandler(param1:MouseEvent) : void
      {
         this._isBatch = true;
         Core.stg.addEventListener(MouseEvent.CLICK,this.stopBatchPill);
         this.onUseHandler(null);
      }
      
      private function refreshCurrentPage() : void
      {
         var _loc1_:game.items.framework.items.Item = null;
         var _loc4_:SlotItem = null;
         this._pageItem.length = 0;
         var _loc2_:int = this._pageBtn.currentPage - 1;
         var _loc3_:uint = 0;
         while(_loc3_ < this.eachPageNumber)
         {
            if(this._totalPillItem.length > _loc2_ * this.eachPageNumber + _loc3_)
            {
               _loc1_ = this._totalPillItem[_loc2_ * this.eachPageNumber + _loc3_];
            }
            else
            {
               _loc1_ = null;
            }
            this._pageItem.push(_loc1_);
            _loc4_ = new SlotItem();
            _loc4_.item = _loc1_;
            _loc4_.num = _loc1_ ? _loc1_.item_num : 0;
            _loc4_.gid = MainData.getInstance().bagData.userBag.getItemGid(_loc1_);
            this._slotList[_loc3_].clearInfo();
            this._slotList[_loc3_].setItem(_loc4_,false,false,false);
            _loc3_++;
         }
      }
      
      private function changePageHandler(param1:PageNavigatorEvent) : void
      {
         if(this._selectItem)
         {
            this._selectItem.unSelect();
            this._selectItem = null;
         }
         this._useButton.enabled = false;
         this._batchButton.enabled = false;
         this.refreshCurrentPage();
      }
      
      private function bagPillDataFilter(param1:game.items.framework.items.Item) : Boolean
      {
         if(param1.template.pillExp > 0)
         {
            return true;
         }
         return false;
      }
      
      private function stopBatchPill(param1:MouseEvent) : void
      {
         if(param1.target == this._batchButton)
         {
            return;
         }
         this._isBatch = false;
         Core.stg.removeEventListener(MouseEvent.CLICK,this.stopBatchPill);
      }
      
      public function update() : void
      {
         this._totalPillItem = MainData.getInstance().bagData.userBag.getItemsByCondition(this.bagPillDataFilter);
         if(!this._totalPillItem)
         {
            this._totalPillItem = [];
         }
         this._pageBtn.init(1,Math.ceil(this._totalPillItem.length / this.eachPageNumber));
         this.refreshCurrentPage();
         this._useButton.enabled = false;
         this._batchButton.enabled = false;
      }
      
      public function usePillUpdate() : void
      {
         var _loc1_:int = 0;
         var _loc2_:game.items.framework.items.Item = null;
         if(this._selectItem)
         {
            _loc1_ = this._selectItem.slotItem.gid;
            _loc2_ = MainData.getInstance().bagData.userBag.getGridByIndex(_loc1_);
            this._selectItem.slotItem.num = _loc2_ ? _loc2_.item_num : 0;
            this._selectItem.setItem(this._selectItem.slotItem,false,false,false);
            if(Boolean(_loc2_) && _loc2_.item_num > 0)
            {
               this._useButton.enabled = true;
               this._batchButton.enabled = _loc2_.item_num > 1 ? true : false;
            }
            else
            {
               this._isBatch = false;
               this._selectItem.unSelect();
               this._selectItem.clearInfo();
               this._selectItem = null;
               this._useButton.enabled = false;
               this._batchButton.enabled = false;
               Core.stg.removeEventListener(MouseEvent.CLICK,this.stopBatchPill);
            }
         }
         else
         {
            this._isBatch = false;
            Core.stg.removeEventListener(MouseEvent.CLICK,this.stopBatchPill);
         }
      }
      
      public function batchPillUpdate() : void
      {
         if(this._isBatch)
         {
            this.onUseHandler(null);
         }
         else
         {
            Core.stg.removeEventListener(MouseEvent.CLICK,this.stopBatchPill);
         }
      }
      
      override public function dispose() : void
      {
         this._isBatch = false;
         Core.stg.removeEventListener(MouseEvent.CLICK,this.stopBatchPill);
         super.dispose();
      }
      
      override public function show(param1:Object) : void
      {
         if(param1)
         {
            this._heroId = int(param1);
            this.update();
         }
         else
         {
            this.close();
         }
      }
      
      public function get curPoint() : Point
      {
         if(this._selectItem)
         {
            if(this._selectItem.parent)
            {
               this._curPoint = this._selectItem.localToGlobal(new Point(0,0));
            }
            else
            {
               this._curPoint = this._prePoint;
            }
         }
         else
         {
            this._curPoint = this.localToGlobal(new Point(0,0));
         }
         this._prePoint = this._curPoint;
         return this._curPoint;
      }
   }
}

