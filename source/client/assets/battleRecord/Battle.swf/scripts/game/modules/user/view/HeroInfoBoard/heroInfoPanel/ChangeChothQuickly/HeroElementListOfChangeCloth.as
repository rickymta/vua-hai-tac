package game.modules.user.view.HeroInfoBoard.heroInfoPanel.ChangeChothQuickly
{
   import flash.filters.GlowFilter;
   import game.data.group.HeroDetailData;
   import game.drag.DragManager;
   import game.drag.DragSprite;
   import game.drag.IDropable;
   import game.items.framework.interfaces.IElementInterface;
   import game.items.framework.items.ElementItem;
   import game.modules.user.event.HeroEquipDropEvent;
   import game.modules.user.event.HeroesInfoPanelSlotEvent;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.slot.ElementSlot;
   import mmo.ui.control.slot.IBaseSlotItem;
   import mmo.ui.control.slot.SlotItem;
   import mx.binding.utils.BindingUtils;
   import mx.binding.utils.ChangeWatcher;
   import util.Globalization;
   
   public class HeroElementListOfChangeCloth extends UISprite implements IDropable
   {
      
      private var _element1:ElementSlot;
      
      private var _element2:ElementSlot;
      
      private var _element3:ElementSlot;
      
      private var _element4:ElementSlot;
      
      private var _element5:ElementSlot;
      
      private var _element6:ElementSlot;
      
      private var _element7:ElementSlot;
      
      private var _element8:ElementSlot;
      
      private var _heroData:HeroDetailData;
      
      private var _currentSlot:ElementSlot;
      
      private var _changeWatcher:ChangeWatcher;
      
      public function HeroElementListOfChangeCloth()
      {
         super();
         this.addUI();
      }
      
      private function addUI() : void
      {
         this._element1 = this.getSlot(1,8,30);
         this._element2 = this.getSlot(2,60,30);
         this._element3 = this.getSlot(3,8,92);
         this._element4 = this.getSlot(4,60,92);
         this._element5 = this.getSlot(5,8,153);
         this._element6 = this.getSlot(6,60,153);
         this._element7 = this.getSlot(7,8,215);
         this._element8 = this.getSlot(8,60,215);
      }
      
      protected function onSlotDrop(param1:HeroesInfoPanelSlotEvent) : void
      {
         if(param1.target as ElementSlot)
         {
            if((param1.target as ElementSlot).equipClass == param1.equipClass && Boolean(this.heroData))
            {
               AppFacade.instance.sendNotification(NoticeConst.CS_ELEMENT_EXCHANGE,[param1.hid,this.heroData.hid,param1.equipClass]);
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
      
      private function getSlot(param1:int, param2:Number, param3:Number) : ElementSlot
      {
         var _loc4_:ElementSlot = new ElementSlot(param1);
         _loc4_.x = param2;
         _loc4_.y = param3;
         addChild(_loc4_);
         _loc4_.addEventListener(HeroesInfoPanelSlotEvent.NAME,this.onSlotDrop);
         return _loc4_;
      }
      
      private function setElement(param1:ElementSlot) : void
      {
         var _loc2_:ElementItem = null;
         var _loc3_:SlotItem = null;
         if(Boolean(this.heroData) && Boolean(param1))
         {
            _loc2_ = this.heroData.getElementAt(param1.equipClass) as ElementItem;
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
            this.setElement(this._element1);
            this.setElement(this._element2);
            this.setElement(this._element3);
            this.setElement(this._element4);
            this.setElement(this._element5);
            this.setElement(this._element6);
            this.setElement(this._element7);
            this.setElement(this._element8);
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
      
      private function onDataChane(param1:Boolean) : void
      {
         this.refreshEquip();
      }
      
      private function releaseBind() : void
      {
         if(this._changeWatcher)
         {
            this._changeWatcher.unwatch();
            this._changeWatcher = null;
         }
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
                  _loc5_ = (_loc4_.item.template as IElementInterface).type;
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
                  _loc5_ = (_loc4_.item.template as IElementInterface).type;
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
      
      public function reset() : void
      {
         this.releaseBind();
         this.heroData = null;
         this.setElement(this._element1);
         this.setElement(this._element2);
         this.setElement(this._element3);
         this.setElement(this._element4);
         this.setElement(this._element5);
         this.setElement(this._element6);
         this.setElement(this._element7);
         this.setElement(this._element8);
      }
      
      public function getSlotByClass(param1:int) : ElementSlot
      {
         switch(param1)
         {
            case 1:
               return this._element1;
            case 2:
               return this._element2;
            case 3:
               return this._element3;
            case 4:
               return this._element4;
            case 5:
               return this._element5;
            case 6:
               return this._element6;
            case 7:
               return this._element7;
            case 8:
               return this._element8;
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

