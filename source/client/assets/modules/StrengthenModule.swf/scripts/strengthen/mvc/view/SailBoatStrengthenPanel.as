package strengthen.mvc.view
{
   import flash.display.DisplayObject;
   import flash.events.DataEvent;
   import flash.events.MouseEvent;
   import game.compose.IItemCompose;
   import game.data.MainData;
   import game.items.ItemManager;
   import game.items.framework.items.Item;
   import game.items.framework.items.ShipEquipment;
   import mmo.ext.color.ColorLib;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import mmo.ui.control.slot.SlotTemplete;
   import strengthen.events.SelectWeaponEvent;
   import strengthen.mc.SailBoatStrengthenMC;
   import util.Globalization;
   
   public class SailBoatStrengthenPanel extends UISprite
   {
      
      public static const BOAT_STRENGTHEN:String = "boatStrengthen";
      
      private var mc:SailBoatStrengthenMC;
      
      private var rowSpace:int = 2;
      
      private var lineSpace:int = 10;
      
      private var rowNum:int = 2;
      
      private var lineNum:int = 5;
      
      private var slots:Array;
      
      private var _unwearBoatEquip:Array;
      
      private var currentPage:int = 1;
      
      private var _composeID:int;
      
      private var hasNum:int;
      
      private var needNum:int;
      
      private var selectEquip:ShipEquipment;
      
      public function SailBoatStrengthenPanel()
      {
         super();
         this.mc = new SailBoatStrengthenMC();
         addChild(this.mc);
         this.mc.title.text = Globalization.zhuchuangzhuangbeiqianghua;
         this.mc.list_title.text = Globalization.zhuchuangzhuangbei;
         this.mc.label_costBelly.text = Globalization.huafeibeili;
         this.mc.txt_notice.text = Globalization.qianghuatips;
         this.mc.btn_strengthen.text = Globalization.qianghua;
         this.mc.listContainer.rowMaxChildrenNumber = this.lineNum;
         this.mc.listContainer.lineMaxChildrenNumber = this.rowNum;
         this.mc.listContainer.rowSpace = this.rowSpace;
         this.mc.listContainer.lineSpace = this.lineSpace;
         this.initSlot();
         this.mc.pageNavigator_btn.addEventListener(MouseEvent.CLICK,this.changePageHandler);
         this.mc.btn_strengthen.addEventListener(MouseEvent.CLICK,this.strengthen_Handler);
         this.mc.btn_strengthen.enabled = false;
      }
      
      private function changePageHandler(param1:MouseEvent) : void
      {
         var _loc3_:Slot = null;
         var _loc4_:int = 0;
         var _loc5_:SlotItem = null;
         this.currentPage = this.mc.pageNavigator_btn.currentPage;
         var _loc2_:uint = 0;
         while(_loc2_ < this.slots.length)
         {
            _loc3_ = this.slots[_loc2_] as Slot;
            this.resetSlotInfo(_loc3_);
            _loc4_ = _loc2_ + (this.currentPage - 1) * this.rowNum * this.lineNum;
            if(Boolean(this._unwearBoatEquip) && this._unwearBoatEquip.length > _loc4_)
            {
               _loc5_ = this.createSlotItem(this._unwearBoatEquip[_loc4_]);
               _loc3_.setItem(_loc5_,false,false,false);
               _loc3_.isShowGlowEffect = false;
               _loc3_.name = _loc5_.item.item_id.toString();
               _loc3_.visible = true;
               if(Boolean(this.selectEquip) && _loc5_.item.item_id == this.selectEquip.item_id)
               {
                  _loc3_.filters = [FilterLib.glow_Ora];
               }
            }
            else
            {
               _loc3_.visible = false;
            }
            _loc2_++;
         }
      }
      
      private function createSlotItem(param1:Item) : SlotItem
      {
         var _loc2_:SlotItem = new SlotItem();
         _loc2_.item = param1;
         _loc2_.gid = MainData.getInstance().bagData.userBag.getItemGid(param1);
         return _loc2_;
      }
      
      private function resetSlotInfo(param1:Slot) : void
      {
         param1.filters = [];
         param1.clearInfo();
         param1.name = "";
      }
      
      private function strengthen_Handler(param1:MouseEvent) : void
      {
         var _loc2_:String = null;
         if(this.hasNum < this.needNum)
         {
            _loc2_ = ItemManager.getInstance().getItemTemplate(String(SlotTemplete(this.mc.stuff.slotItem).tempID)).name;
            PopUpCenter.alertWin(_loc2_ + Globalization.qianghuashuliang,null,null,true);
            return;
         }
         dispatchEvent(new DataEvent(BOAT_STRENGTHEN,false,false,this._composeID.toString()));
      }
      
      private function initSlot() : void
      {
         var _loc2_:Slot = null;
         this.slots = [];
         var _loc1_:uint = 0;
         while(_loc1_ < this.rowNum * this.lineNum)
         {
            _loc2_ = new Slot();
            this.mc.listContainer.addChild(_loc2_);
            _loc2_.addEventListener(MouseEvent.CLICK,this.selectUnWearEquip_Handler);
            this.slots.push(_loc2_);
            _loc1_++;
         }
      }
      
      private function selectUnWearEquip_Handler(param1:MouseEvent) : void
      {
         var _loc4_:DisplayObject = null;
         var _loc2_:ShipEquipment = SlotItem(Slot(param1.currentTarget).slotItem).item as ShipEquipment;
         if(this.selectEquip)
         {
            _loc4_ = this.mc.listContainer.getChildByName(this.selectEquip.item_id.toString());
            (_loc4_) && (_loc4_.filters = []);
         }
         Slot(param1.currentTarget).filters = [FilterLib.glow_Ora];
         this.selectEquip = _loc2_;
         var _loc3_:SelectWeaponEvent = new SelectWeaponEvent(SelectWeaponEvent.SELECT_WEAPON);
         _loc3_.item = _loc2_;
         dispatchEvent(_loc3_);
      }
      
      public function setData(param1:Array) : void
      {
         this._unwearBoatEquip = param1;
         this.mc.pageNavigator_btn.init(this.currentPage,Math.ceil(this._unwearBoatEquip.length / (this.rowNum * this.lineNum)));
         this.changePageHandler(null);
      }
      
      public function setStrengthenEquip(param1:ShipEquipment, param2:IItemCompose) : void
      {
         this.mc.stuff.clearInfo();
         this.mc.equip.clearInfo();
         this.selectEquip = param1;
         this._composeID = param2.composeID;
         this.mc.btn_strengthen.enabled = true;
         this.mc.txt_costBelly.text = param2.needBely.toString();
         this.hasNum = MainData.getInstance().bagData.userBag.numItems(param2.targetID);
         this.needNum = param2.num;
         this.mc.left_txt.text = this.hasNum + "/" + this.needNum;
         this.mc.left_txt.textColor = this.hasNum >= this.needNum ? uint(ColorLib.green) : uint(ColorLib.red);
         var _loc3_:SlotTemplete = new SlotTemplete();
         _loc3_.tempID = param2.targetID;
         this.mc.stuff.setItem(_loc3_,false,false,false,false);
         var _loc4_:SlotItem = new SlotItem();
         _loc4_.item = param1;
         this.mc.equip.setItem(_loc4_,false,false,false,false);
      }
      
      public function clearStrengthenEquip() : void
      {
         this.mc.btn_strengthen.enabled = false;
         this.mc.stuff.clearInfo();
         this.mc.equip.clearInfo();
         this._composeID = 0;
      }
   }
}

