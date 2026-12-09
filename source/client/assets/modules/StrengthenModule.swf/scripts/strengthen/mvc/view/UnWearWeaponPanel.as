package strengthen.mvc.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.items.framework.items.Item;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import strengthen.events.SelectWeaponEvent;
   import strengthen.mvc.view.mc.UnWearEquipMC;
   
   public class UnWearWeaponPanel extends Sprite
   {
      
      private var unWearMC:UnWearEquipMC;
      
      private var rowSpace:int = 7;
      
      private var lineSpace:int = 4;
      
      private var rowNum:int = 2;
      
      private var lineNum:int = 5;
      
      private var slots:Array;
      
      private var _data:Array;
      
      public function UnWearWeaponPanel()
      {
         super();
         this.unWearMC = new UnWearEquipMC();
         addChild(this.unWearMC);
         this.unWearMC.listContainer.lineSpace = this.lineSpace;
         this.unWearMC.listContainer.rowSpace = this.rowSpace;
         this.unWearMC.listContainer.lineMaxChildrenNumber = this.rowNum;
         this.unWearMC.listContainer.rowMaxChildrenNumber = this.lineNum;
         this.initSlot();
         this.unWearMC.pageNavigator_btn.addEventListener(MouseEvent.CLICK,this.changePageHandler);
      }
      
      private function changePageHandler(param1:MouseEvent) : void
      {
         this.freshData(this._data);
      }
      
      private function initSlot() : void
      {
         var _loc2_:Slot = null;
         this.slots = [];
         var _loc1_:uint = 0;
         while(_loc1_ < this.rowNum * this.lineNum)
         {
            _loc2_ = new Slot();
            this.unWearMC.listContainer.addChild(_loc2_);
            _loc2_.addEventListener(MouseEvent.CLICK,this.clickHandler);
            this.slots.push(_loc2_);
            _loc1_++;
         }
      }
      
      private function clickHandler(param1:MouseEvent) : void
      {
         var _loc4_:SelectWeaponEvent = null;
         param1.stopImmediatePropagation();
         var _loc2_:Slot = param1.currentTarget as Slot;
         var _loc3_:SlotItem = SlotItem(_loc2_.slotItem);
         if(_loc3_.item != null)
         {
            _loc4_ = new SelectWeaponEvent(SelectWeaponEvent.SELECT_WEAPON);
            _loc4_.item = _loc3_.item;
            dispatchEvent(_loc4_);
         }
      }
      
      public function setData(param1:Array) : void
      {
         this._data = param1;
         this.unWearMC.pageNavigator_btn.init(1,Math.ceil(param1.length / (this.rowNum * this.lineNum)));
         this.freshData(param1);
      }
      
      private function freshData(param1:Array) : void
      {
         var _loc5_:int = 0;
         var _loc6_:SlotItem = null;
         var _loc2_:int = int(this.unWearMC.pageNavigator_btn.currentPage);
         var _loc3_:int = (_loc2_ - 1) * this.rowNum * this.lineNum;
         var _loc4_:int = _loc2_ * this.rowNum * this.lineNum;
         while(_loc3_ < _loc4_)
         {
            _loc5_ = _loc3_ % (this.rowNum * this.lineNum);
            _loc6_ = new SlotItem();
            if(param1[_loc3_])
            {
               _loc6_.item = param1[_loc3_] as Item;
               _loc6_.gid = MainData.getInstance().bagData.userBag.getItemGid(param1[_loc3_] as Item);
               this.slots[_loc5_].setItem(_loc6_,false,false,false);
               (this.slots[_loc5_] as Slot).visible = true;
            }
            else
            {
               (this.slots[_loc5_] as Slot).visible = false;
            }
            _loc3_++;
         }
      }
   }
}

