package discountpromotionsmodule.mvc.view.components
{
   import discountpromotionsmodule.mvc.model.vo.GoodVO;
   import discountpromotionsmodule.mvc.view.utils.GL;
   import discountpromotionsmodule.mvc.view.utils.Texture;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   import game.items.ItemQualityInfo;
   import game.manager.UIManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ButtonModel;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.input.TextInput;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class SendComp extends PopUpWindow
   {
      
      public static const NAME:String = "discountpromotionsmodule.mvc.view.components.SendComp";
      
      public static const EVENT_CONFIRM:String = "eventConfirmSendComp";
      
      private var _slot:Slot;
      
      private var _goodName:Label;
      
      private var _point:Label;
      
      private var _canBuy:Label;
      
      private var _numInput:TextInput;
      
      private var _reduceBtn:ImgButton;
      
      private var _addBtn:ImgButton;
      
      private var _costLableValue:Label;
      
      private var _okBtn:Button;
      
      private var _cancelBtn:Button;
      
      private var _data:GoodVO;
      
      private var _max:int;
      
      public function SendComp()
      {
         super(280,265);
         this.isLive = true;
         this.title = GL.BUY_TITLE;
         var _loc1_:UISkin = pane.addChild(UIManager.getUISkin(Texture.GROUP_BG)) as UISkin;
         _loc1_.x = 6;
         _loc1_.setSize(258,184);
         this._slot = pane.addChild(new Slot()) as Slot;
         this._slot.x = 30;
         this._slot.y = 12;
         this._goodName = pane.addChild(new Label("",TextFormatLib.format_verdana_0xffed89_12px)) as Label;
         this._goodName.x = 90;
         this._goodName.y = 14;
         this._point = pane.addChild(new Label("",TextFormatLib.format_verdana_0xffed89_12px)) as Label;
         this._point.x = 90;
         this._point.y = 34;
         var _loc2_:UISkin = pane.addChild(UIManager.getUISkin(Texture.TEXT_BG_2)) as UISkin;
         _loc2_.x = 11;
         _loc2_.y = 65;
         _loc2_.setSize(245,108);
         this._canBuy = pane.addChild(new Label("",TextFormatLib.format_0x00FF00_14px)) as Label;
         this._canBuy.x = 40;
         this._canBuy.y = 68;
         var _loc3_:Label = pane.addChild(new Label(GL.INPUT_BUY_NUM,TextFormatLib.format_0xFFFFFF_14px)) as Label;
         _loc3_.x = 40;
         _loc3_.y = 88;
         this._numInput = pane.addChild(new TextInput("",100)) as TextInput;
         this._numInput.x = 40;
         this._numInput.y = 114;
         this._numInput.restrict = "0-9";
         this._numInput.addEventListener(Event.CHANGE,this.onChangeText);
         this._reduceBtn = pane.addChild(new ImgButton(UIManager.getMultiUISkin(Texture.MINUS))) as ImgButton;
         this._reduceBtn.x = 150;
         this._reduceBtn.y = 114;
         this._addBtn = pane.addChild(new ImgButton(UIManager.getMultiUISkin(Texture.PLUS))) as ImgButton;
         this._addBtn.x = 180;
         this._addBtn.y = 114;
         var _loc4_:UISkin = pane.addChild(UIManager.getUISkin(Texture.KEY_VALUE_BG)) as UISkin;
         _loc4_.width = 210;
         _loc4_.x = 40;
         _loc4_.y = 142;
         var _loc5_:Label = pane.addChild(new Label(GL.SPEN_GOLD,TextFormatLib.format_0xffb932_12px)) as Label;
         _loc5_.x = 40;
         _loc5_.y = 142;
         _loc5_.width = 88;
         _loc5_.autoSize = TextFieldAutoSize.CENTER;
         this._costLableValue = pane.addChild(new Label("",TextFormatLib.format_verdana_0xffed89_12px)) as Label;
         this._costLableValue.x = 130;
         this._costLableValue.y = 142;
         this._costLableValue.width = 100;
         this._costLableValue.autoSize = TextFieldAutoSize.CENTER;
         this._okBtn = pane.addChild(new Button(Globalization.queding,null,78)) as Button;
         this._okBtn.x = 48;
         this._okBtn.y = 190;
         this._cancelBtn = pane.addChild(new Button(Globalization.quxiao,null,78)) as Button;
         this._cancelBtn.x = 156;
         this._cancelBtn.y = 190;
         pane.addEventListener(MouseEvent.CLICK,this.onClickPanelHandler);
      }
      
      private function onChangeText(param1:Event) : void
      {
         this.updateCost(int(this._numInput.text));
      }
      
      private function onClickPanelHandler(param1:MouseEvent) : void
      {
         var _loc2_:ButtonModel = param1.target as ButtonModel;
         if(_loc2_ == null)
         {
            return;
         }
         switch(_loc2_)
         {
            case this._addBtn:
               this.updateCost(int(this._numInput.text) + 1);
               break;
            case this._reduceBtn:
               this.updateCost(int(this._numInput.text) - 1);
               break;
            case this._okBtn:
               dispatchEvent(new Event(EVENT_CONFIRM));
               break;
            case this._cancelBtn:
               this.close();
         }
      }
      
      private function updateCost(param1:int = 1) : void
      {
         if(param1 <= 0)
         {
            this._numInput.text = String(1);
         }
         else if(param1 >= this._max)
         {
            this._numInput.text = String(this._max);
         }
         else
         {
            this._numInput.text = String(param1);
         }
         var _loc2_:int = int(this._numInput.text);
         if(this._max == 1)
         {
            this._addBtn.enabled = false;
            this._reduceBtn.enabled = false;
         }
         else
         {
            if(_loc2_ < this._max)
            {
               this._addBtn.enabled = true;
            }
            else
            {
               this._addBtn.enabled = false;
            }
            if(_loc2_ > 1)
            {
               this._reduceBtn.enabled = true;
            }
            else
            {
               this._reduceBtn.enabled = false;
            }
         }
         this._costLableValue.text = String(_loc2_ * int(this._data.cost));
      }
      
      public function updateData(param1:GoodVO, param2:String) : void
      {
         this._data = param1;
         this._max = param1.canBuy;
         var _loc3_:SlotTemplete = new SlotTemplete();
         _loc3_.tempID = param1.IItem.id;
         this._slot.setItem(_loc3_,false,false,false,false);
         this._goodName.htmlText = "<font color=\'" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(param1.IItem.quality)) + "\'>[" + param1.IItem.name + "]</font>";
         this._point.htmlText = GL.NOW_GOLD + ": " + param2;
         this._canBuy.htmlText = StringUtil.substitute(GL.CAN_BUY_NUM,this._max);
         this.updateCost();
      }
      
      public function get numInput() : TextInput
      {
         return this._numInput;
      }
      
      public function get costLableValue() : Label
      {
         return this._costLableValue;
      }
      
      public function get data() : GoodVO
      {
         return this._data;
      }
   }
}

