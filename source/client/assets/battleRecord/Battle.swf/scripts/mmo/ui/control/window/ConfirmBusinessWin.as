package mmo.ui.control.window
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.items.ItemManager;
   import game.manager.UIManager;
   import game.modules.store.configDatas.CurrencyType;
   import game.modules.store.configDatas.StoreItemInfo;
   import game.modules.store.configDatas.StoreManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.input.TextInput;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.IBaseSlotItem;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import mmo.ui.control.slot.SlotTemplete;
   import util.Globalization;
   
   public class ConfirmBusinessWin extends PopUpWindow
   {
      
      private var _slot:Slot;
      
      private var _itemNameTxt:Label;
      
      private var _moneyTxt:Label;
      
      private var _descTxt:Label;
      
      private var _staticBuyLabel:Label;
      
      private var _staticValueLabel:Label;
      
      private var _buyLabel:TextInput;
      
      private var _valueLabel:Label;
      
      private var _okBtn:Button;
      
      private var _cancelBtn:Button;
      
      private var _upBtn:Button;
      
      private var _downBtn:Button;
      
      private var _okFn:Function;
      
      private var _cancelFn:Function;
      
      private var canBuyMaxNum:int;
      
      private var value:int;
      
      private var _slotItem:IBaseSlotItem;
      
      private var _maxStack:int = -1;
      
      private var _valueTxt:Label;
      
      public function ConfirmBusinessWin(param1:IBaseSlotItem, param2:String, param3:Boolean, param4:Boolean = true, param5:Function = null, param6:Function = null)
      {
         var _loc10_:Label = null;
         var _loc11_:StoreItemInfo = null;
         super(230,260);
         title = param3 ? Globalization.getString("union.45") : Globalization.getString("bag.8");
         pane.x += 5;
         pane.y -= 10;
         this._okFn = param5;
         this._cancelFn = param6;
         this._slotItem = param1;
         var _loc7_:UISkin = UIManager.getUISkin("group_bg");
         _loc7_.setSize(214,188);
         _loc7_.y = 5;
         pane.addChild(_loc7_);
         _loc7_ = UIManager.getUISkin("text_bg");
         _loc7_.setSize(204,56);
         _loc7_.x = 10;
         _loc7_.y = 8;
         pane.addChild(_loc7_);
         _loc7_ = UIManager.getUISkin("text_bg");
         _loc7_.setSize(204,82);
         _loc7_.x = 10;
         _loc7_.y = 88;
         pane.addChild(_loc7_);
         this._slot = new Slot();
         this._slot.setItem(param1,false,false,false);
         this._slot.isShowGlowEffect = false;
         this._slot.x = 38;
         this._slot.y = 12;
         pane.addChild(this._slot);
         this._itemNameTxt = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727],false);
         this._itemNameTxt.x = 108;
         this._itemNameTxt.y = 15;
         pane.addChild(this._itemNameTxt);
         var _loc8_:UISkin = UIManager.getUISkin("belly");
         if(param3)
         {
            _loc11_ = StoreManager.getStoreItemInfoByStorePlace(param1.gid,SlotTemplete(param1).storeID);
            if(_loc11_.currencyType == CurrencyType.BELLY)
            {
               _loc8_ = UIManager.getUISkin("belly");
            }
            else if(_loc11_.currencyType == CurrencyType.GOLD)
            {
               _loc8_ = UIManager.getUISkin("gold");
            }
            else if(_loc11_.currencyType == CurrencyType.experience)
            {
               _loc8_ = UIManager.getUISkin("experence");
            }
         }
         _loc8_.x = 108;
         _loc8_.y = 40;
         pane.addChild(_loc8_);
         this._valueTxt = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this._valueTxt.x = 124;
         this._valueTxt.y = 40;
         pane.addChild(this._valueTxt);
         var _loc9_:String = "";
         if(param3)
         {
            _loc9_ = Globalization.getString("shop.5");
         }
         else
         {
            _loc9_ = Globalization.getString("shop.9");
         }
         this._descTxt = new Label("",TextFormatLib.format_0xFFFFFF_12px,[]);
         this._descTxt.autoSize = "center";
         this._descTxt.x = 6;
         this._descTxt.y = 68;
         this._descTxt.width = 206;
         pane.addChild(this._descTxt);
         this._descTxt.text = _loc9_;
         _loc10_ = new Label("",TextFormatLib.format_0xFF0000_12px,[]);
         _loc10_.autoSize = "center";
         _loc10_.x = 6;
         _loc10_.y = 92;
         _loc10_.width = 206;
         pane.addChild(_loc10_);
         _loc10_.text = param3 ? Globalization.getString("shop.10") : Globalization.getString("shop.11");
         this._staticBuyLabel = new Label(param3 ? Globalization.getString("union.45") : Globalization.getString("bag.8"),TextFormatLib.white_12px,[]);
         this._staticBuyLabel.x = 38;
         this._staticBuyLabel.y = 116;
         pane.addChild(this._staticBuyLabel);
         this._buyLabel = new TextInput("1",54,TextFormatLib.format_0xFFFFFF_12px);
         this._buyLabel.x = 71;
         this._buyLabel.y = 114;
         pane.addChild(this._buyLabel);
         this._buyLabel.enabled = param4;
         this._buyLabel.addEventListener(Event.CHANGE,this.changeBuyLabel_Handler);
         this._upBtn = new Button("",null,23,UIManager.getMultiUISkin("plus"));
         this._upBtn.x = 172;
         this._upBtn.y = 112;
         pane.addChild(this._upBtn);
         this._upBtn.enabled = param4;
         this._upBtn.addEventListener(MouseEvent.CLICK,this.addNum_Handler);
         this._downBtn = new Button("",null,23,UIManager.getMultiUISkin("minus"));
         this._downBtn.x = 138;
         this._downBtn.y = 112;
         pane.addChild(this._downBtn);
         this._downBtn.enabled = param4;
         this._downBtn.addEventListener(MouseEvent.CLICK,this.reduceNum_Handler);
         this._staticValueLabel = new Label(param3 ? Globalization.getString("Globalization.209") : Globalization.huode,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this._staticValueLabel.x = 38;
         this._staticValueLabel.y = 144;
         pane.addChild(this._staticValueLabel);
         _loc7_ = UIManager.getUISkin("pane_normal");
         _loc7_.setSize(122,22);
         _loc7_.x = 71;
         _loc7_.y = 142;
         pane.addChild(_loc7_);
         _loc8_ = _loc8_.clone();
         _loc8_.x = 76;
         _loc8_.y = 146;
         pane.addChild(_loc8_);
         this._valueLabel = new Label("",TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         this._valueLabel.autoSize = "center";
         this._valueLabel.x = 90;
         this._valueLabel.y = 146;
         this._valueLabel.width = 100;
         pane.addChild(this._valueLabel);
         this._okBtn = new Button(Globalization.queding,TextFormatLib.format_0xFFB932_12px,68,UIManager.getMultiUISkin("btn_topMenu"));
         this._okBtn.setTextOffset(0,-2);
         this._okBtn.x = 34;
         this._okBtn.y = 198;
         pane.addChild(this._okBtn);
         this._cancelBtn = new Button(Globalization.quxiao,TextFormatLib.format_0xFFB932_12px,68,UIManager.getMultiUISkin("btn_topMenu"));
         this._cancelBtn.setTextOffset(0,-2);
         this._cancelBtn.x = 124;
         this._cancelBtn.y = 198;
         pane.addChild(this._cancelBtn);
         this.value = param3 ? StoreManager.getStoreItemInfoByStorePlace(param1.gid,SlotTemplete(param1).storeID).cost : SlotItem(param1).item.sellNum;
         this._valueLabel.text = this.value.toString();
         this._valueTxt.text = this.value.toString();
         this._itemNameTxt.text = param3 ? ItemManager.getInstance().getItemTemplate(String(SlotTemplete(param1).tempID)).name : SlotItem(param1).item.name;
         this._okBtn.addEventListener(MouseEvent.CLICK,this.doOk);
         this._cancelBtn.addEventListener(MouseEvent.CLICK,this.doCancel);
         this.setMaxStack(-1,param1.num);
      }
      
      public function setMaxStack(param1:int, param2:int) : void
      {
         this.canBuyMaxNum = param2;
         this._maxStack = param1;
         this._upBtn.enabled = this.canBuyMaxNum != 1;
         this._downBtn.enabled = this.canBuyMaxNum != 1;
      }
      
      private function changeBuyLabel_Handler(param1:Event) : void
      {
         var _loc2_:int = int(this._buyLabel.text);
         if(_loc2_ <= 0)
         {
            _loc2_ = 1;
         }
         if(!this._maxStack && !this.canBuyMaxNum)
         {
            this._buyLabel.text = _loc2_.toString();
            return;
         }
         if(_loc2_ > this.canBuyMaxNum)
         {
            this._buyLabel.text = this.canBuyMaxNum.toString();
         }
         else
         {
            this._buyLabel.text = _loc2_.toString();
         }
         this._valueLabel.text = (this.value * int(this._buyLabel.text)).toString();
      }
      
      private function addNum_Handler(param1:MouseEvent) : void
      {
         var _loc2_:int = int(this._buyLabel.text) + 1;
         if(!this._maxStack && !this.canBuyMaxNum)
         {
            this._buyLabel.text = _loc2_.toString();
            return;
         }
         if(_loc2_ > this.canBuyMaxNum)
         {
            this._buyLabel.text = this.canBuyMaxNum.toString();
         }
         else
         {
            this._buyLabel.text = _loc2_.toString();
         }
         this._valueLabel.text = (this.value * int(this._buyLabel.text)).toString();
      }
      
      private function reduceNum_Handler(param1:MouseEvent) : void
      {
         var _loc2_:int = int(this._buyLabel.text) - 1;
         if(_loc2_ > 0)
         {
            this._buyLabel.text = _loc2_.toString();
         }
         this._valueLabel.text = (this.value * int(this._buyLabel.text)).toString();
      }
      
      override protected function onExitBtnClick(param1:Event) : void
      {
         this.doCancel(null);
      }
      
      private function doCancel(param1:MouseEvent) : void
      {
         this._cancelFn && this._cancelFn();
         close();
      }
      
      private function doOk(param1:MouseEvent) : void
      {
         this._okFn && this._okFn(this._slotItem,this._buyLabel ? uint(this._buyLabel.text) : 1);
         close();
      }
   }
}

