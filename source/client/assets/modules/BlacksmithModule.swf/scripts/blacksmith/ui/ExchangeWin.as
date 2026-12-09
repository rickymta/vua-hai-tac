package blacksmith.ui
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.items.ItemManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.input.TextInput;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.IBaseSlotItem;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class ExchangeWin extends PopUpWindow
   {
      
      private var _slot:Slot;
      
      private var _itemNameTxt:Label;
      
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
      
      private var _maxChangeNum:int;
      
      private var _perNeedNum:int;
      
      private var _slotItem:IBaseSlotItem;
      
      private var _valueName:Label;
      
      private var _exchangeID:int;
      
      private var _curHasValue:Label;
      
      private var _curHasValueName:Label;
      
      private var _perNum:int = 1;
      
      public function ExchangeWin(param1:IBaseSlotItem, param2:int, param3:int, param4:int, param5:int, param6:int, param7:Function = null, param8:Function = null)
      {
         super(252,290);
         pane.x += 5;
         pane.y -= 4;
         this._okFn = param7;
         this._cancelFn = param8;
         this._slotItem = param1;
         this._perNum = param3;
         this._maxChangeNum = Math.floor(param5 / param4) * this._perNum;
         this._exchangeID = param6;
         var _loc9_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc9_.setSize(234,220);
         pane.addChild(_loc9_);
         _loc9_ = UIManager.getUISkin("train_bg");
         _loc9_.setSize(208,72);
         _loc9_.x = 12;
         _loc9_.y = 10;
         pane.addChild(_loc9_);
         this._slot = new Slot();
         this._slot.setItem(param1,false,false,false);
         this._slot.isShowGlowEffect = false;
         this._slot.x = 50;
         this._slot.y = 20;
         pane.addChild(this._slot);
         this._itemNameTxt = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727],false);
         this._itemNameTxt.x = 108;
         this._itemNameTxt.y = 30;
         pane.addChild(this._itemNameTxt);
         var _loc10_:Label = new Label("",TextFormatLib.format_0xFF0000_12px,[]);
         _loc10_.autoSize = "center";
         _loc10_.x = 6;
         _loc10_.y = 84;
         _loc10_.width = 206;
         pane.addChild(_loc10_);
         _loc10_.text = Globalization.getString("equipUpgrade.14");
         this._staticBuyLabel = new Label(Globalization.getString("equipmentExchange.5"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this._staticBuyLabel.x = 38;
         this._staticBuyLabel.y = 110;
         pane.addChild(this._staticBuyLabel);
         this._buyLabel = new TextInput(this._maxChangeNum.toString(),92,TextFormatLib.format_0xFFFFFF_12px);
         this._buyLabel.x = 71;
         this._buyLabel.y = 108;
         pane.addChild(this._buyLabel);
         if(this._maxChangeNum == 0)
         {
            this._buyLabel.text = param3.toString();
         }
         this._buyLabel.enabled = param3 == 1;
         this._buyLabel.addEventListener(Event.CHANGE,this.changeBuyLabel_Handler);
         this._upBtn = new Button("",null,23,UIManager.getMultiUISkin("plus"));
         this._upBtn.x = 200;
         this._upBtn.y = 106;
         pane.addChild(this._upBtn);
         this._upBtn.addEventListener(MouseEvent.CLICK,this.addNum_Handler);
         this._downBtn = new Button("",null,23,UIManager.getMultiUISkin("minus"));
         this._downBtn.x = 172;
         this._downBtn.y = 106;
         pane.addChild(this._downBtn);
         this._downBtn.addEventListener(MouseEvent.CLICK,this.reduceNum_Handler);
         this._upBtn.enabled = this._maxChangeNum > 0;
         this._downBtn.enabled = this._maxChangeNum > 0;
         this._staticValueLabel = new Label(Globalization.getString("equipUpgrade.15"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this._staticValueLabel.x = 38;
         this._staticValueLabel.y = 142;
         pane.addChild(this._staticValueLabel);
         _loc9_ = UIManager.getUISkin("pane_normal");
         _loc9_.setSize(92,22);
         _loc9_.x = 71;
         _loc9_.y = 140;
         pane.addChild(_loc9_);
         this._valueLabel = new Label("",TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         this._valueLabel.autoSize = "center";
         this._valueLabel.x = 71;
         this._valueLabel.y = 142;
         this._valueLabel.width = 92;
         pane.addChild(this._valueLabel);
         var _loc11_:MaterialSlot = new MaterialSlot();
         _loc11_.x = 172;
         _loc11_.y = 136;
         pane.addChild(_loc11_);
         var _loc12_:Label = new Label(param3.toString(),TextFormatLib.format_0xFFFFFF_12px);
         _loc12_.autoSize = "right";
         _loc12_.x = 54;
         _loc12_.y = 82;
         _loc12_.width = 50;
         _loc12_.mouseEnabled = false;
         addChild(_loc12_);
         var _loc13_:UISkin = UIManager.getUISkin("slot_mask");
         _loc13_.x = 180;
         _loc13_.y = 167;
         _loc13_.setSize(32,31);
         pane.parent.addChild(_loc13_);
         this._curHasValue = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this._curHasValue.x = 52;
         this._curHasValue.y = 182;
         pane.addChild(this._curHasValue);
         var _loc14_:MaterialSlot = new MaterialSlot();
         _loc14_.x = 164;
         _loc14_.y = 180;
         pane.addChild(_loc14_);
         var _loc15_:UISkin = UIManager.getUISkin("slot_mask");
         _loc15_.x = 176;
         _loc15_.y = 211;
         _loc15_.setSize(32,31);
         pane.parent.addChild(_loc15_);
         this._okBtn = new Button(Globalization.queding,TextFormatLib.format_0xFFB932_12px,68,UIManager.getMultiUISkin("btn_topMenu"));
         this._okBtn.setTextOffset(0,-2);
         this._okBtn.x = 34;
         this._okBtn.y = 223;
         pane.addChild(this._okBtn);
         this._cancelBtn = new Button(Globalization.quxiao,TextFormatLib.format_0xFFB932_12px,68,UIManager.getMultiUISkin("btn_topMenu"));
         this._cancelBtn.setTextOffset(0,-2);
         this._cancelBtn.x = 124;
         this._cancelBtn.y = 223;
         pane.addChild(this._cancelBtn);
         this._perNeedNum = param4;
         if(this._maxChangeNum == 0)
         {
            this._valueLabel.text = this._perNeedNum.toString();
         }
         else
         {
            this._valueLabel.text = (this._maxChangeNum * this._perNeedNum / param3).toString();
         }
         var _loc16_:SlotTemplete = new SlotTemplete();
         _loc16_.tempID = param2;
         _loc11_.setItem(_loc16_,false,false,false,false);
         _loc14_.setItem(_loc16_,false,false,false,false);
         this._itemNameTxt.text = ItemManager.getInstance().getItemTemplate(String(SlotTemplete(param1).tempID)).name;
         this._curHasValue.text = StringUtil.substitute(Globalization.getString("equipUpgrade.22"),param5);
         _loc14_.x = this._curHasValue.x + this._curHasValue.textWidth + 10;
         _loc15_.x = _loc14_.x + 8;
         this._okBtn.addEventListener(MouseEvent.CLICK,this.doOk);
         this._cancelBtn.addEventListener(MouseEvent.CLICK,this.doCancel);
      }
      
      private function changeBuyLabel_Handler(param1:Event) : void
      {
         var _loc2_:int = int(this._buyLabel.text);
         if(_loc2_ <= 0)
         {
            _loc2_ = 1;
         }
         if(_loc2_ > this._maxChangeNum)
         {
            this._buyLabel.text = this._maxChangeNum.toString();
         }
         else
         {
            this._buyLabel.text = _loc2_.toString();
         }
         this._valueLabel.text = (this._perNeedNum * Math.floor(int(this._buyLabel.text) / this._perNum)).toString();
      }
      
      private function addNum_Handler(param1:MouseEvent) : void
      {
         var _loc2_:int = int(this._buyLabel.text) + this._perNum;
         if(!this._maxChangeNum)
         {
            this._buyLabel.text = _loc2_.toString();
            return;
         }
         if(_loc2_ > this._maxChangeNum)
         {
            this._buyLabel.text = this._maxChangeNum.toString();
         }
         else
         {
            this._buyLabel.text = _loc2_.toString();
         }
         this._valueLabel.text = (this._perNeedNum * Math.floor(int(this._buyLabel.text) / this._perNum)).toString();
      }
      
      private function reduceNum_Handler(param1:MouseEvent) : void
      {
         var _loc2_:int = int(this._buyLabel.text) - this._perNum;
         if(_loc2_ > 0)
         {
            this._buyLabel.text = _loc2_.toString();
         }
         this._valueLabel.text = (this._perNeedNum * Math.floor(int(this._buyLabel.text) / this._perNum)).toString();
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
         var _loc2_:int = 0;
         if(this._maxChangeNum < int(this._buyLabel.text))
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("equipUpgrade.21"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
         else if(int(this._buyLabel.text) > 0)
         {
            _loc2_ = int(this._buyLabel.text) / this._perNum;
            this._okFn && this._okFn(this._exchangeID,this._buyLabel ? _loc2_ : 1);
            close();
         }
      }
   }
}

import flash.events.MouseEvent;
import mmo.ui.control.slot.IBaseSlotItem;
import mmo.ui.control.slot.Slot;

class MaterialSlot extends Slot
{
   
   public function MaterialSlot()
   {
      super();
      _maskSp && _maskSp.parent && _maskSp.parent.removeChild(_maskSp);
   }
   
   override protected function roll_Handler(param1:MouseEvent) : void
   {
      super.roll_Handler(param1);
      overbg.parent && overbg.parent.removeChild(overbg);
   }
   
   override public function setItem(param1:IBaseSlotItem, param2:Boolean = true, param3:Boolean = true, param4:Boolean = true, param5:Boolean = true) : void
   {
      super.setItem(param1,false,false,false,false);
      setSize(28,28);
   }
}
