package bloodybattlepreparemodule.bloodybattleprepareteam.mvc.view.components
{
   import bloodybattlepreparemodule.utils.GL;
   import bloodybattlepreparemodule.utils.Texture;
   import flash.events.FocusEvent;
   import flash.events.KeyboardEvent;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFieldType;
   import flash.text.TextFormat;
   import flash.text.TextFormatAlign;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   
   public class BuyTimesComp extends PopUpWindow
   {
      
      public static const NAME:String = "bloodybattlepreparemodule.bloodybattleprepareteam.mvc.view.components.BuyTimesComp";
      
      public static const BTN_CONFIRM:String = "btnConfirmBuyTimesComp";
      
      public static const BTN_CANCEL:String = "btnCancelBuyTimesComp";
      
      public static const BTN_MAX:String = "btnMaxBuyTimesComp";
      
      private var _max:int;
      
      private var _input:TextField;
      
      private var _canBuyTimes:Label;
      
      private var _goldTip:Label;
      
      private var _goldSpend:int;
      
      private var _singleGold:Vector.<int>;
      
      private var _bought:int;
      
      public function BuyTimesComp(param1:Vector.<int>)
      {
         super(306,212);
         isLive = true;
         title = GL.BUY_TIMES;
         this._singleGold = param1;
         var _loc2_:UISkin = addChild(UIManager.getUISkin(Texture.PANE_BG_LIGHT)) as UISkin;
         _loc2_.x = 6;
         _loc2_.y = 30;
         _loc2_.setSize(292,136);
         this._canBuyTimes = addChild(new Label("",TextFormatLib.format_0xFFED89_12px)) as Label;
         this._canBuyTimes.x = 22;
         this._canBuyTimes.y = 50;
         this._canBuyTimes.autoSize = TextFieldAutoSize.CENTER;
         this._canBuyTimes.width = 277;
         var _loc3_:UISkin = addChild(UIManager.getUISkin(Texture.LINE_2)) as UISkin;
         _loc3_.x = 14;
         _loc3_.y = 75;
         _loc3_.setSize(277,2);
         var _loc4_:UISkin = addChild(UIManager.getUISkin(Texture.TEXT_BG_11)) as UISkin;
         _loc4_.x = 100;
         _loc4_.y = 90;
         _loc4_.setSize(82,22);
         this._input = addChild(new TextField()) as TextField;
         this._input.x = 103;
         this._input.y = 91;
         this._input.width = 76;
         this._input.height = 18;
         this._input.type = TextFieldType.INPUT;
         this._input.restrict = "0-9";
         var _loc5_:TextFormat = new TextFormat("Verdana",14,16777215);
         _loc5_.align = TextFormatAlign.CENTER;
         this._input.defaultTextFormat = _loc5_;
         this._input.border = true;
         this._input.maxChars = 3;
         this._input.text = "1";
         this._input.addEventListener(FocusEvent.FOCUS_OUT,this._numfocusOutHandler);
         this._input.addEventListener(KeyboardEvent.KEY_DOWN,this.stopEvent);
         this._input.addEventListener(KeyboardEvent.KEY_UP,this.stopEvent);
         var _loc6_:Button = addChild(new Button(GL.MAX,null,54,UIManager.getMultiUISkin(Texture.BTN_TOPMENU))) as Button;
         _loc6_.x = 184;
         _loc6_.y = 90;
         _loc6_.name = BTN_MAX;
         this._goldTip = addChild(new Label("",TextFormatLib.format_0xFFB932_12px)) as Label;
         this._goldTip.x = 14;
         this._goldTip.y = 120;
         this._goldTip.autoSize = TextFieldAutoSize.CENTER;
         this._goldTip.width = 277;
         var _loc7_:Button = addChild(new Button(GL.CONFIRM,null,80,UIManager.getMultiUISkin(Texture.BTN_NORMAL))) as Button;
         _loc7_.x = 60;
         var _loc8_:Button = addChild(new Button(GL.CANCEL,null,80,UIManager.getMultiUISkin(Texture.BTN_NORMAL))) as Button;
         _loc8_.x = 168;
         _loc7_.y = _loc8_.y = 170;
         _loc7_.name = BTN_CONFIRM;
         _loc8_.name = BTN_CANCEL;
      }
      
      private function stopEvent(param1:KeyboardEvent) : void
      {
         param1.stopImmediatePropagation();
      }
      
      public function _numfocusOutHandler(param1:FocusEvent) : void
      {
         this._checkInput();
      }
      
      public function setData(param1:int = -1, param2:int = -1) : void
      {
         if(param2 != -1)
         {
            this._bought = param2;
         }
         if(param1 == -1)
         {
            this._input.text = String(this._max);
         }
         else
         {
            this._max = param1;
            this._input.text = String(1);
         }
         this._canBuyTimes.text = GL.CAN_BUY_TIMES + this._max;
         this._checkInput();
      }
      
      private function _checkInput() : void
      {
         var _loc1_:int = int(this._input.text);
         if(this._max > 0 && _loc1_ < 1)
         {
            _loc1_ = 1;
         }
         else if(_loc1_ > this._max)
         {
            _loc1_ = this._max;
         }
         this._input.text = String(_loc1_);
         var _loc2_:int = this._bought + _loc1_;
         var _loc3_:int = int(this._singleGold.length);
         this._goldSpend = 0;
         var _loc4_:int = this._bought;
         while(_loc4_ < _loc2_)
         {
            if(_loc4_ < _loc3_)
            {
               this._goldSpend += this._singleGold[_loc4_];
            }
            else
            {
               this._goldSpend += this._singleGold[_loc3_ - 1];
            }
            _loc4_++;
         }
         this._goldTip.htmlText = StringUtil.substitute(GL.TIP_GOLD_NEED,this._goldSpend);
      }
      
      override public function dispose() : void
      {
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

