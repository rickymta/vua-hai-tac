package game.modules.donateItem.win
{
   import flash.display.DisplayObjectContainer;
   import game.drag.DragManager;
   import game.drag.DragSprite;
   import game.drag.IDropable;
   import game.manager.UIManager;
   import game.modules.bag.ui.BagStateLib;
   import game.modules.donateItem.mediator.DonateItemBagMediator;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.tab.MouseTabButton;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.utils.Guid;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class DonateItemBagWin extends PopUpWindow implements IDropable
   {
      
      public var capacityTxt:Label;
      
      public var _container:UISprite;
      
      public var pageBar:UISprite;
      
      private var _bagList:Array;
      
      private var _slots:Vector.<Slot>;
      
      private var _tab_bg:UISkin;
      
      private var bottomSp:UISprite;
      
      public function DonateItemBagWin()
      {
         super(330,370);
         this.isLive = false;
         allowDrag = true;
         setTitleImageData(UIManager.getUISkin("title_bag").bitmapData);
         titleLabel.x = (this.width - titleLabel.width) / 2;
         pane.x = 3;
         pane.y = 26;
         this._bagList = [];
         this._slots = new Vector.<Slot>();
         this.pageBar = new UISprite();
         pane.addChild(this.pageBar);
         var _loc1_:String = Guid.getUID();
         this.addPageButton(this.pageBar,StringUtil.substitute(Globalization.yeshu,Globalization.yi),_loc1_);
         this.addPageButton(this.pageBar,StringUtil.substitute(Globalization.yeshu,Globalization.er),_loc1_);
         this.addPageButton(this.pageBar,StringUtil.substitute(Globalization.yeshu,Globalization.san),_loc1_);
         this.addPageButton(this.pageBar,StringUtil.substitute(Globalization.yeshu,Globalization.si),_loc1_);
         this.addPageButton(this.pageBar,StringUtil.substitute(Globalization.yeshu,Globalization.wu),_loc1_);
         this.pageBar.y = 18;
         this._container = new UISprite();
         pane.addChild(this._container);
         this._container.x = 6;
         this._container.y = 50;
         this.initSlots(this._container,this._slots);
         this.bottomSp = new UISprite();
         this.bottomSp.x = 6;
         this.bottomSp.y = 328;
         pane.addChild(this.bottomSp);
         this.setButtonState(true);
         AppFacade.instance.registerMediator(new DonateItemBagMediator(this));
      }
      
      private function initSlots(param1:UISprite, param2:Vector.<Slot>) : void
      {
         var _loc5_:uint = 0;
         var _loc6_:Slot = null;
         var _loc3_:UISkin = UIManager.getUISkin("group_bg");
         param1.addChild(_loc3_);
         var _loc4_:uint = 0;
         while(_loc4_ < BagStateLib.H)
         {
            _loc5_ = 0;
            while(_loc5_ < BagStateLib.W)
            {
               _loc6_ = new Slot();
               param1.addChild(_loc6_);
               _loc6_.width = BagStateLib.SlotW;
               _loc6_.height = BagStateLib.SlotH;
               _loc6_.x = _loc5_ * (BagStateLib.SlotW + 2) + 7;
               _loc6_.y = _loc4_ * (BagStateLib.SlotH + 2) + 6;
               param2[_loc4_ * BagStateLib.W + _loc5_] = _loc6_;
               _loc5_++;
            }
            _loc4_++;
         }
         _loc3_.setSize(BagStateLib.W * (BagStateLib.SlotW + 2) + 12,BagStateLib.H * (BagStateLib.SlotH + 2) + 10);
      }
      
      private function addPageButton(param1:DisplayObjectContainer, param2:String, param3:String) : void
      {
         var _loc4_:MouseTabButton = new MouseTabButton(param2,false,true,null,param3);
         _loc4_.setStateFormat(TextFormatLib.format_0xFFB932_12px,TextFormatLib.format_0xFFED89_12px);
         _loc4_.setSize(54,23);
         param1.addChild(_loc4_);
         _loc4_.x = 21 + 55 * this._bagList.length;
         this._bagList.push(_loc4_);
      }
      
      public function dragHandler(param1:String, param2:DragSprite, param3:IDropable) : void
      {
         switch(param1)
         {
            case DragManager.OVER:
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
      
      public function setButtonState(param1:Boolean) : void
      {
         var _loc2_:int = 0;
         while(_loc2_ < this._bagList.length)
         {
            MouseTabButton(this._bagList[_loc2_]).enabled = param1;
            _loc2_++;
         }
      }
      
      override public function close() : void
      {
         super.close();
         if(PopUpCenter.containsWin(ModuleName.DONATE_ITEMS_PANEL))
         {
            AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.DONATE_ITEMS_PANEL,ModuleParams.act_Close,false,false));
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(DonateItemBagMediator.NAME);
      }
   }
}

