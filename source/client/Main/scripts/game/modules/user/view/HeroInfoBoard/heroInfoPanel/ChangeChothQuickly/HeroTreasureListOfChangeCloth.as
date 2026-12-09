package game.modules.user.view.HeroInfoBoard.heroInfoPanel.ChangeChothQuickly
{
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.geom.Point;
   import game.data.group.HeroDetailData;
   import game.data.group.TreasureSuitProperty;
   import game.drag.DragManager;
   import game.drag.DragSprite;
   import game.drag.IDropable;
   import game.items.framework.interfaces.ITreasureInterface;
   import game.items.framework.items.TreasureItem;
   import game.modules.user.event.HeroEquipDropEvent;
   import game.modules.user.event.HeroesInfoPanelSlotEvent;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.infoMC.IconInfoMC;
   import mmo.ui.control.slot.IBaseSlotItem;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import mmo.ui.control.slot.TreasureSlot;
   import mx.binding.utils.BindingUtils;
   import mx.binding.utils.ChangeWatcher;
   import util.Globalization;
   
   public class HeroTreasureListOfChangeCloth extends UISprite implements IDropable
   {
      
      private var _treasure_1:TreasureSlot;
      
      private var _treasure_2:TreasureSlot;
      
      private var _treasure_3:TreasureSlot;
      
      private var _treasure_4:TreasureSlot;
      
      private var _treasure_5:TreasureSlot;
      
      private var _treasure_6:TreasureSlot;
      
      private var _heroData:HeroDetailData;
      
      private var _currentSlot:TreasureSlot;
      
      private var _changeWatcher:ChangeWatcher;
      
      public function HeroTreasureListOfChangeCloth()
      {
         super();
         this.addUI();
      }
      
      private function addUI() : void
      {
         this._treasure_1 = this.getSlot(1,8,30);
         this._treasure_2 = this.getSlot(2,60,30);
         this._treasure_3 = this.getSlot(3,8,92);
         this._treasure_4 = this.getSlot(4,60,92);
         this._treasure_5 = this.getSlot(5,8,153);
         this._treasure_6 = this.getSlot(6,60,153);
      }
      
      protected function onSlotDrop(param1:HeroesInfoPanelSlotEvent) : void
      {
         if(param1.target as TreasureSlot)
         {
            if((param1.target as TreasureSlot).equipClass == param1.equipClass && Boolean(this.heroData))
            {
               AppFacade.instance.sendNotification(NoticeConst.CS_TREASURE_EXCHANGE,[param1.hid,this.heroData.hid,param1.equipClass]);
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
      
      private function getSlot(param1:int, param2:Number, param3:Number) : TreasureSlot
      {
         var _loc4_:TreasureSlot = new TreasureSlot(param1);
         _loc4_.x = param2;
         _loc4_.y = param3;
         addChild(_loc4_);
         _loc4_.addEventListener(HeroesInfoPanelSlotEvent.NAME,this.onSlotDrop);
         _loc4_.addEventListener(MouseEvent.MOUSE_OVER,this.onTreasureMouseOver);
         _loc4_.addEventListener(MouseEvent.MOUSE_OUT,this.onTreasureMouseOut);
         return _loc4_;
      }
      
      private function onTreasureMouseOver(param1:MouseEvent) : void
      {
         var _loc2_:Slot = param1.currentTarget as Slot;
         var _loc3_:TreasureItem = (_loc2_.slotItem as SlotItem).item as TreasureItem;
         var _loc4_:Point = new Point(param1.currentTarget.x,param1.currentTarget.y);
         if(this._heroData)
         {
            TreasureSuitProperty.showTreasureSuit(_loc3_,this._heroData.hid,_loc4_,_loc2_);
         }
      }
      
      private function onTreasureMouseOut(param1:MouseEvent) : void
      {
         IconInfoMC.hide();
      }
      
      public function reset() : void
      {
         this.releaseBind();
         this.heroData = null;
         this.setTreasure(this._treasure_1);
         this.setTreasure(this._treasure_2);
         this.setTreasure(this._treasure_3);
         this.setTreasure(this._treasure_4);
         this.setTreasure(this._treasure_5);
         this.setTreasure(this._treasure_6);
      }
      
      private function setTreasure(param1:TreasureSlot) : void
      {
         var _loc2_:TreasureItem = null;
         var _loc3_:SlotItem = null;
         if(Boolean(this.heroData) && Boolean(param1))
         {
            _loc2_ = this.heroData.getTreasureAt(param1.equipClass) as TreasureItem;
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
            this.setTreasure(this._treasure_1);
            this.setTreasure(this._treasure_2);
            this.setTreasure(this._treasure_3);
            this.setTreasure(this._treasure_4);
            this.setTreasure(this._treasure_5);
            this.setTreasure(this._treasure_6);
         }
      }
      
      private function bind() : void
      {
         this.releaseBind();
         if(this._heroData)
         {
            this._changeWatcher = BindingUtils.bindSetter(this.onDataChane,this._heroData,"equipmentChange");
         }
      }
      
      private function releaseBind() : void
      {
         if(this._changeWatcher)
         {
            this._changeWatcher.unwatch();
            this._changeWatcher = null;
         }
      }
      
      public function getSlotByClass(param1:int) : TreasureSlot
      {
         switch(param1)
         {
            case 1:
               return this._treasure_1;
            case 2:
               return this._treasure_2;
            case 3:
               return this._treasure_3;
            case 4:
               return this._treasure_4;
            case 5:
               return this._treasure_5;
            case 6:
               return this._treasure_6;
            default:
               return null;
         }
      }
      
      override public function dispose() : void
      {
         if(this._currentSlot)
         {
            this._currentSlot.filters = [];
            this._currentSlot = null;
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
               if(this._currentSlot)
               {
                  this._currentSlot.filters = [];
               }
               if(Boolean(param2.data) && param2.data is IBaseSlotItem)
               {
                  _loc4_ = param2.data as SlotItem;
                  _loc5_ = (_loc4_.item.template as ITreasureInterface).type;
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
                  _loc5_ = (_loc4_.item.template as ITreasureInterface).type;
                  if(this._currentSlot)
                  {
                     this._currentSlot.filters = [];
                  }
                  this._currentSlot = this.getSlotByClass(_loc5_);
                  this._currentSlot.filters = [new GlowFilter(16711680,1)];
               }
               break;
            case DragManager.OUT:
               if(this._currentSlot)
               {
                  this._currentSlot.filters = [];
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

