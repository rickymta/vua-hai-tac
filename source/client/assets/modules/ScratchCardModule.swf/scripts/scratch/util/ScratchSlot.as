package scratch.util
{
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.Timer;
   import game.drag.DragManager;
   import game.drag.DragSourceTypeLib;
   import game.drag.DragSprite;
   import game.drag.ICanDragable;
   import game.drag.IDropable;
   import game.events.SlotEvent;
   import game.items.ItemManager;
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.interfaces.IDressInterface;
   import game.items.framework.interfaces.IEquipmentInterface;
   import game.items.framework.interfaces.IPetEggInterface;
   import game.items.framework.interfaces.IShipEquipmentInterface;
   import game.items.framework.interfaces.ITreasureInterface;
   import game.items.framework.templates.Template_Fragment;
   import game.items.framework.templates.Template_PetEgg;
   import game.items.framework.templates.Template_Treasure;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.modules.user.event.HeroesInfoPanelSlotEvent;
   import mmo.Config;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.infoMC.IconInfoMC;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.IBaseSlotItem;
   import mmo.ui.control.slot.SlotItem;
   import mmo.ui.control.slot.SlotTemplete;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class ScratchSlot extends UISprite implements IDropable, ICanDragable
   {
      
      public var heroSite:int;
      
      public var _itemNum_txt:Label;
      
      public var _slotbg:UISkin;
      
      public var _slot_back:UISkin;
      
      public var _itemSp:Sprite;
      
      public var _itemImg:Bitmap;
      
      public var lockMC:UISprite;
      
      private var timeIcon:UISkin;
      
      private var petIcon:UISkin;
      
      private var _canDrag:Boolean;
      
      private var _isProvisional:Boolean;
      
      private var _isShowGlowEffect:Boolean = true;
      
      private var _slotItem:IBaseSlotItem;
      
      private var _isLock:Boolean = false;
      
      private var _canReceiveDrag:Boolean;
      
      private var _clickEnabled:Boolean;
      
      private var timer:Timer;
      
      private var _doubleClick:Boolean;
      
      protected var overbg:UISkin;
      
      private var localX:Number;
      
      private var localY:Number;
      
      protected var _maskSp:UISkin;
      
      protected var selectbg:UISkin;
      
      private var _isSmoothing:Boolean;
      
      public var hightEffect:MovieClip;
      
      public var hasMC:MovieClip;
      
      private var _tips:String = "";
      
      private var isSelect:Boolean;
      
      public function ScratchSlot(param1:UISkin = null, param2:Boolean = false)
      {
         super();
         doubleClickEnabled = false;
         this._isSmoothing = param2;
         this._slotbg = param1 ? param1 : UIManager.getUISkin("slot_bg");
         this._slotbg.smoothing = this._isSmoothing;
         addChild(this._slotbg);
         this._itemSp = new Sprite();
         addChild(this._itemSp);
         this.initItemSp();
         setSize(48,48);
         this.overbg = UIManager.getUISkin("slot_focus");
         this.overbg.smoothing = this._isSmoothing;
         this.overbg.setSize(48,48);
         this.selectbg = UIManager.getUISkin("slot_select");
         this.selectbg.setSize(54,54);
         this.hightEffect = AssetManager.getMc("RightLight50");
         this.hightEffect.x = 25;
         this.hightEffect.y = 25;
         this.hightEffect.visible = false;
         this.hightEffect.stop();
         addChild(this.hightEffect);
         this.hasMC = AssetManager.getMc("scratchCardHave");
         addChild(this.hasMC);
         this.hasMC.x = 25;
         this.hasMC.y = 25;
         this.hasMC.mouseEnabled = false;
         this.hasMC.mouseChildren = false;
         this.hasMC.stop();
         this.hasMC.visible = false;
         this.timer = new Timer(250,1);
         this.timer.addEventListener(TimerEvent.TIMER_COMPLETE,this.completeHandler);
      }
      
      public static function getQualityBorder(param1:int) : UISkin
      {
         var _loc2_:UISkin = null;
         switch(param1)
         {
            case 1:
               _loc2_ = UIManager.getUISkin("white");
               break;
            case 2:
               _loc2_ = UIManager.getUISkin("green");
               break;
            case 3:
               _loc2_ = UIManager.getUISkin("blue");
               break;
            case 4:
               _loc2_ = UIManager.getUISkin("orange");
               break;
            case 5:
               _loc2_ = UIManager.getUISkin("red");
               break;
            case 6:
               _loc2_ = UIManager.getUISkin("purple");
               break;
            case 7:
               _loc2_ = UIManager.getUISkin("sunGold");
         }
         return _loc2_;
      }
      
      private function completeHandler(param1:TimerEvent) : void
      {
         this.timer.stop();
         this.timer.reset();
         this._clickEnabled && dispatchEvent(new MouseEvent(SlotEvent.DOCLICK,true,false,this.localX,this.localY));
      }
      
      private function initItemSp() : void
      {
         this._itemNum_txt = new Label("");
         this._itemNum_txt.autoSize = "right";
         this._itemNum_txt.x = 0;
         this._itemNum_txt.y = this.height - 20;
         this._itemNum_txt.width = this.width;
         this._itemNum_txt.mouseEnabled = false;
         addChild(this._itemNum_txt);
         addEventListener(MouseEvent.ROLL_OUT,this.roll_Handler);
         addEventListener(MouseEvent.ROLL_OVER,this.roll_Handler);
         this._maskSp = UIManager.getUISkin("slot_mask");
         this._itemSp.addChild(this._maskSp);
         this.petIcon = UIManager.getUISkin("vicePetIcon");
      }
      
      public function get slotItem() : IBaseSlotItem
      {
         return this._slotItem;
      }
      
      public function dragHandler(param1:String, param2:DragSprite, param3:IDropable) : void
      {
         switch(param1)
         {
            case DragManager.OVER:
            case DragManager.OUT:
               break;
            case DragManager.DROP:
               if(param2.data is SlotItem)
               {
                  this.dealDropItem(param2.data as SlotItem);
               }
               param2.sourceSp.dragOver();
               param2.dragOver();
         }
      }
      
      private function dealDropItem(param1:IBaseSlotItem) : void
      {
         var _loc2_:SlotItem = null;
         var _loc3_:IEquipmentInterface = null;
         var _loc4_:HeroesInfoPanelSlotEvent = null;
         var _loc5_:uint = 0;
         var _loc6_:uint = 0;
         var _loc7_:uint = 0;
         var _loc8_:uint = 0;
         var _loc9_:uint = 0;
         var _loc10_:uint = 0;
         switch(param1.dragSourceType)
         {
            case DragSourceTypeLib.BAG_SLOT:
               if(this._canReceiveDrag)
               {
                  _loc5_ = uint(param1.gid);
                  if(this._slotItem == null)
                  {
                     return;
                  }
                  _loc6_ = uint(this._slotItem.gid);
                  dispatchEvent(new DataEvent(DataEvent.DATA,false,false,_loc5_ + "_" + _loc6_));
               }
               break;
            case DragSourceTypeLib.HEROES_PANEL_EQUIP:
            case DragSourceTypeLib.HEROES_PANEL_SHIP_EQUIP:
               _loc2_ = param1 as SlotItem;
               _loc4_ = new HeroesInfoPanelSlotEvent();
               if(param1 is SlotItem && (_loc2_.item.template is IShipEquipmentInterface || _loc2_.item.template is IEquipmentInterface || _loc2_.item.template is IDressInterface || _loc2_.item.template is ITreasureInterface))
               {
                  _loc4_.item = _loc2_.item;
                  this.dispatchEvent(_loc4_);
               }
               break;
            case DragSourceTypeLib.HEROES_PANEL_GEM_INLAY:
               if(this._canReceiveDrag)
               {
                  _loc7_ = uint(param1.gid);
                  dispatchEvent(new DataEvent(DataEvent.DATA,false,false,_loc7_.toString() + ",0," + DragSourceTypeLib.HEROES_PANEL_GEM_INLAY));
               }
               break;
            case DragSourceTypeLib.HEROES_PANEL_GEM_BAG:
               if(this._canReceiveDrag)
               {
                  _loc8_ = (param1 as SlotItem).item != null ? uint((param1 as SlotItem).item.item_id) : 0;
                  _loc9_ = 0;
                  if(this._slotItem != null)
                  {
                     _loc9_ = (this._slotItem as SlotItem).item != null ? uint((this._slotItem as SlotItem).item.item_id) : 0;
                  }
                  dispatchEvent(new DataEvent(DataEvent.DATA,false,false,_loc8_ + "," + _loc9_));
               }
               break;
            case DragSourceTypeLib.HEROES_PANEL_FRUIT_INLAY:
               if(this._canReceiveDrag)
               {
                  _loc7_ = (param1 as SlotItem).item != null ? uint((param1 as SlotItem).item.item_id) : 0;
                  dispatchEvent(new DataEvent(DataEvent.DATA,false,false,_loc7_.toString() + ",0," + DragSourceTypeLib.HEROES_PANEL_FRUIT_INLAY));
               }
               break;
            case DragSourceTypeLib.HEROES_PANEL_FRUIT_BAG:
               if(this._canReceiveDrag)
               {
                  _loc8_ = (param1 as SlotItem).item != null ? uint((param1 as SlotItem).item.item_id) : 0;
                  _loc9_ = 0;
                  if(this._slotItem != null)
                  {
                     _loc9_ = (this._slotItem as SlotItem).item != null ? uint((this._slotItem as SlotItem).item.item_id) : 0;
                  }
                  dispatchEvent(new DataEvent(DataEvent.DATA,false,false,_loc8_ + "," + _loc9_));
               }
               break;
            case DragSourceTypeLib.HEROES_PANEL_BAG_EQUIP:
               if(this._canReceiveDrag)
               {
                  _loc10_ = uint(param1.gid);
                  dispatchEvent(new DataEvent(DataEvent.DATA,false,false,_loc10_.toString() + ",0," + DragSourceTypeLib.HEROES_PANEL_BAG_EQUIP));
               }
         }
      }
      
      public function dragOver() : void
      {
         this.removeDragEffect();
      }
      
      public function getData() : Object
      {
         return this._slotItem;
      }
      
      public function set isLock(param1:Boolean) : void
      {
         var _loc2_:UISkin = null;
         var _loc3_:String = null;
         this._isLock = param1;
         if(param1)
         {
            this.lockMC = new UISprite();
            this.lockMC.buttonMode = true;
            _loc2_ = UIManager.getUISkin("lock");
            this.lockMC.addChild(_loc2_);
            _loc3_ = StringUtil.substitute(Globalization.getString("bag.43"),ItemManager.getInstance().getItemTemplate(String(Config.openSlotItem)).name);
            if(this._tips != "")
            {
               _loc3_ = this._tips;
            }
            this.lockMC.setToolTip(_loc3_);
            addChild(this.lockMC);
            this.lockMC.x = 13;
            this.lockMC.y = 11;
            this.lockMC.addEventListener(MouseEvent.CLICK,this.openLock_Handler);
         }
         else
         {
            this.lockMC && this.lockMC.unSetToolTip();
            this.lockMC && this.lockMC.dispose();
            this.lockMC && this.lockMC.parent && removeChild(this.lockMC);
            this._tips = "";
         }
      }
      
      public function setLockToolTip(param1:String) : void
      {
         this.lockMC && this.lockMC.setToolTip(param1);
         this._tips = param1;
      }
      
      public function set isShowGlowEffect(param1:Boolean) : void
      {
         this._isShowGlowEffect = param1;
      }
      
      public function setSlotbg(param1:UISkin) : void
      {
         this._slotbg.parent.removeChild(this._slotbg);
         this._slotbg.dispose();
         this._slotbg = param1 ? param1 : UIManager.getUISkin("slot_bg");
         addChildAt(this._slotbg,0);
      }
      
      public function set bgVisible(param1:Boolean) : void
      {
         this._slotbg.visible = param1;
      }
      
      protected function addStartDragEffect() : void
      {
         this._itemImg.filters = [FilterLib.enbaleFilter];
      }
      
      protected function removeDragEffect() : void
      {
         this._itemImg && (this._itemImg.filters = []);
      }
      
      public function setItem(param1:IBaseSlotItem, param2:Boolean = true, param3:Boolean = true, param4:Boolean = true, param5:Boolean = true) : void
      {
         this.clearInfo();
         this._slotItem = param1;
         this._canDrag = param3;
         this._clickEnabled = param5;
         this._canReceiveDrag = param4;
         this._doubleClick = param2;
         if(this._slotItem == null)
         {
            return;
         }
         if(this._slotItem is SlotItem && SlotItem(this._slotItem).item == null)
         {
            return;
         }
         if(this._slotItem is SlotTemplete && SlotTemplete(this._slotItem).tempID == -1)
         {
            return;
         }
         this.freshInfo();
      }
      
      public function clearInfo() : void
      {
         buttonMode = false;
         this._slotItem = null;
         this._isShowGlowEffect = true;
         this._itemImg && this._itemImg.parent && this._itemImg.parent.removeChild(this._itemImg);
         this._itemImg && (this._itemImg.bitmapData = null);
         this._itemImg = null;
         this.petIcon && this.petIcon.parent && this.petIcon.parent.removeChild(this.petIcon);
         this._itemNum_txt.text = "";
         this.removeTimeIcon();
         IconInfoMC.hide();
         this._isLock && this.lockMC && this.lockMC.dispose();
         this._isLock && this.lockMC.parent && removeChild(this.lockMC);
         if(this._slot_back)
         {
            this._slot_back.dispose();
            this._slot_back.parent && this._slot_back.parent.removeChild(this._slot_back);
         }
         this._isLock = false;
         hasEventListener(MouseEvent.MOUSE_DOWN) && removeEventListener(MouseEvent.MOUSE_DOWN,this.mouseDown_Handler);
         hasEventListener(MouseEvent.MOUSE_UP) && removeEventListener(MouseEvent.MOUSE_UP,this.openMenu_Handler);
         hasEventListener(MouseEvent.CLICK) && removeEventListener(MouseEvent.CLICK,this.doClick);
      }
      
      private function freshInfo() : void
      {
         var _loc1_:IBasicInterface = this.getTemplate();
         var _loc2_:String = this.getItemImg(_loc1_);
         this.setQualityBox(_loc1_.quality);
         if(Core.dataLib.chkData(_loc2_))
         {
            if(!this._itemImg)
            {
               this._itemImg = new Bitmap(Core.dataLib.getImgData(_loc2_));
               this._itemImg.smoothing = this._isSmoothing;
               this._itemImg.parent || this._itemSp.addChildAt(this._itemImg,1);
            }
         }
         else
         {
            Core.dataLib.load([_loc2_],this.complete_Handler);
         }
         buttonMode = true;
         if(this._slotItem.num != 0 && (_loc1_ is Template_Fragment || this._slotItem.num > 1))
         {
            this._itemNum_txt.text = this._slotItem.num.toString();
         }
         this.petIcon = UIManager.getUISkin("vicePetIcon");
         if(this._slotItem is SlotItem)
         {
            if(SlotItem(this._slotItem).item.template is IPetEggInterface)
            {
               if(Template_PetEgg(SlotItem(this._slotItem).item.template).petEggType == 0)
               {
                  this._itemSp.addChild(this.petIcon);
                  this.petIcon.x = 30;
                  this.petIcon.y = 2;
               }
            }
         }
         addEventListener(MouseEvent.MOUSE_DOWN,this.mouseDown_Handler);
         addEventListener(MouseEvent.CLICK,this.doClick);
      }
      
      protected function getItemImg(param1:IBasicInterface) : String
      {
         return UrlManager.getItemImgUrl(param1.itemSmall);
      }
      
      private function setQualityBox(param1:int) : void
      {
         this._slot_back = getQualityBorder(param1);
         this._slot_back.smoothing = this._isSmoothing;
         this._slot_back && this._itemSp.addChildAt(this._slot_back,0);
      }
      
      private function getTemplate() : IBasicInterface
      {
         var _loc1_:IBasicInterface = null;
         if(this._slotItem is SlotItem)
         {
            if(SlotItem(this._slotItem).item == null)
            {
               return null;
            }
            _loc1_ = SlotItem(this._slotItem).item.template as IBasicInterface;
         }
         else if(this._slotItem is SlotTemplete)
         {
            if(SlotTemplete(this._slotItem).tempID == -1)
            {
               return null;
            }
            _loc1_ = ItemManager.getInstance().getItemTemplate(SlotTemplete(this._slotItem).tempID.toString()) as IBasicInterface;
         }
         return _loc1_;
      }
      
      private function complete_Handler() : void
      {
         var _loc1_:IBasicInterface = this.getTemplate();
         if(!_loc1_)
         {
            return;
         }
         this._itemImg = this._itemImg || new Bitmap(Core.dataLib.getImgData(this.getItemImg(this.getTemplate())));
         this._itemImg.smoothing = this._isSmoothing;
         if(this._itemSp.numChildren > 0)
         {
            this._itemImg.parent || this._itemSp.addChildAt(this._itemImg,1);
         }
      }
      
      public function addTimeIcon() : void
      {
         this.timeIcon = this.timeIcon || UIManager.getUISkin("time");
         this.timeIcon.x = 3;
         this.timeIcon.y = 2;
         addChild(this.timeIcon);
      }
      
      public function removeTimeIcon() : void
      {
         this.timeIcon && this.timeIcon.parent && removeChild(this.timeIcon);
      }
      
      public function addPetIcon() : void
      {
         this.petIcon = this.petIcon || UIManager.getUISkin("petIcon");
         this.petIcon.x = 30;
         this.petIcon.y = 2;
         addChild(this.petIcon);
      }
      
      public function removePetIcon() : void
      {
         this.petIcon && this.petIcon.parent && removeChild(this.petIcon);
      }
      
      private function openLock_Handler(param1:MouseEvent) : void
      {
         dispatchEvent(new Event(SlotEvent.OPEN_LOCK));
      }
      
      private function itemMove_Handler(param1:MouseEvent) : void
      {
         if(param1.buttonDown == false)
         {
            removeEventListener(MouseEvent.MOUSE_MOVE,this.itemMove_Handler);
            return;
         }
         this.timer.stop();
         this.timer.reset();
         if(this._itemImg == null)
         {
            return;
         }
         var _loc2_:int = this._itemImg.mouseX;
         var _loc3_:int = this._itemImg.mouseY;
         if(_loc2_ < 0)
         {
            _loc2_ = -_loc2_;
         }
         if(_loc3_ < 0)
         {
            _loc3_ = -_loc3_;
         }
         if(_loc2_ + _loc3_ < 6)
         {
            return;
         }
         removeEventListener(MouseEvent.MOUSE_MOVE,this.itemMove_Handler);
         hasEventListener(MouseEvent.MOUSE_UP) && removeEventListener(MouseEvent.MOUSE_UP,this.openMenu_Handler);
         this.addStartDragEffect();
         var _loc4_:DragSprite = this.createDragSp();
         DragManager.dragBase.addChild(_loc4_);
         DragManager.setDefaultDropHandler(this.setDefaultDropHandler);
         DragManager.setDefaultOverHandler(this.setDefaultOverHandler);
         DragManager.startDrag(_loc4_);
         dispatchEvent(new Event(SlotEvent.START_DRAG));
      }
      
      private function setDefaultOverHandler() : void
      {
      }
      
      protected function setDefaultDropHandler() : void
      {
      }
      
      private function createDragSp() : DragSprite
      {
         var _loc1_:DragSprite = new DragSprite();
         var _loc2_:Bitmap = new Bitmap(this._itemImg.bitmapData.clone());
         _loc1_.sourceSp = this;
         _loc1_.data = this.slotItem;
         _loc2_.x = -_loc2_.width / 2;
         _loc2_.y = -_loc2_.height / 2;
         _loc1_.addChild(_loc2_);
         _loc1_.x = Core.mainView.mouseX;
         _loc1_.y = Core.mainView.mouseY;
         return _loc1_;
      }
      
      protected function roll_Handler(param1:MouseEvent) : void
      {
         var _loc2_:IBasicInterface = null;
         var _loc3_:Point = null;
         var _loc4_:Point = null;
         switch(param1.type)
         {
            case MouseEvent.ROLL_OVER:
               addChild(this.overbg);
               _loc2_ = this.getTemplate();
               if(_loc2_ != null)
               {
                  if(_loc2_ is ITreasureInterface && Template_Treasure(_loc2_).suit_id > 0)
                  {
                     if(this._slotItem is SlotTemplete)
                     {
                        IconInfoMC.setContrastObjectContent([{
                           "txt":"",
                           "temp":_loc2_,
                           "item":null
                        },{
                           "txt":"",
                           "temp":_loc2_,
                           "item":null,
                           "append":true
                        }]);
                     }
                     else
                     {
                        IconInfoMC.setContrastObjectContent([{
                           "txt":"",
                           "temp":_loc2_,
                           "item":SlotItem(this._slotItem).item
                        },{
                           "txt":"",
                           "item":SlotItem(this._slotItem).item,
                           "temp":_loc2_,
                           "append":true
                        }]);
                     }
                     _loc3_ = new Point(param1.currentTarget.x,param1.currentTarget.y);
                     _loc3_ = this.parent.localToGlobal(_loc3_);
                     _loc3_.x += this.width;
                     IconInfoMC.showInfoMcs(_loc3_,this.width);
                  }
                  else
                  {
                     if(this._slotItem is SlotTemplete)
                     {
                        IconInfoMC.setContent(_loc2_,null);
                     }
                     else
                     {
                        IconInfoMC.setContent(_loc2_,SlotItem(this._slotItem).item);
                     }
                     _loc4_ = parent.localToGlobal(new Point(this.x + this.width,this.y));
                     IconInfoMC.show(_loc4_,this.width);
                  }
               }
               break;
            case MouseEvent.ROLL_OUT:
               this.overbg.parent && removeChild(this.overbg);
               IconInfoMC.hide();
         }
      }
      
      private function openMenu_Handler(param1:MouseEvent) : void
      {
         removeEventListener(MouseEvent.MOUSE_UP,this.openMenu_Handler);
         hasEventListener(MouseEvent.MOUSE_MOVE) && removeEventListener(MouseEvent.MOUSE_MOVE,this.itemMove_Handler);
      }
      
      private function mouseDown_Handler(param1:MouseEvent) : void
      {
         this.localX = param1.localX;
         this.localY = param1.localY;
         this._canDrag && addEventListener(MouseEvent.MOUSE_MOVE,this.itemMove_Handler);
         addEventListener(MouseEvent.MOUSE_UP,this.openMenu_Handler);
      }
      
      private function doClick(param1:MouseEvent) : void
      {
         if(this.timer.running)
         {
            dispatchEvent(new MouseEvent(MouseEvent.DOUBLE_CLICK,true,true));
            this.timer.stop();
            this.timer.reset();
            return;
         }
         if(this._doubleClick)
         {
            this.timer.start();
            return;
         }
         this._clickEnabled && dispatchEvent(new MouseEvent(SlotEvent.DOCLICK,true,false,this.localX,this.localY));
      }
      
      public function set select(param1:Boolean) : void
      {
         this.isSelect = param1;
         if(param1)
         {
            this.selectbg.x = -3;
            this.selectbg.y = -3;
            addChild(this.selectbg);
         }
         else
         {
            this.selectbg && this.selectbg.parent && removeChild(this.selectbg);
         }
      }
      
      public function get select() : Boolean
      {
         return this.isSelect;
      }
      
      override public function get height() : Number
      {
         return 48;
      }
      
      override public function get width() : Number
      {
         return 48;
      }
      
      override public function dispose() : void
      {
         this._itemImg && (this._itemImg.bitmapData = null);
         super.dispose();
      }
   }
}

