package digtreasuremodule.mvc.view.components
{
   import digtreasuremodule.mvc.view.utils.GL;
   import digtreasuremodule.mvc.view.utils.TextureName;
   import flash.events.Event;
   import flash.events.FocusEvent;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFieldType;
   import flash.text.TextFormat;
   import flash.text.TextFormatAlign;
   import game.data.MainData;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class BatchComp extends PopUpWindow
   {
      
      public static const NAME:String = "digtreasuremodule.mvc.view.components.BatchComp";
      
      public static const EVENT_BATCH_CONFIRM:String = "eventBatchConfirm";
      
      public static const BTN_CONFIRM:String = "BTN_CONFIRM";
      
      private var _remainderNoGoldDraw:int;
      
      private var _remainderGoldDraw:int;
      
      private var _max:int;
      
      private var _digGoldSpend:int;
      
      private var _goldSpend:int;
      
      private var _goldTimes:int;
      
      private var _input:TextField;
      
      private var _goldTip:Label;
      
      public function BatchComp(param1:int, param2:int, param3:int)
      {
         super(306,212);
         isLive = true;
         this._digGoldSpend = param3;
         this.updateData(param1,param2);
         setTitleImageData(UIManager.getUISkin(TextureName.TITLE_PROMPT).bitmapData,-10);
         var _loc4_:UISkin = addChild(UIManager.getUISkin(TextureName.PANE_BG_LIGHT)) as UISkin;
         _loc4_.x = 6;
         _loc4_.y = 30;
         _loc4_.setSize(292,136);
         var _loc5_:Label = addChild(new Label(Globalization.getString(GL.TIP_BATCH_DIG),TextFormatLib.format_0xFFED89_12px)) as Label;
         _loc5_.x = 22;
         _loc5_.y = 50;
         var _loc6_:UISkin = addChild(UIManager.getUISkin(TextureName.LINE2)) as UISkin;
         _loc6_.x = 14;
         _loc6_.y = 75;
         _loc6_.setSize(277,2);
         var _loc7_:Label = addChild(new Label(Globalization.getString(GL.BATCH_DIG),TextFormatLib.format_0xFFB932_14px)) as Label;
         var _loc8_:Label = addChild(new Label(Globalization.getString(GL.TIMES),TextFormatLib.format_0xFFB932_14px)) as Label;
         _loc7_.x = 70;
         _loc8_.x = 222;
         _loc7_.y = _loc8_.y = 90;
         var _loc9_:UISkin = addChild(UIManager.getUISkin(TextureName.TEXT_BG_11)) as UISkin;
         _loc9_.x = 135;
         _loc9_.y = 90;
         _loc9_.setSize(82,22);
         this._input = addChild(new TextField()) as TextField;
         this._input.text = String(this._max);
         this._input.width = 76;
         this._input.height = 18;
         this._input.x = 138;
         this._input.y = 92;
         this._input.type = TextFieldType.INPUT;
         this._input.restrict = "0-9";
         this._input.setTextFormat(TextFormatLib.format_0xFFFFFF_14px);
         var _loc10_:TextFormat = this._input.getTextFormat();
         _loc10_.align = TextFormatAlign.CENTER;
         this._input.setTextFormat(_loc10_);
         this._input.border = true;
         this._input.maxChars = 3;
         this._input.addEventListener(Event.CHANGE,this._changeNumHandler);
         this._input.addEventListener(KeyboardEvent.KEY_DOWN,this.stopEvent);
         this._input.addEventListener(KeyboardEvent.KEY_UP,this.stopEvent);
         if(this._goldTimes)
         {
            this._goldTip = addChild(new Label("",TextFormatLib.format_0xFFB932_12px)) as Label;
            this._goldTip.x = 14;
            this._goldTip.y = 120;
            this._goldTip.autoSize = TextFieldAutoSize.CENTER;
            this._goldTip.width = 277;
            this._setGoldTip(this._goldTimes);
         }
         var _loc11_:Button = addChild(new Button(Globalization.getString(GL.CONFIRM),null,80,UIManager.getMultiUISkin(TextureName.BTN_NORMAL))) as Button;
         _loc11_.x = 60;
         var _loc12_:Button = addChild(new Button(Globalization.getString(GL.CANCEL),null,80,UIManager.getMultiUISkin(TextureName.BTN_NORMAL))) as Button;
         _loc12_.x = 168;
         _loc11_.y = _loc12_.y = 170;
         _loc11_.name = BTN_CONFIRM;
         _loc11_.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
         _loc12_.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         if((param1.target as Button).name == BTN_CONFIRM)
         {
            dispatchEvent(new Event(EVENT_BATCH_CONFIRM));
         }
         close();
      }
      
      private function stopEvent(param1:KeyboardEvent) : void
      {
         param1.stopImmediatePropagation();
      }
      
      public function _numfocusOutHandler(param1:FocusEvent) : void
      {
      }
      
      private function _changeNumHandler(param1:Event) : void
      {
         var _loc2_:TextField = param1.target as TextField;
         var _loc3_:int = int(_loc2_.text);
         if(_loc3_ < 1)
         {
            _loc3_ = 1;
         }
         else if(_loc3_ > 100)
         {
            _loc3_ = 100;
         }
         if(_loc3_ > this._max)
         {
            _loc3_ = this._max;
         }
         _loc2_.text = String(_loc3_);
         this._setGoldTip(_loc3_ - this._remainderNoGoldDraw);
      }
      
      private function _setGoldTip(param1:int) : void
      {
         if(this._goldTip)
         {
            if(param1 > 0)
            {
               this._goldSpend = param1 * this._digGoldSpend;
               if(this._remainderNoGoldDraw)
               {
                  this._goldTip.htmlText = "(" + StringUtil.substitute(Globalization.getString(GL.TIP_BATCH_GOLD),param1) + " + " + StringUtil.substitute(Globalization.getString(GL.TIP_BATCH_FREE),this._remainderNoGoldDraw) + ")\n" + StringUtil.substitute(Globalization.getString(GL.TIP_BATCH_GOLD_NEED),this._goldSpend);
               }
               else
               {
                  this._goldTip.htmlText = "(" + StringUtil.substitute(Globalization.getString(GL.TIP_BATCH_GOLD),param1) + ")" + StringUtil.substitute(Globalization.getString(GL.TIP_BATCH_GOLD_NEED),this._goldSpend);
               }
            }
            else
            {
               this._goldSpend = 0;
               this._goldTip.htmlText = "";
            }
         }
      }
      
      public function updateData(param1:int, param2:int) : void
      {
         var _loc3_:TextFormat = null;
         this._remainderNoGoldDraw = param1;
         if(this._digGoldSpend)
         {
            this._remainderGoldDraw = param2;
            if(MainData.getInstance().userData.gold_num < this._digGoldSpend)
            {
               this._goldTimes = 0;
            }
            else if(this._remainderGoldDraw == -1)
            {
               this._goldTimes = MainData.getInstance().userData.gold_num / this._digGoldSpend;
               if(this._goldTimes + this._remainderNoGoldDraw > 100)
               {
                  this._goldTimes = 100 - this._remainderNoGoldDraw;
               }
            }
            else
            {
               this._goldTimes = this._remainderGoldDraw;
            }
            this._max = this._remainderNoGoldDraw + this._goldTimes;
         }
         else
         {
            this._max = this._remainderNoGoldDraw;
         }
         this._setGoldTip(this._goldTimes);
         if(this._input)
         {
            this._input.text = String(this._max);
            this._input.setTextFormat(TextFormatLib.format_0xFFFFFF_14px);
            _loc3_ = this._input.getTextFormat();
            _loc3_.align = TextFormatAlign.CENTER;
            this._input.setTextFormat(_loc3_);
         }
      }
      
      override public function dispose() : void
      {
         this._input.removeEventListener(Event.CHANGE,this._changeNumHandler);
         this._input.removeEventListener(KeyboardEvent.KEY_DOWN,this.stopEvent);
         this._input.removeEventListener(KeyboardEvent.KEY_UP,this.stopEvent);
         super.dispose();
      }
      
      public function get input() : TextField
      {
         return this._input;
      }
      
      public function get goldSpend() : int
      {
         return this._goldSpend;
      }
   }
}

