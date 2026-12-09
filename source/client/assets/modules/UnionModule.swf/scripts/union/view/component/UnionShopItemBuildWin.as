package union.view.component
{
   import flash.events.MouseEvent;
   import game.events.PageNavigatorEvent;
   import game.items.ItemManager;
   import game.items.framework.items.Item;
   import game.manager.UIManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.color.ColorLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.page.PageNavigator;
   import mmo.ui.control.slot.SlotItem;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class UnionShopItemBuildWin extends PopUpWindow
   {
      
      public static const NAME:String = "UnionShopItemBuildWin";
      
      private const eachPageNumber:uint = 10;
      
      private var _heroId:uint;
      
      private var _container:UIBox;
      
      private var _slotList:Vector.<UnionShopIcon>;
      
      private var _pageItem:Vector.<Item>;
      
      public var _totalDonateItem:Array;
      
      private var _pageBtn:PageNavigator;
      
      private var _useButton:Button;
      
      private var _allUseButton:Button;
      
      private var preClickItem:UnionShopIcon;
      
      private var donateItemInfo:Object;
      
      public function UnionShopItemBuildWin()
      {
         super(325,245);
         this.isLive = false;
         setTitleImageData(UIManager.getUISkin("unionShopItemBuildTitle").bitmapData,-15);
         this._slotList = new Vector.<UnionShopIcon>();
         this._pageItem = new Vector.<Item>();
         this.addContainer();
      }
      
      private function addContainer() : void
      {
         var _loc3_:UnionShopIcon = null;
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
            _loc3_ = new UnionShopIcon();
            _loc3_.addEventListener(MouseEvent.CLICK,this.donateHandler);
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
         this._allUseButton = new Button(Globalization.getString("menu.9"),null,80);
         this._allUseButton.x = 160;
         this._allUseButton.y = 160;
         this._allUseButton.addEventListener(MouseEvent.CLICK,this.onAllUseHandler);
         this.pane.addChild(this._allUseButton);
      }
      
      protected function donateHandler(param1:MouseEvent) : void
      {
         var _loc3_:SlotItem = null;
         var _loc2_:UnionShopIcon = param1.target.parent;
         if(_loc2_.slotItem)
         {
            _loc3_ = _loc2_.slotItem as SlotItem;
            if(_loc3_.item)
            {
               if(this.preClickItem)
               {
                  if(SlotItem(this.preClickItem.slotItem).item.item_id == _loc3_.item.item_id)
                  {
                     return;
                  }
                  this.preClickItem.select = false;
                  _loc2_.select = true;
                  this.preClickItem = _loc2_;
               }
               else
               {
                  this.preClickItem = param1.target.parent as UnionShopIcon;
                  this.preClickItem.select = true;
               }
               this.donateItemInfo = SlotItem(this.preClickItem.slotItem).item;
            }
         }
      }
      
      protected function onUseHandler(param1:MouseEvent) : void
      {
         if(PopUpCenter.containsWin(UnionShopSingleItemBuildWin.NAME))
         {
            PopUpCenter.removePopUp(UnionShopSingleItemBuildWin.NAME);
         }
         var _loc2_:UnionShopSingleItemBuildWin = new UnionShopSingleItemBuildWin();
         _loc2_.updateData(this.donateItemInfo);
         PopUpCenter.addPopUp(UnionShopSingleItemBuildWin.NAME,_loc2_,true,true);
      }
      
      private function onAllUseHandler(param1:MouseEvent) : void
      {
         var showTxt:String;
         var totalArr:Array = null;
         var curItem:Item = null;
         var curObj:Object = null;
         var itemId:String = null;
         var itemNum:int = 0;
         var itema:* = undefined;
         var singleCost:int = 0;
         var event:MouseEvent = param1;
         var txt:String = "";
         var totalCost:int = 0;
         totalArr = [];
         var t:int = 0;
         for(; t < this._totalDonateItem.length; t++)
         {
            curItem = this._totalDonateItem[t];
            curObj = new Object();
            if(!curItem)
            {
               continue;
            }
            itemId = String(curItem.template.id);
            itemNum = int(curItem.item_num);
            itema = ItemManager.getInstance().getItemTemplate(itemId);
            singleCost = int(curItem.template.guildContributions);
            totalCost += itemNum * singleCost;
            curObj.id = curItem.item_id;
            curObj.num = curItem.item_num;
            totalArr.push(curObj);
            switch(itema.quality)
            {
               case 1:
                  txt += StringUtil.substitute(Globalization.getString("unionShop.18"),MessageReceive.parseColor(ColorLib.white),itema.name,itemNum);
                  break;
               case 2:
                  txt += StringUtil.substitute(Globalization.getString("unionShop.18"),MessageReceive.parseColor(45056),itema.name,itemNum);
                  break;
               case 3:
                  txt += StringUtil.substitute(Globalization.getString("unionShop.18"),MessageReceive.parseColor(43263),itema.name,itemNum);
                  break;
               case 4:
                  txt += StringUtil.substitute(Globalization.getString("unionShop.18"),MessageReceive.parseColor(ColorLib.orange),itema.name,itemNum);
                  break;
               case 5:
                  txt += StringUtil.substitute(Globalization.getString("unionShop.18"),MessageReceive.parseColor(12255232),itema.name,itemNum);
                  break;
               case 6:
                  txt += StringUtil.substitute(Globalization.getString("unionShop.18"),MessageReceive.parseColor(16515327),itema.name,itemNum);
                  break;
               case 7:
                  txt += StringUtil.substitute(Globalization.getString("unionShop.18"),MessageReceive.parseColor(16739584),itema.name,itemNum);
            }
         }
         txt = txt.substr(0,txt.length - 1);
         showTxt = StringUtil.substitute(Globalization.getString("unionShop.19"),txt,totalCost);
         PopUpCenter.confirmWin(showTxt,function okHandler():void
         {
            AppFacade.instance.sendNotification(NoticeConst.TO_BUILD_UNIONSHOP_BYITEM,totalArr);
         },null,0,true);
      }
      
      public function refreshCurrentPage() : void
      {
         var _loc1_:Item = null;
         var _loc4_:SlotItem = null;
         this._pageItem.length = 0;
         var _loc2_:int = this._pageBtn.currentPage - 1;
         var _loc3_:uint = 0;
         while(_loc3_ < this.eachPageNumber)
         {
            if(this._totalDonateItem.length > _loc2_ * this.eachPageNumber + _loc3_)
            {
               _loc1_ = this._totalDonateItem[_loc2_ * this.eachPageNumber + _loc3_];
            }
            else
            {
               _loc1_ = null;
            }
            this._pageItem.push(_loc1_);
            _loc4_ = new SlotItem();
            _loc4_.item = _loc1_;
            _loc4_.num = _loc1_ ? int(_loc1_.item_num) : 0;
            this._slotList[_loc3_].clearInfo();
            this._slotList[_loc3_].setItem(_loc4_,false,false,false);
            _loc3_++;
         }
      }
      
      private function changePageHandler(param1:PageNavigatorEvent) : void
      {
         this._useButton.enabled = false;
         this._allUseButton.enabled = false;
         this.refreshCurrentPage();
      }
      
      public function update() : void
      {
         if(!this._totalDonateItem)
         {
            this._totalDonateItem = [];
         }
         this._pageBtn.init(1,Math.ceil(this._totalDonateItem.length / this.eachPageNumber));
         this.refreshCurrentPage();
         if(this._totalDonateItem.length > 0)
         {
            this._useButton.enabled = true;
            this._allUseButton.enabled = true;
         }
         else
         {
            this._useButton.enabled = false;
            this._allUseButton.enabled = false;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

