package game.modules.store.component
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.Timer;
   import game.events.SlotEvent;
   import game.items.ItemManager;
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.interfaces.ITreasureInterface;
   import game.items.framework.items.Item;
   import game.items.framework.templates.Template_Treasure;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.modules.store.RepurchaseItem;
   import game.modules.store.configDatas.CurrencyType;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.infoMC.IconInfoMC;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.IBaseSlotItem;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import mmo.ui.control.slot.SlotTemplete;
   import util.Globalization;
   
   public class ShopItemRender extends UISprite
   {
      
      private var _slot:Icon;
      
      private var _itemNameTxt:Label;
      
      private var _itemNumTxt:Label;
      
      private var _valueTxt:Label;
      
      private var _container:UISprite;
      
      private var _data:Object;
      
      private var timer:Timer;
      
      private var png_belly:UISkin;
      
      private var png_gold:UISkin;
      
      private var glowFilter:UISkin;
      
      public var selectBj:UISkin;
      
      private var time_bj:UISkin;
      
      private var pos:Sprite;
      
      private var temp:IBasicInterface;
      
      private var _slotItem:IBaseSlotItem;
      
      private var _slot_front:UISkin;
      
      public function ShopItemRender()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("descBorder");
         _loc1_.setSize(152,62);
         addChild(_loc1_);
         this.glowFilter = UIManager.getUISkin("glow_blue");
         this.glowFilter.setSize(160,70);
         this.glowFilter.x = -4;
         this.glowFilter.y = -4;
         this.glowFilter.visible = false;
         addChild(this.glowFilter);
         this.selectBj = UIManager.getUISkin("select_mask_bluej");
         this.selectBj.setSize(152,62);
         this.selectBj.visible = false;
         addChild(this.selectBj);
         buttonMode = true;
         useHandCursor = true;
         doubleClickEnabled = false;
         this._container = new UISprite();
         addChild(this._container);
         this.createUI();
         this.time_bj = UIManager.getUISkin("time");
         this.time_bj.x = 1;
         this.time_bj.y = 1;
         this.time_bj.visible = false;
         addChild(this.time_bj);
         this.timer = new Timer(250,1);
         this.timer.addEventListener(TimerEvent.TIMER_COMPLETE,this.completeHandler);
         addEventListener(MouseEvent.ROLL_OVER,this.rollOverHandler);
         addEventListener(MouseEvent.ROLL_OUT,this.rollOutHandler);
         addEventListener(MouseEvent.CLICK,this.clickHandler);
      }
      
      private function rollOutHandler(param1:MouseEvent) : void
      {
         this.glowFilter.visible = false;
         IconInfoMC.hide();
      }
      
      private function rollOverHandler(param1:MouseEvent) : void
      {
         var _loc2_:Point = null;
         var _loc3_:Point = null;
         this.glowFilter.visible = true;
         if(this.temp != null)
         {
            if(this.temp is ITreasureInterface && Template_Treasure(this.temp).suit_id > 0)
            {
               if(this._slotItem is SlotTemplete)
               {
                  IconInfoMC.setContrastObjectContent([{
                     "txt":"",
                     "temp":this.temp,
                     "item":null
                  },{
                     "txt":"",
                     "temp":this.temp,
                     "item":null,
                     "append":true
                  }]);
               }
               else
               {
                  IconInfoMC.setContrastObjectContent([{
                     "txt":"",
                     "temp":this.temp,
                     "item":SlotItem(this._slotItem).item
                  },{
                     "txt":"",
                     "item":SlotItem(this._slotItem).item,
                     "temp":this.temp,
                     "append":true
                  }]);
               }
               _loc2_ = new Point(param1.currentTarget.x,param1.currentTarget.y);
               _loc2_ = this.parent.localToGlobal(_loc2_);
               _loc2_.x += this.width;
               IconInfoMC.showInfoMcs(_loc2_,this.width);
            }
            else
            {
               if(this._slotItem is SlotTemplete)
               {
                  IconInfoMC.setContent(this.temp,null);
               }
               else
               {
                  IconInfoMC.setContent(this.temp,SlotItem(this._slotItem).item);
               }
               _loc3_ = parent.localToGlobal(new Point(this.x + this.width,this.y));
               IconInfoMC.show(_loc3_,this.width);
            }
         }
      }
      
      private function clickHandler(param1:MouseEvent) : void
      {
         if(this.timer.running)
         {
            this.timer.stop();
            this.timer.reset();
            dispatchEvent(new MouseEvent(MouseEvent.DOUBLE_CLICK));
         }
         else
         {
            this.timer.start();
         }
      }
      
      private function completeHandler(param1:TimerEvent) : void
      {
         this.timer.stop();
         this.timer.reset();
         dispatchEvent(new MouseEvent(SlotEvent.DOCLICK));
      }
      
      public function get data() : Object
      {
         return this._data;
      }
      
      public function setItems(param1:Object) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:game.items.framework.items.Item = null;
         var _loc5_:SlotItem = null;
         var _loc6_:SlotTemplete = null;
         this.clearItems();
         this._data = param1;
         if(param1 is RepurchaseItem)
         {
            this.time_bj.visible = true;
            _loc4_ = RepurchaseItem(param1).item;
            _loc5_ = new SlotItem();
            _loc5_.item = _loc4_;
            _loc5_.num = _loc4_.item_num;
            _loc5_.gid = 0;
            this._slotItem = _loc5_;
            _loc2_ = _loc4_.sellNum;
            _loc3_ = _loc4_.template.sellType;
            this._itemNameTxt.text = _loc4_.template.name;
            this._itemNumTxt.text = _loc4_.item_num > 1 ? _loc4_.item_num.toString() : "";
            this.temp = _loc4_.template as IBasicInterface;
            this._slot.setData(UrlManager.getItemImgUrl(_loc5_.item.itemSmall));
         }
         else
         {
            this.time_bj.visible = false;
            _loc6_ = new SlotTemplete();
            _loc6_.tempID = param1.id;
            _loc6_.gid = param1.shopPlaceID;
            _loc6_.storeID = param1.storeID;
            this._slotItem = _loc6_;
            _loc2_ = int(param1.cost);
            _loc3_ = int(param1.type);
            this.temp = ItemManager.getInstance().getItemTemplate(param1.id);
            this._itemNameTxt.text = this.temp.name;
            this._itemNumTxt.text = "";
            this._slot.setData(UrlManager.getItemImgUrl(this.temp.itemSmall));
         }
         this.setQualityBox(this.temp.quality);
         switch(_loc3_)
         {
            case CurrencyType.BELLY:
               this._valueTxt.x = 84;
               this.png_belly.visible = true;
               this.png_gold.visible = false;
               this._valueTxt.text = _loc2_.toString();
               break;
            case CurrencyType.FOOD:
               this._valueTxt.x = 84;
               this._valueTxt.text = Globalization.shiwu + "：" + _loc2_;
               break;
            case CurrencyType.GIFT_CASH:
               this._valueTxt.x = 84;
               this._valueTxt.text = Globalization.getString("prize.8") + "：" + _loc2_;
               break;
            case CurrencyType.REWARD_POINT:
               this._valueTxt.x = 84;
               this._valueTxt.text = Globalization.getString("prize.9") + "：" + _loc2_;
               break;
            case CurrencyType.SPECIAL:
               this._valueTxt.x = 55;
               this._valueTxt.text = "[" + ItemManager.getInstance().getItemTemplate(param1.needItemTemplate).name + "]X" + _loc2_;
               break;
            case CurrencyType.GOLD:
               this._valueTxt.x = 86;
               this.png_belly.visible = false;
               this.png_gold.visible = true;
               this._valueTxt.text = _loc2_.toString();
         }
         mouseChildren = true;
         buttonMode = true;
      }
      
      private function createUI() : void
      {
         var _loc1_:UISkin = UIManager.getUISkin("slot_bg");
         _loc1_.x = 7;
         _loc1_.y = 8;
         this._container.addChild(_loc1_);
         this.pos = new Sprite();
         this.pos.x = 7;
         this.pos.y = 8;
         this._container.addChild(this.pos);
         this._slot = new Icon();
         this._slot.x = 7;
         this._slot.y = 8;
         this._container.addChild(this._slot);
         var _loc2_:UISkin = UIManager.getUISkin("slot_mask");
         _loc2_.x = 7;
         _loc2_.y = 8;
         this._container.addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("split_line2");
         _loc3_.width = 95;
         _loc3_.x = 55;
         _loc3_.y = 27;
         this._container.addChild(_loc3_);
         this._itemNameTxt = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727],false);
         this._itemNameTxt.autoSize = "center";
         this._itemNameTxt.x = 56;
         this._itemNameTxt.y = 6;
         this._itemNameTxt.width = 88;
         this._container.addChild(this._itemNameTxt);
         this._itemNumTxt = new Label("",TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727],false);
         this._itemNumTxt.autoSize = "right";
         this._itemNumTxt.x = 7;
         this._itemNumTxt.y = 38;
         this._itemNumTxt.width = 48;
         this._container.addChild(this._itemNumTxt);
         this.png_belly = UIManager.getUISkin("belly");
         this.png_belly.x = 66;
         this.png_belly.y = 38;
         this.png_belly.visible = false;
         this._container.addChild(this.png_belly);
         this.png_gold = UIManager.getUISkin("gold");
         this.png_gold.x = 66;
         this.png_gold.y = 38;
         this.png_gold.visible = false;
         this._container.addChild(this.png_gold);
         this._valueTxt = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this._valueTxt.x = 86;
         this._valueTxt.y = 36;
         this._container.addChild(this._valueTxt);
      }
      
      private function setQualityBox(param1:int) : void
      {
         this._slot_front = Slot.getQualityBorder(param1);
         this._slot_front && this.pos.addChild(this._slot_front);
      }
      
      public function clearItems() : void
      {
         var _loc1_:Point = null;
         if(stage)
         {
            _loc1_ = this._container.globalToLocal(new Point(stage.mouseX,stage.mouseY));
            if(Boolean(this._slot) && Boolean(_loc1_.x <= this._slot.width) && _loc1_.y <= this._slot.height)
            {
               IconInfoMC.hide();
            }
         }
         mouseChildren = false;
         buttonMode = false;
         if(this._slot_front)
         {
            this._slot_front.dispose();
            this._slot_front.parent && this._slot_front.parent.removeChild(this._slot_front);
         }
      }
   }
}

