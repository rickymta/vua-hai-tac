package luckylotterymodule.mvc.view.components
{
   import flash.events.FocusEvent;
   import flash.events.KeyboardEvent;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFieldType;
   import flash.text.TextFormat;
   import flash.text.TextFormatAlign;
   import game.manager.UIManager;
   import luckylotterymodule.mvc.view.utils.GL;
   import luckylotterymodule.mvc.view.utils.Texture;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.TextStyle;
   
   public class BatchComp extends PopUpWindow
   {
      
      public static const NAME:String = "luckylotterymodule.mvc.view.components.BatchComp";
      
      public static const BTN_OPTION_BATCH_COMP:String = "btnOptionBatchComp";
      
      public static const BTN_CONFIRM_BATCH_COMP:String = "btnConfirmBatchComp";
      
      public static const BTN_CANCEL_BATCH_COMP:String = "btnCancelBatchComp";
      
      private var _optionBTNS:Vector.<Button>;
      
      private var _input:TextField;
      
      private var _singleGold:int;
      
      private var _goldSpend:int;
      
      private var _goldTip:Label;
      
      private var _freeRemainingTimes:int;
      
      private var _goldRemainingTimes:int;
      
      private var _batch:Vector.<int>;
      
      public function BatchComp(param1:Vector.<int>, param2:int, param3:int, param4:int)
      {
         super(306,212);
         isLive = true;
         title = GL.TITLE_BATCH;
         this._batch = param1;
         this._singleGold = param2;
         this._freeRemainingTimes = param3;
         this._goldRemainingTimes = param4;
         var _loc5_:UISkin = addChild(UIManager.getUISkin(Texture.PANE_BG_LIGHT)) as UISkin;
         _loc5_.x = 6;
         _loc5_.y = 30;
         _loc5_.setSize(292,136);
         var _loc6_:UISkin = addChild(UIManager.getUISkin(Texture.TRAIN_BG)) as UISkin;
         _loc6_.x = 16;
         _loc6_.y = 40;
         _loc6_.setSize(272,64);
         var _loc7_:int = int(param1.length);
         this._optionBTNS = new Vector.<Button>(_loc7_,true);
         var _loc8_:int = 0;
         while(_loc8_ < _loc7_)
         {
            this._optionBTNS[_loc8_] = addChild(new Button(String(param1[_loc8_]),null,52,UIManager.getMultiUISkin(Texture.OPTION + _loc8_))) as Button;
            this._optionBTNS[_loc8_].x = 30 + 62 * _loc8_;
            this._optionBTNS[_loc8_].y = 46;
            this._optionBTNS[_loc8_].name = BTN_OPTION_BATCH_COMP + TextStyle.CHAR_UNDERLINE + param1[_loc8_];
            _loc8_++;
         }
         var _loc9_:Label = addChild(new Label(GL.BATCH_LUCKY,TextFormatLib.format_0xFFB932_14px)) as Label;
         var _loc10_:Label = addChild(new Label(GL.TIMES,TextFormatLib.format_0xFFB932_14px)) as Label;
         _loc9_.x = 60;
         _loc10_.x = 212;
         _loc9_.y = _loc10_.y = 110;
         var _loc11_:UISkin = addChild(UIManager.getUISkin(Texture.TEXT_BG_11)) as UISkin;
         _loc11_.x = 128;
         _loc11_.y = 110;
         _loc11_.setSize(82,22);
         this._input = addChild(new TextField()) as TextField;
         this._input.x = 128;
         this._input.y = 111;
         this._input.width = 76;
         this._input.height = 18;
         this._input.type = TextFieldType.INPUT;
         this._input.restrict = "0-9";
         var _loc12_:TextFormat = new TextFormat("Verdana",14,16777215);
         _loc12_.align = TextFormatAlign.CENTER;
         this._input.defaultTextFormat = _loc12_;
         this._input.border = true;
         this._input.maxChars = 3;
         this._input.text = String(this._batch[0]);
         this._input.addEventListener(FocusEvent.FOCUS_OUT,this._numfocusOutHandler);
         this._input.addEventListener(KeyboardEvent.KEY_DOWN,this.stopEvent);
         this._input.addEventListener(KeyboardEvent.KEY_UP,this.stopEvent);
         this._goldTip = addChild(new Label("",TextFormatLib.format_0xFFB932_12px)) as Label;
         this._goldTip.x = 14;
         this._goldTip.y = 136;
         this._goldTip.autoSize = TextFieldAutoSize.CENTER;
         this._goldTip.width = 277;
         var _loc13_:Button = addChild(new Button(GL.CONFIRM,null,80)) as Button;
         _loc13_.x = 60;
         var _loc14_:Button = addChild(new Button(GL.CANCEL,null,80)) as Button;
         _loc14_.x = 168;
         _loc13_.y = _loc14_.y = 170;
         _loc13_.name = BTN_CONFIRM_BATCH_COMP;
         _loc14_.name = BTN_CANCEL_BATCH_COMP;
      }
      
      private function stopEvent(param1:KeyboardEvent) : void
      {
         param1.stopImmediatePropagation();
      }
      
      public function _numfocusOutHandler(param1:FocusEvent) : void
      {
         this._checkInput();
      }
      
      private function _checkInput() : void
      {
         var _loc1_:int = int(this._input.text);
         var _loc2_:int = this._batch[this._batch.length - 1];
         var _loc3_:int = this._freeRemainingTimes + this._goldRemainingTimes;
         if(_loc2_ > _loc3_)
         {
            _loc2_ = _loc3_;
         }
         if(_loc1_ < 1)
         {
            _loc1_ = 1;
         }
         else if(_loc1_ > _loc2_)
         {
            _loc1_ = _loc2_;
         }
         this._input.text = String(_loc1_);
         var _loc4_:int = _loc1_ - this._freeRemainingTimes;
         if(_loc4_ > 0)
         {
            this._goldSpend = this._singleGold * _loc4_;
            this._goldTip.htmlText = StringUtil.substitute(GL.TIP_BATCH_GOLD,_loc4_,this._goldSpend);
            this._goldTip.visible = true;
         }
         else
         {
            this._goldSpend = 0;
            this._goldTip.visible = false;
         }
      }
      
      public function update(param1:Button = null, param2:String = null) : void
      {
         var _loc3_:* = int(this._optionBTNS.length - 1);
         while(_loc3_ > -1)
         {
            if(Boolean(param1) && param1 == this._optionBTNS[_loc3_])
            {
               this._optionBTNS[_loc3_].enabled = false;
               this._optionBTNS[_loc3_].filters = [];
               this._optionBTNS[_loc3_].goState(2);
            }
            else
            {
               this._optionBTNS[_loc3_].enabled = true;
               this._optionBTNS[_loc3_].goState(0);
            }
            _loc3_--;
         }
         if(param2)
         {
            this._input.text = param2;
            this._checkInput();
         }
      }
      
      override public function show(param1:Object) : void
      {
         this._checkInput();
      }
      
      override public function dispose() : void
      {
         this._input.removeEventListener(FocusEvent.FOCUS_OUT,this._numfocusOutHandler);
         this._input.removeEventListener(KeyboardEvent.KEY_DOWN,this.stopEvent);
         this._input.removeEventListener(KeyboardEvent.KEY_UP,this.stopEvent);
         super.dispose();
      }
      
      public function get input() : TextField
      {
         return this._input;
      }
      
      public function set freeRemainingTimes(param1:int) : void
      {
         this._freeRemainingTimes = param1;
      }
      
      public function get goldSpend() : int
      {
         return this._goldSpend;
      }
      
      public function set goldRemainingTimes(param1:int) : void
      {
         this._goldRemainingTimes = param1;
      }
   }
}

