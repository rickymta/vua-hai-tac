package blacksmith.ui
{
   import blacksmith.events.RefreshEvent;
   import blacksmith.events.ShiftEvent;
   import blacksmith.mediator.BlacksmithMediator;
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.group.HeroData;
   import game.events.SlotEvent;
   import game.items.framework.interfaces.IEquipmentInterface;
   import game.items.framework.items.Equipment;
   import game.manager.AssetManager;
   import game.mvc.AppFacade;
   import game.xmlParsers.user.VIPManager;
   import mmo.ui.control.slot.IBaseSlotItem;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import mmo.ui.control.window.PopUpWindow;
   
   public class BlacksmithWindow extends PopUpWindow
   {
      
      public static const NAME:String = "BlacksmithWindow";
      
      public static const STATE_REFRESH:int = 0;
      
      public static const STATE_ENCHASE:int = 1;
      
      public static const STATE_GEM:int = 2;
      
      public var ui:BlacksmithUI;
      
      private var preSlot:Slot;
      
      public function BlacksmithWindow()
      {
         super(695,494);
         AppFacade.instance.registerMediator(new BlacksmithMediator(this));
         isLive = false;
         this.initTitle();
         this.initUI();
      }
      
      private function initTitle() : void
      {
         setTitleImageData(AssetManager.getImgData("title_blackSmith"));
      }
      
      private function initUI() : void
      {
         this.ui = new BlacksmithUI();
         pane.addChild(this.ui);
         this.ui.addEventListener(MouseEvent.CLICK,this.onClick);
         this.ui.refresh.addEventListener(RefreshEvent.FIX,this.onComponetEvent);
         this.ui.refresh.addEventListener(RefreshEvent.RANDOM,this.onComponetEvent);
         this.ui.refresh.addEventListener(RefreshEvent.FIX_AFFIRM,this.onComponetEvent);
         this.ui.refresh.addEventListener(RefreshEvent.RANDOM_AFFIRM,this.onComponetEvent);
         this.ui.refresh.addEventListener(ShiftEvent.SHIFT_POTENTIALITY,this.onComponetEvent);
         this.ui.unuseEquipment.addEventListener(SlotEvent.DOCLICK,this.selectBagHandler);
         this.ui.addEventListener(SlotEvent.DOCLICK,this.onClick);
      }
      
      private function selectBagHandler(param1:Event) : void
      {
         dispatchEvent(new DataEvent("selectBag"));
      }
      
      private function selectHero_Handler(param1:DataEvent) : void
      {
         dispatchEvent(param1);
      }
      
      private function onComponetEvent(param1:Event) : void
      {
         dispatchEvent(param1);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:Slot = param1.target as Slot;
         if(_loc2_)
         {
            if(_loc2_.slotItem)
            {
               this.preSlot && (this.preSlot.select = false);
               _loc2_.select = true;
               this.ui.equipmentList.itemID = SlotItem(_loc2_.slotItem).item.item_id;
               this.onClickFullSlot(_loc2_);
               this.preSlot = _loc2_;
            }
            param1.stopImmediatePropagation();
         }
      }
      
      private function onClickFullSlot(param1:Slot) : void
      {
         var _loc2_:IBaseSlotItem = param1.slotItem;
         if(!_loc2_)
         {
            return;
         }
         var _loc3_:Array = this.getEquipFreshCost();
         if(SlotItem(_loc2_).item.template is IEquipmentInterface)
         {
            this.ui.refresh.setEquipment(SlotItem(_loc2_).item as Equipment,_loc3_);
         }
      }
      
      public function getEquipFreshCost() : Array
      {
         var _loc1_:Array = [];
         var _loc2_:uint = 1;
         while(_loc2_ < 5)
         {
            _loc1_.push(VIPManager.instance.getVIPDataByVIP(MainData.getInstance().userData.vip).getEquipFresh_CostByType(_loc2_));
            _loc2_++;
         }
         return _loc1_;
      }
      
      private function compareGemEnchanceType(param1:Array, param2:int) : Boolean
      {
         var _loc3_:uint = 0;
         while(_loc3_ < param1.length)
         {
            if(param1[_loc3_] == param2)
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      public function refreshUnuseEquipmentsList(param1:Array) : void
      {
         this.ui.unuseEquipment.setInfo(param1);
      }
      
      public function refreshHeroList(param1:Array) : void
      {
         this.ui.heroList.setHerosInfo(param1);
      }
      
      public function refreshUsedEquipmentsList(param1:HeroData) : void
      {
         this.ui.equipmentList.setEquipmentsInfo(param1);
      }
      
      public function revertUI() : void
      {
         this.ui.refresh;
      }
      
      override public function get posWidth() : Number
      {
         return 629;
      }
      
      override public function get posHeight() : Number
      {
         return 494;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(BlacksmithMediator.NAME);
      }
   }
}

