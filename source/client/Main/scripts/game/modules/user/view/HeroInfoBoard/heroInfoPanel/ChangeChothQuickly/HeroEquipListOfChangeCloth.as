package game.modules.user.view.HeroInfoBoard.heroInfoPanel.ChangeChothQuickly
{
   import flash.filters.GlowFilter;
   import game.data.group.HeroDetailData;
   import game.drag.DragManager;
   import game.drag.DragSprite;
   import game.drag.IDropable;
   import game.items.framework.interfaces.IEquipmentInterface;
   import game.items.framework.items.Equipment;
   import game.modules.user.event.HeroEquipDropEvent;
   import game.modules.user.event.HeroesInfoPanelSlotEvent;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.slot.EquipmentSlot;
   import mmo.ui.control.slot.IBaseSlotItem;
   import mmo.ui.control.slot.SlotItem;
   import mx.binding.utils.BindingUtils;
   import mx.binding.utils.ChangeWatcher;
   import util.Globalization;
   
   public class HeroEquipListOfChangeCloth extends UISprite implements IDropable
   {
      
      private var hat:EquipmentSlot;
      
      private var mantle:EquipmentSlot;
      
      private var weapon:EquipmentSlot;
      
      private var cloth:EquipmentSlot;
      
      private var book:EquipmentSlot;
      
      private var ring:EquipmentSlot;
      
      private var necklace:EquipmentSlot;
      
      private var other:EquipmentSlot;
      
      private var _heroData:HeroDetailData;
      
      private var currentSlot:EquipmentSlot;
      
      private var changeWatcher:ChangeWatcher;
      
      public function HeroEquipListOfChangeCloth()
      {
         super();
         this.addUI();
      }
      
      private function addUI() : void
      {
         this.hat = this.getSlot("heroPannalSlot",5);
         this.hat.x = 8;
         this.hat.y = 30;
         this.addChild(this.hat);
         this.hat.addEventListener(HeroesInfoPanelSlotEvent.NAME,this.onSlotDrop);
         this.mantle = this.getSlot("heroPannalSlot",6);
         this.mantle.x = 60;
         this.mantle.y = 30;
         this.addChild(this.mantle);
         this.mantle.addEventListener(HeroesInfoPanelSlotEvent.NAME,this.onSlotDrop);
         this.cloth = this.getSlot("heroPannalSlot",4);
         this.cloth.x = 60;
         this.cloth.y = 92;
         this.addChild(this.cloth);
         this.cloth.addEventListener(HeroesInfoPanelSlotEvent.NAME,this.onSlotDrop);
         this.necklace = this.getSlot("heroPannalSlot",7);
         this.necklace.x = 60;
         this.necklace.y = 153;
         this.addChild(this.necklace);
         this.necklace.addEventListener(HeroesInfoPanelSlotEvent.NAME,this.onSlotDrop);
         this.weapon = this.getSlot("heroPannalSlot",1);
         this.weapon.x = 60;
         this.weapon.y = 214;
         this.addChild(this.weapon);
         this.weapon.addEventListener(HeroesInfoPanelSlotEvent.NAME,this.onSlotDrop);
         this.book = this.getSlot("heroPannalSlot",3);
         this.book.x = 8;
         this.book.y = 274;
         this.addChild(this.book);
         this.book.addEventListener(HeroesInfoPanelSlotEvent.NAME,this.onSlotDrop);
         this.ring = this.getSlot("heroPannalSlot",2);
         this.ring.x = 60;
         this.ring.y = 274;
         this.addChild(this.ring);
         this.ring.addEventListener(HeroesInfoPanelSlotEvent.NAME,this.onSlotDrop);
      }
      
      protected function onSlotDrop(param1:HeroesInfoPanelSlotEvent) : void
      {
         if(param1.target as EquipmentSlot)
         {
            if((param1.target as EquipmentSlot).equipClass == param1.equipClass && Boolean(this.heroData))
            {
               AppFacade.instance.sendNotification(NoticeConst.CS_EUIP_EXCHANGE,[param1.hid,this.heroData.hid,param1.equipClass]);
            }
            if(this.heroData == null)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("hero.12"),
                  "textFormat":TextFormatLib.format_0xff0000_12px
               });
            }
         }
      }
      
      private function removeUI() : void
      {
      }
      
      private function getSlot(param1:String, param2:int) : EquipmentSlot
      {
         return new EquipmentSlot(param2);
      }
      
      public function reset() : void
      {
         this.releaseBind();
         this.heroData = null;
         this.setEquip(this.hat);
         this.setEquip(this.mantle);
         this.setEquip(this.weapon);
         this.setEquip(this.cloth);
         this.setEquip(this.book);
         this.setEquip(this.ring);
         this.setEquip(this.necklace);
      }
      
      private function setEquip(param1:EquipmentSlot) : void
      {
         var _loc2_:Equipment = null;
         var _loc3_:SlotItem = null;
         if(Boolean(this.heroData) && Boolean(param1))
         {
            _loc2_ = this.heroData.getEquipmentAt(param1.equipClass) as Equipment;
            _loc3_ = new SlotItem();
            _loc3_.item = _loc2_;
            param1.setItem(_loc3_,true);
            param1.heroid = this.heroData.hid;
         }
         else
         {
            _loc3_ = new SlotItem();
            _loc3_.item = null;
            param1.setItem(_loc3_,false);
         }
      }
      
      private function refreshEquip() : void
      {
         if(this.heroData)
         {
            this.setEquip(this.hat);
            this.setEquip(this.mantle);
            this.setEquip(this.weapon);
            this.setEquip(this.cloth);
            this.setEquip(this.book);
            this.setEquip(this.ring);
            this.setEquip(this.necklace);
         }
      }
      
      private function bind() : void
      {
         this.releaseBind();
         if(this._heroData)
         {
            this.changeWatcher = BindingUtils.bindSetter(this.onDataChane,this._heroData,"equipmentChange");
         }
      }
      
      private function releaseBind() : void
      {
         if(this.changeWatcher)
         {
            this.changeWatcher.unwatch();
            this.changeWatcher = null;
         }
      }
      
      public function getSlotByClass(param1:int) : EquipmentSlot
      {
         switch(param1)
         {
            case 1:
               return this.weapon;
            case 2:
               return this.ring;
            case 3:
               return this.book;
            case 4:
               return this.cloth;
            case 5:
               return this.hat;
            case 6:
               return this.mantle;
            case 7:
               return this.necklace;
            default:
               return null;
         }
      }
      
      override public function dispose() : void
      {
         if(this.currentSlot)
         {
            this.currentSlot.filters = [];
            this.currentSlot = null;
         }
         this.releaseBind();
         this._heroData = null;
         super.dispose();
      }
      
      private function onDataChane(param1:Boolean) : void
      {
         this.refreshEquip();
      }
      
      public function dragHandler(param1:String, param2:DragSprite, param3:IDropable) : void
      {
         var _loc4_:SlotItem = null;
         var _loc5_:int = 0;
         var _loc6_:Array = null;
         var _loc7_:HeroEquipDropEvent = null;
         switch(param1)
         {
            case DragManager.DROP:
               if(this.currentSlot)
               {
                  this.currentSlot.filters = [];
               }
               if(Boolean(param2.data) && param2.data is IBaseSlotItem)
               {
                  _loc4_ = param2.data as SlotItem;
                  _loc5_ = (_loc4_.item.template as IEquipmentInterface).type;
                  _loc6_ = [this.heroData.hid,_loc5_,_loc4_.item.item_id,_loc4_.item];
                  _loc7_ = new HeroEquipDropEvent();
                  _loc7_.data = _loc6_;
                  this.dispatchEvent(_loc7_);
               }
               param2.sourceSp.dragOver();
               param2.dragOver();
               break;
            case DragManager.OVER:
               if(Boolean(param2.data) && param2.data is IBaseSlotItem)
               {
                  _loc4_ = param2.data as SlotItem;
                  _loc5_ = (_loc4_.item.template as IEquipmentInterface).type;
                  if(this.currentSlot)
                  {
                     this.currentSlot.filters = [];
                  }
                  this.currentSlot = this.getSlotByClass(_loc5_);
                  this.currentSlot.filters = [new GlowFilter(16711680,1)];
               }
               break;
            case DragManager.OUT:
               if(this.currentSlot)
               {
                  this.currentSlot.filters = [];
               }
         }
      }
      
      public function set heroData(param1:HeroDetailData) : void
      {
         this._heroData = param1;
         this.refreshEquip();
         this.bind();
      }
      
      public function get heroData() : HeroDetailData
      {
         return this._heroData;
      }
   }
}

