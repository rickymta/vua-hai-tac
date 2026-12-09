package game.modules.donateItem.win
{
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import flash.utils.Dictionary;
   import game.drag.DragManager;
   import game.drag.DragSprite;
   import game.drag.IDropable;
   import game.events.BaseEvent;
   import game.events.PageNavigatorEvent;
   import game.items.framework.templates.Template_BaseItem;
   import game.items.framework.templates.Template_DirectUse;
   import game.items.framework.templates.Template_Equipment;
   import game.items.framework.templates.Template_Fish;
   import game.items.framework.templates.Template_Mounts;
   import game.manager.UIManager;
   import game.modules.donateItem.component.DonateItemUI;
   import game.modules.donateItem.manager.DonateItemManager;
   import game.modules.donateItem.mediator.DonateItemsWinMediator;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import mmo.ui.control.slot.SlotItem;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.control.window.WindowModel;
   import mmo.utils.Guid;
   import util.Globalization;
   
   public class DonateItemsWin extends PopUpWindow implements IDropable
   {
      
      public var container:UISprite;
      
      public var tabBar:TabPane;
      
      public var pageNavigator:PageNavigator;
      
      public var donateBtn:Button;
      
      public var donateNum:Label;
      
      public var curLevel:int;
      
      public var curDonateNum:Label;
      
      public var surplusBuyNum:int;
      
      private var _items:Dictionary;
      
      private var _tab_bg:UISkin;
      
      private const W:uint = 3;
      
      private const H:uint = 3;
      
      private var _arr:Array;
      
      private var _num:int;
      
      private var _buyBtn:Button;
      
      public function DonateItemsWin()
      {
         var _loc3_:Label = null;
         var _loc8_:Label = null;
         var _loc9_:uint = 0;
         var _loc10_:DonateItemUI = null;
         super(519,480);
         this.isLive = false;
         this.allowDrag = true;
         setTitleImageData(UIManager.getUISkin("donateTitle2").bitmapData,-30);
         this._items = new Dictionary();
         this._tab_bg = UIManager.getUISkin("text_bg_2");
         this._tab_bg.setSize(450,25);
         this._tab_bg.x = 30;
         this._tab_bg.y = -5;
         pane.addChild(this._tab_bg);
         var _loc1_:Label = new Label(Globalization.getString("AllBlue.31"),TextFormatLib.format_0xffed89_14px,[FilterLib.glow_0x272727]);
         _loc1_.x = 140;
         _loc1_.y = 34;
         addChild(_loc1_);
         this.donateNum = new Label("",TextFormatLib.format_0xFFFFFF_18px_verdana,[FilterLib.glow_0x272727]);
         this.donateNum.x = 288;
         this.donateNum.y = _loc1_.y - 5;
         addChild(this.donateNum);
         var _loc2_:UISkin = UIManager.getUISkin("group_bg");
         _loc2_.setSize(496,290);
         _loc2_.x = 6;
         _loc2_.y = 25;
         pane.addChild(_loc2_);
         this.container = new UISprite();
         this.container.y = 35;
         this.container.x = 15;
         pane.addChild(this.container);
         _loc3_ = new Label(Globalization.getString("AllBlue.40"),TextFormatLib.format_0x00FF00_14px,[FilterLib.glow_0x272727]);
         _loc3_.x = 160;
         _loc3_.y = 290;
         addChild(_loc3_);
         this.curDonateNum = new Label("",TextFormatLib.format_0x00FF00_14px,[FilterLib.glow_0x272727]);
         this.curDonateNum.x = 315;
         this.curDonateNum.y = _loc3_.y;
         addChild(this.curDonateNum);
         var _loc4_:uint = 0;
         while(_loc4_ < this.H)
         {
            _loc9_ = 0;
            while(_loc9_ < this.W)
            {
               _loc10_ = new DonateItemUI();
               _loc10_.visible = false;
               this.container.addChild(_loc10_);
               _loc10_.x = _loc9_ * (_loc10_.width + 2);
               _loc10_.y = _loc4_ * _loc10_.height;
               this._items[_loc4_ * this.W + _loc9_] = _loc10_;
               _loc9_++;
            }
            _loc4_++;
         }
         var _loc5_:String = Guid.getUID();
         this.pageNavigator = new PageNavigator();
         pane.addChild(this.pageNavigator);
         this.pageNavigator.x = (this.width - this.pageNavigator.width) / 2 - 20;
         this.pageNavigator.y = 283;
         this.pageNavigator.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePage_Handler);
         var _loc6_:UISkin = UIManager.getUISkin("group_bg");
         _loc6_.setSize(496,60);
         _loc6_.x = 6;
         _loc6_.y = _loc2_.y + _loc2_.height + 6;
         pane.addChild(_loc6_);
         var _loc7_:TextFormat = new TextFormat("Verdana",12,16772489);
         _loc7_.leading = 4;
         _loc8_ = new Label(Globalization.getString("AllBlue.60"),_loc7_,[FilterLib.glow_0x272727]);
         _loc8_.x = 28;
         _loc8_.y = _loc6_.y + 10;
         pane.addChild(_loc8_);
         this._buyBtn = new Button(Globalization.getString("towerfight.59"),null,80,UIManager.getMultiUISkin("btn_topMenu"));
         this._buyBtn.x = 350;
         this._buyBtn.y = _loc6_.y + 18;
         this._buyBtn.setTextOffset(0,-1);
         this._buyBtn.addEventListener(MouseEvent.CLICK,this.buyHandler);
         this.donateBtn = new Button("",null,75,UIManager.getMultiUISkin("donateBtn2"));
         this.donateBtn.x = 200;
         this.donateBtn.y = 420;
         addChild(this.donateBtn);
         this.donateBtn.enabled = false;
         this.donateBtn.addEventListener(MouseEvent.CLICK,this.donateClick);
         AppFacade.instance.registerMediator(new DonateItemsWinMediator(this));
      }
      
      private function buyHandler(param1:MouseEvent) : void
      {
         var _loc2_:WindowModel = null;
         if(this.surplusBuyNum <= 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("AllBlue.62"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(PopUpCenter.containsWin(DonateItemBuyWin.NAME))
         {
            PopUpCenter.removePopUp(DonateItemBuyWin.NAME);
         }
         else
         {
            _loc2_ = new DonateItemBuyWin();
            PopUpCenter.addPopUp(DonateItemBuyWin.NAME,_loc2_,true,true,this.surplusBuyNum);
         }
      }
      
      private function donateClick(param1:MouseEvent) : void
      {
         var _loc3_:Object = null;
         var _loc2_:int = 0;
         for each(_loc3_ in this._arr)
         {
            _loc2_ += _loc3_.num;
         }
         if(_loc2_ > int(this.donateNum.text))
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("AllBlue.54"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         var _loc4_:DonateItemsAlert = new DonateItemsAlert(this.confirmFun);
         PopUpCenter.addPopUp(DonateItemsAlert.NAME,_loc4_,true,true,this._arr);
         _loc4_.y = 195;
      }
      
      public function confirmFun(param1:Array, param2:int) : void
      {
         this._num = param2;
         if(param1)
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_ALLBLUE_DONATE_ITEM,param1);
         }
      }
      
      private function changePage_Handler(param1:PageNavigatorEvent) : void
      {
         var _loc2_:uint = param1.currentPage;
         this.freshDataItem(this._arr,_loc2_);
      }
      
      public function dragHandler(param1:String, param2:DragSprite, param3:IDropable) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:int = 0;
         var _loc6_:SlotItem = null;
         var _loc7_:Object = null;
         var _loc8_:DonateBagAlert = null;
         switch(param1)
         {
            case DragManager.OVER:
            case DragManager.OUT:
               break;
            case DragManager.DROP:
               if(int(this.donateNum.text) <= 0)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("AllBlue.38"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  param2.sourceSp.dragOver();
                  param2.dragOver();
                  return;
               }
               _loc4_ = DonateItemManager.isMaxLevel(this.curLevel);
               if(_loc4_)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("AllBlue.53"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  param2.sourceSp.dragOver();
                  param2.dragOver();
                  return;
               }
               _loc5_ = 0;
               for each(_loc7_ in this._arr)
               {
                  _loc5_ += _loc7_.num;
               }
               if(_loc5_ >= int(this.donateNum.text))
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("AllBlue.54"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  param2.sourceSp.dragOver();
                  param2.dragOver();
                  return;
               }
               _loc6_ = SlotItem(param2.data);
               if(_loc6_.num == 1)
               {
                  this.confirmSell(_loc6_,_loc6_.num);
               }
               else
               {
                  _loc8_ = new DonateBagAlert(_loc6_,null,int(this.donateNum.text),true,this.confirmSell);
                  PopUpCenter.addPopUp(Guid.getUID(),_loc8_,true,true);
               }
               param2.sourceSp.dragOver();
               param2.dragOver();
         }
      }
      
      public function freshDataItem(param1:Array, param2:uint = 1) : void
      {
         var _loc4_:int = 0;
         var _loc6_:Object = null;
         this._arr = param1;
         if(param1.length == 0 || param1 == null)
         {
            this.donateBtn.enabled = false;
         }
         this.pageNavigator.init(param2,Math.ceil(param1.length / 9));
         param2 = param2;
         var _loc3_:uint = (param2 - 1) * this.W * this.H;
         while(_loc3_ < param2 * this.W * this.H)
         {
            DonateItemUI(this._items[_loc3_ % (this.W * this.H)]).visible = false;
            if(param1[_loc3_])
            {
               DonateItemUI(this._items[_loc3_ % (this.W * this.H)]).visible = true;
               DonateItemUI(this._items[_loc3_ % (this.W * this.H)]).selectBj.visible = false;
               DonateItemUI(this._items[_loc3_ % (this.W * this.H)]).name = param1[_loc3_].slotItem.item.item_id.toString();
               DonateItemUI(this._items[_loc3_ % (this.W * this.H)]).setItems(param1[_loc3_]);
               DonateItemUI(this._items[_loc3_ % (this.W * this.H)]).addEventListener("DOUBLE_CLICK",this.onDouble);
               DonateItemUI(this._items[_loc3_ % (this.W * this.H)]).buttonMode = true;
               this.donateBtn.enabled = true;
            }
            _loc3_++;
         }
         var _loc5_:Number = 0;
         for each(_loc6_ in param1)
         {
            if(SlotItem(_loc6_.slotItem).item.template is Template_Fish)
            {
               _loc4_ = Template_Fish(SlotItem(_loc6_.slotItem).item.template).allblueDonateScore;
            }
            else if(SlotItem(_loc6_.slotItem).item.template is Template_Equipment)
            {
               _loc4_ = Template_Equipment(SlotItem(_loc6_.slotItem).item.template).allblueDonateScore;
            }
            else if(SlotItem(_loc6_.slotItem).item.template is Template_BaseItem)
            {
               _loc4_ = Template_BaseItem(SlotItem(_loc6_.slotItem).item.template).allblueDonateScore;
            }
            else if(SlotItem(_loc6_.slotItem).item.template is Template_DirectUse)
            {
               _loc4_ = Template_DirectUse(SlotItem(_loc6_.slotItem).item.template).allblueDonateScore;
            }
            else if(SlotItem(_loc6_.slotItem).item.template is Template_Mounts)
            {
               _loc4_ = Template_Mounts(SlotItem(_loc6_.slotItem).item.template).allblueDonateScore;
            }
            _loc5_ += _loc4_ * _loc6_.num;
         }
         this.curDonateNum.text = String(_loc5_);
      }
      
      private function onDouble(param1:MouseEvent) : void
      {
         dispatchEvent(new BaseEvent("ItemDonate",param1.currentTarget._data));
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(DonateItemsWinMediator.NAME);
      }
      
      private function confirmSell(param1:SlotItem, param2:uint) : void
      {
         var _loc3_:Object = {
            "slotItem":param1,
            "num":param2
         };
         dispatchEvent(new BaseEvent("DonateItem",_loc3_));
         AppFacade.instance.sendNotification(NoticeConst.DONATEDATA,_loc3_);
      }
      
      public function updateNum() : void
      {
         this.donateNum.text = String(Number(this.donateNum.text) + this._num);
      }
      
      override public function close() : void
      {
         super.close();
         if(PopUpCenter.containsWin(ModuleName.DONATE_ITEM_BAG))
         {
            AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.DONATE_ITEM_BAG,ModuleParams.act_Close,false,false));
         }
      }
   }
}

