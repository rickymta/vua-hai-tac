package strengthen.mvc.view.mc
{
   import flash.events.DataEvent;
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   import game.data.bag.BagData;
   import game.drag.DragSourceTypeLib;
   import game.events.BaseEvent;
   import game.items.ItemManager;
   import game.items.framework.items.DevilFruit;
   import game.items.framework.items.Item;
   import game.items.framework.templates.Template_DevilFruit;
   import game.manager.UIManager;
   import game.modules.bag.ui.BagStateLib;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import util.Globalization;
   
   public class DevilFruitSplitBagWin extends UISprite
   {
      
      public var title:Label;
      
      public var _container:UISprite;
      
      private var _slots:Vector.<Slot>;
      
      private var scrollPane:ScrollPane;
      
      private var bagArr:Array = [];
      
      private var tarFruit:DevilFruit;
      
      public function DevilFruitSplitBagWin()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg");
         _loc1_.setSize(511,213);
         addChild(_loc1_);
         this._slots = new Vector.<Slot>();
         this.title = new Label(Globalization.getString("Strengthen.157"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.title.width = 510;
         this.title.autoSize = TextFieldAutoSize.CENTER;
         this.title.y = 2;
         addChild(this.title);
         this.scrollPane = new ScrollPane(507,175);
         this.addChild(this.scrollPane);
         this._container = new UISprite();
         this.addChild(this._container);
         this.scrollPane.y = 25;
         this.scrollPane.addToPane(this._container);
         this.scrollPane.updateUI();
         this._container.x = 6;
         this.initSlots(this._container,this._slots);
      }
      
      private function initSlots(param1:UISprite, param2:Vector.<Slot>) : void
      {
         var _loc4_:uint = 0;
         var _loc5_:Slot = null;
         var _loc3_:uint = 0;
         while(_loc3_ < 22)
         {
            _loc4_ = 0;
            while(_loc4_ < 7)
            {
               if(_loc3_ == 21 && _loc4_ > 2)
               {
                  break;
               }
               _loc5_ = new Slot();
               param1.addChild(_loc5_);
               _loc5_.width = BagStateLib.SlotW;
               _loc5_.height = BagStateLib.SlotH;
               _loc5_.x = _loc4_ * (BagStateLib.SlotW + 23) + 7;
               _loc5_.y = _loc3_ * (BagStateLib.SlotH + 15) + 6;
               param2[_loc3_ * 7 + _loc4_] = _loc5_;
               _loc4_++;
            }
            _loc3_++;
         }
      }
      
      public function setBagData(param1:BagData) : void
      {
         var _loc2_:Item = null;
         var _loc3_:uint = 0;
         var _loc4_:* = undefined;
         var _loc5_:SlotItem = null;
         var _loc6_:uint = 0;
         this.bagArr = [];
         for each(_loc2_ in param1.listGridItems())
         {
            if(_loc2_.template is Template_DevilFruit && Template_DevilFruit(_loc2_.template).isFuse == 2)
            {
               _loc4_ = _loc2_.template;
               _loc5_ = this.getSlotItem(_loc2_,_loc4_);
               this.bagArr.push(_loc5_);
            }
         }
         this.bagArr.sort(this.userBagSort);
         _loc3_ = 0;
         while(_loc3_ < 150)
         {
            _loc6_ = _loc3_ % 150;
            Slot(this._slots[_loc6_]).select = false;
            if(_loc3_ < this.bagArr.length)
            {
               Slot(this._slots[_loc6_]).clearInfo();
               Slot(this._slots[_loc6_]).setItem(this.bagArr[_loc3_],true,true,true);
               Slot(this._slots[_loc6_]).addEventListener(DataEvent.DATA,this.moveItem_Handler);
               Slot(this._slots[_loc6_]).addEventListener(MouseEvent.DOUBLE_CLICK,this.clickItem_Handler);
            }
            else
            {
               Slot(this._slots[_loc6_]).clearInfo();
               Slot(this._slots[_loc6_]).setItem(this.getSlotItem(null,null),true,true,true);
               Slot(this._slots[_loc6_]).addEventListener(DataEvent.DATA,this.moveItem_Handler);
               Slot(this._slots[_loc6_]).addEventListener(MouseEvent.DOUBLE_CLICK,this.clickItem_Handler);
            }
            _loc3_++;
         }
      }
      
      private function clickItem_Handler(param1:MouseEvent) : void
      {
         var _loc2_:SlotItem = param1.currentTarget.slotItem;
         dispatchEvent(new BaseEvent("ADDDEVILFRUITSPLITPANEL",_loc2_));
      }
      
      private function moveItem_Handler(param1:DataEvent) : void
      {
         var _loc2_:Array = param1.data.split(",");
         this.tarFruit = ItemManager.getInstance().getItemInstanceByID(_loc2_[0]) as DevilFruit;
         dispatchEvent(new BaseEvent("DELDEVILFRUITSPLIT",this.tarFruit));
      }
      
      private function getSlotItem(param1:Item, param2:*) : SlotItem
      {
         var _loc3_:SlotItem = new SlotItem();
         _loc3_.dragSourceType = DragSourceTypeLib.FUSION_DEVILFRUIT;
         if(param1 == null)
         {
            return _loc3_;
         }
         _loc3_.num = param1.item_num;
         _loc3_.item = param1;
         return _loc3_;
      }
      
      public function userBagSort(param1:Object, param2:Object) : Number
      {
         if(param1.item.template.id < param2.item.template.id)
         {
            return 1;
         }
         if(param1.item.template.id == param2.item.template.id)
         {
            return 0;
         }
         return -1;
      }
   }
}

