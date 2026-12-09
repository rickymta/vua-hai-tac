package game.modules.bag.ui
{
   import flash.display.DisplayObjectContainer;
   import flash.events.MouseEvent;
   import flash.utils.getTimer;
   import game.drag.DragManager;
   import game.drag.DragSprite;
   import game.drag.IDropable;
   import game.manager.UIManager;
   import game.modules.bag.mediator.DepotMediator;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.tab.MouseTabButton;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.utils.Guid;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class DepotBagPanel extends PopUpWindow implements IDropable
   {
      
      private var _container:UIBox;
      
      private var _slots:Vector.<Slot>;
      
      public var capacityTxt:Label;
      
      public var slotBg:UISkin;
      
      public var sortBtn:Button;
      
      public var pageBar:UISprite;
      
      private var _bagList:Array;
      
      // VHT: 20 trang x 42 ô (840 ô). 5 nút trang dùng chung cho 4 nhóm; curPage/nextPage chuyển nhóm.
      public static const PAGE_BUTTONS:int = 5;
      
      public var pageGroup:int = 0;
      
      public var curPage:Button;
      
      public var nextPage:Button;
      
      private var _lastArrowFlip:int = 0;
      
      public function DepotBagPanel()
      {
         super(338,470);
         isLive = true;
         allowDrag = true;
         setTitleImageData(UIManager.getUISkin("title_depot").bitmapData);
         this._slots = new Vector.<Slot>();
         this._bagList = [];
         this.slotBg = UIManager.getUISkin("group_bg");
         this.slotBg.x = 6;
         this.slotBg.y = 30;
         pane.addChild(this.slotBg);
         this.pageBar = new UISprite();
         pane.addChild(this.pageBar);
         var _loc1_:String = Guid.getUID();
         var _loc2_:int = 0;
         while(_loc2_ < PAGE_BUTTONS)
         {
            this.addPageButton(this.pageBar,StringUtil.substitute(Globalization.yeshu,String(_loc2_ + 1)),_loc1_);
            _loc2_++;
         }
         this.curPage = new Button("",null,23,UIManager.getMultiUISkin("button_left"));
         this.curPage.x = 2;
         this.curPage.y = 5;
         this.curPage.visible = false;
         this.curPage.enabled = false;
         pane.addChild(this.curPage);
         this.nextPage = new Button("",null,23,UIManager.getMultiUISkin("button_right"));
         this.nextPage.x = 297;
         this.nextPage.y = 5;
         this.nextPage.visible = false;
         this.nextPage.enabled = false;
         pane.addChild(this.nextPage);
         this.pageBar.y = 5;
         this._container = new UIBox();
         this._container.lineMaxChildrenNumber = 6;
         this._container.rowMaxChildrenNumber = 7;
         this._container.lineSpace = 1;
         this._container.rowSpace = 2;
         pane.addChild(this._container);
         this._container.x = 15;
         this._container.y = 38;
         this.initSlots(this._container,this._slots);
         this.capacityTxt = new Label("",TextFormatLib.format_0xFFED89_11px,[FilterLib.glow_0x272727]);
         this.capacityTxt.y = 426;
         this.capacityTxt.x = 20;
         addChild(this.capacityTxt);
         this.sortBtn = new Button(Globalization.zhengli,TextFormatLib.format_0xFFB932_12px,70);
         this.sortBtn.setSize(70,26);
         this.sortBtn.x = 219;
         this.sortBtn.y = 396;
         pane.addChild(this.sortBtn);
         AppFacade.instance.registerMediator(new DepotMediator(this));
      }
      
      private function addPageButton(param1:DisplayObjectContainer, param2:String, param3:String) : void
      {
         var _loc4_:MouseTabButton = new MouseTabButton(param2,false,true,null,param3);
         _loc4_.setStateFormat(TextFormatLib.format_0xFFB932_12px,TextFormatLib.format_0xFFED89_12px);
         _loc4_.setSize(52,23);
         param1.addChild(_loc4_);
         _loc4_.x = 28 + 53 * this._bagList.length;
         this._bagList.push(_loc4_);
      }
      
      // VHT: đổi nhãn 5 nút theo nhóm trang (nhóm 2: Trang 11..15).
      public function setPageGroup(param1:int) : void
      {
         this.pageGroup = param1;
         var _loc2_:int = 0;
         while(_loc2_ < this._bagList.length)
         {
            MouseTabButton(this._bagList[_loc2_]).text = StringUtil.substitute(Globalization.yeshu,String(param1 * PAGE_BUTTONS + _loc2_ + 1));
            _loc2_++;
         }
      }
      
      // VHT: đang kéo đồ mà rê chuột vào mũi tên thì chuyển nhóm trang; thả đồ ra nền cửa sổ thì huỷ kéo như túi đồ (BagPanel).
      public function dragHandler(param1:String, param2:DragSprite, param3:IDropable) : void
      {
         var _loc4_:Button = null;
         switch(param1)
         {
            case DragManager.OVER:
               if(stage == null || getTimer() - this._lastArrowFlip < 600)
               {
                  break;
               }
               if(this.curPage.visible && this.curPage.enabled && this.curPage.hitTestPoint(stage.mouseX,stage.mouseY))
               {
                  _loc4_ = this.curPage;
               }
               else if(this.nextPage.visible && this.nextPage.enabled && this.nextPage.hitTestPoint(stage.mouseX,stage.mouseY))
               {
                  _loc4_ = this.nextPage;
               }
               if(_loc4_ != null)
               {
                  this._lastArrowFlip = getTimer();
                  _loc4_.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
               }
               break;
            case DragManager.OUT:
               break;
            case DragManager.DROP:
               param2.sourceSp.dragOver();
               param2.dragOver();
         }
      }
      
      public function get bagList() : Array
      {
         return this._bagList;
      }
      
      public function get slots() : Vector.<Slot>
      {
         return this._slots;
      }
      
      private function initSlots(param1:UISprite, param2:Vector.<Slot>) : void
      {
         var _loc4_:uint = 0;
         var _loc5_:Slot = null;
         var _loc3_:uint = 0;
         while(_loc3_ < 7)
         {
            _loc4_ = 0;
            while(_loc4_ < 6)
            {
               _loc5_ = new Slot();
               param1.addChild(_loc5_);
               _loc5_.width = BagStateLib.SlotW;
               _loc5_.height = BagStateLib.SlotH;
               _loc5_.setLockToolTip(Globalization.getString("bag.63"));
               param2[_loc3_ * 6 + _loc4_] = _loc5_;
               _loc4_++;
            }
            _loc3_++;
         }
         this.slotBg.setSize(6 * (BagStateLib.SlotW + 2) + 16,7 * (BagStateLib.SlotH + 2) + 10);
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         if(!PopUpCenter.containsWin(ModuleName.module_backPack))
         {
            AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_backPack,ModuleParams.act_Open,null,false));
         }
         else
         {
            PopUpCenter.getWinByName(ModuleName.module_backPack).x = 668;
         }
         this.x = 328;
         this.y = 110;
      }
      
      override public function close() : void
      {
         super.close();
         if(PopUpCenter.containsWin(ModuleName.module_backPack))
         {
            PopUpCenter.getWinByName(ModuleName.module_backPack).x = (Core.stgW - PopUpCenter.getWinByName(ModuleName.module_backPack).width) / 2;
            PopUpCenter.getWinByName(ModuleName.module_backPack).y = (Core.stgH - PopUpCenter.getWinByName(ModuleName.module_backPack).height) / 2;
         }
      }
   }
}

