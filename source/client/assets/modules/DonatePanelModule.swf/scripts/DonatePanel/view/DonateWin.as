package DonatePanel.view
{
   import DonatePanel.mediator.DonateWinMediator;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   import game.drag.DragManager;
   import game.drag.DragSprite;
   import game.drag.IDropable;
   import game.events.BaseEvent;
   import game.events.PageNavigatorEvent;
   import game.items.framework.templates.Template_BaseItem;
   import game.items.framework.templates.Template_CardItem;
   import game.items.framework.templates.Template_Demon;
   import game.items.framework.templates.Template_DirectUse;
   import game.items.framework.templates.Template_Equipment;
   import game.items.framework.templates.Template_Fish;
   import game.items.framework.templates.Template_Gem;
   import game.items.framework.templates.Template_GoodWill;
   import game.items.framework.templates.Template_PetEgg;
   import game.manager.UIManager;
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
   import mmo.utils.Guid;
   import util.Globalization;
   
   public class DonateWin extends PopUpWindow implements IDropable
   {
      
      private var items:Dictionary;
      
      private var _tab_bg:UISkin;
      
      public var container:UISprite;
      
      public var tabBar:TabPane;
      
      public var pageNavigator:PageNavigator;
      
      public var donateBtn:Button;
      
      private const W:uint = 3;
      
      private const H:uint = 3;
      
      private var _arr:Array;
      
      public var donateNum:Label;
      
      public var curDonateNum:Label;
      
      private var _num:int;
      
      public function DonateWin()
      {
         var _loc8_:uint = 0;
         var _loc9_:DonateItem = null;
         super(519,420);
         this.isLive = false;
         this.allowDrag = true;
         setTitleImageData(UIManager.getUISkin("donateTitle").bitmapData);
         this.items = new Dictionary();
         this._tab_bg = UIManager.getUISkin("text_bg_2");
         this._tab_bg.setSize(450,25);
         this._tab_bg.y = -5;
         pane.addChild(this._tab_bg);
         var _loc1_:Label = new Label(Globalization.getString("devilFruit.5"),TextFormatLib.format_0xffed89_14px,[FilterLib.glow_0x272727]);
         _loc1_.x = 130;
         _loc1_.y = 32;
         addChild(_loc1_);
         this.donateNum = new Label("",TextFormatLib.format_0xFFFFFF_18px_verdana,[FilterLib.glow_0x272727]);
         this.donateNum.x = _loc1_.x + 80;
         this.donateNum.y = _loc1_.y - 4;
         addChild(this.donateNum);
         var _loc2_:Label = new Label(Globalization.getString("devilFruit.6"),TextFormatLib.format_0x21aeff_12px,[FilterLib.glow_0x272727]);
         _loc2_.textColor = 65280;
         _loc2_.x = 330;
         _loc2_.y = 33;
         addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("group_bg");
         _loc3_.setSize(496,290);
         _loc3_.x = 6;
         _loc3_.y = 25;
         pane.addChild(_loc3_);
         this.container = new UISprite();
         this.container.y = 35;
         this.container.x = 15;
         pane.addChild(this.container);
         this.donateBtn = new Button("",null,75,UIManager.getMultiUISkin("donateBtn"));
         this.donateBtn.x = 190;
         this.donateBtn.y = 360;
         addChild(this.donateBtn);
         this.donateBtn.enabled = false;
         this.donateBtn.addEventListener(MouseEvent.CLICK,this.donateClick);
         var _loc4_:Label = new Label(Globalization.getString("devilFruit.17"),TextFormatLib.format_0x21aeff_12px,[FilterLib.glow_0x272727]);
         _loc4_.textColor = 65280;
         _loc4_.x = 330;
         _loc4_.y = 370;
         addChild(_loc4_);
         var _loc5_:Label = new Label(Globalization.getString("devilFruit.7"),TextFormatLib.format_0x00FF00_14px,[FilterLib.glow_0x272727]);
         _loc5_.x = 160;
         _loc5_.y = 290;
         addChild(_loc5_);
         this.curDonateNum = new Label("",TextFormatLib.format_0x00FF00_14px,[FilterLib.glow_0x272727]);
         this.curDonateNum.x = 315;
         this.curDonateNum.y = _loc5_.y;
         addChild(this.curDonateNum);
         var _loc6_:uint = 0;
         while(_loc6_ < this.H)
         {
            _loc8_ = 0;
            while(_loc8_ < this.W)
            {
               _loc9_ = new DonateItem();
               _loc9_.visible = false;
               this.container.addChild(_loc9_);
               _loc9_.x = _loc8_ * (_loc9_.width + 2);
               _loc9_.y = _loc6_ * _loc9_.height;
               this.items[_loc6_ * this.W + _loc8_] = _loc9_;
               _loc8_++;
            }
            _loc6_++;
         }
         var _loc7_:String = Guid.getUID();
         this.pageNavigator = new PageNavigator();
         pane.addChild(this.pageNavigator);
         this.pageNavigator.x = (this.width - this.pageNavigator.width) / 2 - 20;
         this.pageNavigator.y = 283;
         this.pageNavigator.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePage_Handler);
         AppFacade.instance.registerMediator(new DonateWinMediator(this));
      }
      
      private function donateClick(param1:MouseEvent) : void
      {
         var _loc2_:DonateItemAlert = new DonateItemAlert(this.confirmFun);
         PopUpCenter.addPopUp(DonateItemAlert.NAME,_loc2_,true,true,this._arr);
         _loc2_.y = 195;
      }
      
      public function confirmFun(param1:Array, param2:int) : void
      {
         this._num = param2;
         if(param1)
         {
            AppFacade.instance.sendNotification(NoticeConst.DONATEITEM,[param1,param2]);
         }
      }
      
      private function changePage_Handler(param1:PageNavigatorEvent) : void
      {
         var _loc2_:uint = uint(param1.currentPage);
         this.freshDataItem(this._arr,_loc2_);
      }
      
      public function dragHandler(param1:String, param2:DragSprite, param3:IDropable) : void
      {
         var _loc4_:SlotItem = null;
         var _loc5_:DonateAlert = null;
         switch(param1)
         {
            case DragManager.OVER:
            case DragManager.OUT:
               break;
            case DragManager.DROP:
               _loc4_ = SlotItem(param2.data);
               if(_loc4_.num == 1)
               {
                  this.confirmSell(_loc4_,_loc4_.num);
               }
               else
               {
                  _loc5_ = new DonateAlert(_loc4_,null,true,this.confirmSell);
                  PopUpCenter.addPopUp(Guid.getUID(),_loc5_,true,true);
               }
               param2.sourceSp.dragOver();
               param2.dragOver();
         }
      }
      
      public function freshDataItem(param1:Array, param2:uint = 1) : void
      {
         var _loc4_:int = 0;
         var _loc6_:* = undefined;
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
            DonateItem(this.items[_loc3_ % (this.W * this.H)]).visible = false;
            if(param1[_loc3_])
            {
               DonateItem(this.items[_loc3_ % (this.W * this.H)]).visible = true;
               DonateItem(this.items[_loc3_ % (this.W * this.H)]).selectBj.visible = false;
               DonateItem(this.items[_loc3_ % (this.W * this.H)]).name = param1[_loc3_].slotItem.item.item_id.toString();
               DonateItem(this.items[_loc3_ % (this.W * this.H)]).setItems(param1[_loc3_]);
               DonateItem(this.items[_loc3_ % (this.W * this.H)]).addEventListener("DOUBLE_CLICK",this.onDouble);
               DonateItem(this.items[_loc3_ % (this.W * this.H)]).buttonMode = true;
               this.donateBtn.enabled = true;
            }
            _loc3_++;
         }
         var _loc5_:Number = 0;
         for each(_loc6_ in param1)
         {
            if(SlotItem(_loc6_.slotItem).item.template is Template_Fish)
            {
               _loc4_ = int(Template_Fish(SlotItem(_loc6_.slotItem).item.template).daimonappleDonation);
            }
            else if(SlotItem(_loc6_.slotItem).item.template is Template_Equipment)
            {
               _loc4_ = int(Template_Equipment(SlotItem(_loc6_.slotItem).item.template).daimonappleDonation);
            }
            else if(SlotItem(_loc6_.slotItem).item.template is Template_BaseItem)
            {
               _loc4_ = int(Template_BaseItem(SlotItem(_loc6_.slotItem).item.template).daimonappleDonation);
            }
            else if(SlotItem(_loc6_.slotItem).item.template is Template_GoodWill)
            {
               _loc4_ = int(Template_GoodWill(SlotItem(_loc6_.slotItem).item.template).daimonappleDonation);
            }
            else if(SlotItem(_loc6_.slotItem).item.template is Template_DirectUse)
            {
               _loc4_ = int(Template_DirectUse(SlotItem(_loc6_.slotItem).item.template).daimonappleDonation);
            }
            else if(SlotItem(_loc6_.slotItem).item.template is Template_PetEgg)
            {
               _loc4_ = int(Template_PetEgg(SlotItem(_loc6_.slotItem).item.template).daimonappleDonation);
            }
            else if(SlotItem(_loc6_.slotItem).item.template is Template_CardItem)
            {
               _loc4_ = int(Template_CardItem(SlotItem(_loc6_.slotItem).item.template).daimonappleDonation);
            }
            else if(SlotItem(_loc6_.slotItem).item.template is Template_Demon)
            {
               _loc4_ = int(Template_Demon(SlotItem(_loc6_.slotItem).item.template).daimonappleDonation);
            }
            else
            {
               _loc4_ = int(Template_Gem(SlotItem(_loc6_.slotItem).item.template).daimonappleDonation);
            }
            _loc5_ += _loc4_ * _loc6_.num;
         }
         this.curDonateNum.text = String(_loc5_);
      }
      
      private function onDouble(param1:MouseEvent) : void
      {
         dispatchEvent(new BaseEvent("ItemDonate",param1.currentTarget._data));
      }
      
      override public function close() : void
      {
         super.close();
         if(PopUpCenter.containsWin(ModuleName.DONATEBAG))
         {
            AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.DONATEBAG,ModuleParams.act_Close,false,false));
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(DonateWinMediator.NAME);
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
   }
}

