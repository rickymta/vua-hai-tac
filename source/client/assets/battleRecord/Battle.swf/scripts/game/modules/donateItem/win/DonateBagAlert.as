package game.modules.donateItem.win
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.items.framework.templates.Template_BaseItem;
   import game.items.framework.templates.Template_DirectUse;
   import game.items.framework.templates.Template_Equipment;
   import game.items.framework.templates.Template_Fish;
   import game.items.framework.templates.Template_Mounts;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.input.TextInput;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.IBaseSlotItem;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class DonateBagAlert extends PopUpWindow
   {
      
      private var _slot:Slot;
      
      private var _itemNameTxt:Label;
      
      private var _moneyTxt:Label;
      
      private var _descTxt:Label;
      
      private var _staticBuyLabel:Label;
      
      private var _staticValueLabel:Label;
      
      private var _buyLabel:TextInput;
      
      private var _okBtn:Button;
      
      private var _cancelBtn:Button;
      
      private var _upBtn:Button;
      
      private var _downBtn:Button;
      
      private var _maxBtn:Button;
      
      private var _okFn:Function;
      
      private var _cancelFn:Function;
      
      private var _canBuyMaxNum:int;
      
      private var _value:int;
      
      private var _slotItem:IBaseSlotItem;
      
      private var _maxStack:int = -1;
      
      private var _valueTxt:Label;
      
      public function DonateBagAlert(param1:IBaseSlotItem, param2:String, param3:int, param4:Boolean = true, param5:Function = null, param6:Function = null, param7:int = 0)
      {
         super(250,225,UIManager.getUISkin("win_bg"));
         setTitleImageData(UIManager.getUISkin("seltNunTitle").bitmapData);
         pane.x += 5;
         pane.y -= 10;
         this._okFn = param5;
         this._cancelFn = param6;
         this._slotItem = param1;
         var _loc8_:UISkin = UIManager.getUISkin("group_bg");
         _loc8_.setSize(234,174);
         _loc8_.y = 5;
         pane.addChild(_loc8_);
         _loc8_ = UIManager.getUISkin("black_bg3");
         _loc8_.setSize(225,70);
         _loc8_.x = 4;
         _loc8_.y = 8;
         pane.addChild(_loc8_);
         this._slot = new Slot();
         this._slot.setItem(param1,false,false,false);
         this._slot.isShowGlowEffect = false;
         this._slot.x = 18;
         this._slot.y = 20;
         pane.addChild(this._slot);
         this._itemNameTxt = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727],false);
         this._itemNameTxt.x = 120;
         this._itemNameTxt.y = 20;
         pane.addChild(this._itemNameTxt);
         var _loc9_:UISkin = UIManager.getUISkin("line2");
         _loc9_.width = 144;
         _loc9_.x = 80;
         _loc9_.y = 43;
         pane.addChild(_loc9_);
         var _loc10_:String = "";
         switch(param7)
         {
            case 0:
               _loc10_ = Globalization.getString("Gl.70");
               break;
            default:
               _loc10_ = Globalization.getString("Gl.70");
         }
         var _loc11_:Label = new Label(_loc10_,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc11_.x = 98;
         _loc11_.y = 48;
         pane.addChild(_loc11_);
         this._valueTxt = new Label("",TextFormatLib.format_0xfff5ce_12px,[FilterLib.glow_0x272727]);
         this._valueTxt.x = 145;
         this._valueTxt.y = 48;
         pane.addChild(this._valueTxt);
         this._descTxt = new Label(Globalization.getString("devilFruit.15"),TextFormatLib.format_0xFFB932_14px,[FilterLib.glow_0x272727]);
         this._descTxt.autoSize = "center";
         this._descTxt.x = 6;
         this._descTxt.y = 83;
         this._descTxt.width = 206;
         pane.addChild(this._descTxt);
         this._buyLabel = new TextInput("1",54,TextFormatLib.format_0xFFFFFF_12px);
         this._buyLabel.x = 20;
         this._buyLabel.y = 114;
         pane.addChild(this._buyLabel);
         this._buyLabel.enabled = param4;
         this._buyLabel.addEventListener(Event.CHANGE,this.changeBuyLabel_Handler);
         this._upBtn = new Button("",null,23,UIManager.getMultiUISkin("plus"));
         this._upBtn.x = 112;
         this._upBtn.y = 114;
         pane.addChild(this._upBtn);
         this._upBtn.enabled = param4;
         this._upBtn.addEventListener(MouseEvent.CLICK,this.addNum_Handler);
         this._downBtn = new Button("",null,23,UIManager.getMultiUISkin("minus"));
         this._downBtn.x = 78;
         this._downBtn.y = 114;
         pane.addChild(this._downBtn);
         this._downBtn.enabled = param4;
         this._downBtn.addEventListener(MouseEvent.CLICK,this.reduceNum_Handler);
         this._maxBtn = new Button(Globalization.getString("devilFruit.16"),null,60,UIManager.getMultiUISkin("btn_topMenu"));
         this._maxBtn.setTextOffset(0,-2);
         this._maxBtn.x = 150;
         this._maxBtn.y = 114;
         pane.addChild(this._maxBtn);
         this._maxBtn.addEventListener(MouseEvent.CLICK,this.maxClick);
         this._okBtn = new Button(Globalization.queding,TextFormatLib.format_0xFFB932_12px,68,UIManager.getMultiUISkin("btn_normal"));
         this._okBtn.x = 34;
         this._okBtn.y = 140;
         pane.addChild(this._okBtn);
         this._cancelBtn = new Button(Globalization.quxiao,TextFormatLib.format_0xFFB932_12px,68,UIManager.getMultiUISkin("btn_normal"));
         this._cancelBtn.x = 124;
         this._cancelBtn.y = 140;
         pane.addChild(this._cancelBtn);
         if(SlotItem(param1).item.template is Template_Fish)
         {
            this._value = Template_Fish(SlotItem(param1).item.template).allblueDonateScore;
         }
         else if(SlotItem(param1).item.template is Template_Equipment)
         {
            this._value = Template_Equipment(SlotItem(param1).item.template).allblueDonateScore;
         }
         else if(SlotItem(param1).item.template is Template_BaseItem)
         {
            this._value = Template_BaseItem(SlotItem(param1).item.template).allblueDonateScore;
         }
         else if(SlotItem(param1).item.template is Template_Mounts)
         {
            this._value = Template_Mounts(SlotItem(param1).item.template).allblueDonateScore;
         }
         else if(SlotItem(param1).item.template is Template_DirectUse)
         {
            this._value = Template_DirectUse(SlotItem(param1).item.template).allblueDonateScore;
         }
         this._valueTxt.text = this._value.toString();
         this._itemNameTxt.text = SlotItem(param1).item.name;
         this._okBtn.addEventListener(MouseEvent.CLICK,this.doOk);
         this._cancelBtn.addEventListener(MouseEvent.CLICK,this.doCancel);
         var _loc12_:int = param1.num >= param3 ? param3 : param1.num;
         this.setMaxStack(-1,_loc12_);
         this._buyLabel.text = _loc12_.toString();
      }
      
      private function maxClick(param1:MouseEvent) : void
      {
         this._buyLabel.text = this._canBuyMaxNum.toString();
      }
      
      public function setMaxStack(param1:int, param2:int) : void
      {
         this._canBuyMaxNum = param2;
         this._maxStack = param1;
         this._upBtn.enabled = this._canBuyMaxNum != 1;
         this._downBtn.enabled = this._canBuyMaxNum != 1;
      }
      
      private function changeBuyLabel_Handler(param1:Event) : void
      {
         var _loc2_:int = int(this._buyLabel.text);
         if(_loc2_ <= 0)
         {
            _loc2_ = 1;
         }
         if(!this._maxStack && !this._canBuyMaxNum)
         {
            this._buyLabel.text = _loc2_.toString();
            return;
         }
         if(_loc2_ > this._canBuyMaxNum)
         {
            this._buyLabel.text = this._canBuyMaxNum.toString();
         }
         else
         {
            this._buyLabel.text = _loc2_.toString();
         }
      }
      
      private function addNum_Handler(param1:MouseEvent) : void
      {
         var _loc2_:int = int(this._buyLabel.text) + 1;
         if(!this._maxStack && !this._canBuyMaxNum)
         {
            this._buyLabel.text = _loc2_.toString();
            return;
         }
         if(_loc2_ > this._canBuyMaxNum)
         {
            this._buyLabel.text = this._canBuyMaxNum.toString();
         }
         else
         {
            this._buyLabel.text = _loc2_.toString();
         }
      }
      
      private function reduceNum_Handler(param1:MouseEvent) : void
      {
         var _loc2_:int = int(this._buyLabel.text) - 1;
         if(_loc2_ > 0)
         {
            this._buyLabel.text = _loc2_.toString();
         }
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

