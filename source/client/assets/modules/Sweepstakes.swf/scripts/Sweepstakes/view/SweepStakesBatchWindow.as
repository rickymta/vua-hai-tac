package Sweepstakes.view
{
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
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class SweepStakesBatchWindow extends PopUpWindow
   {
      
      public static const NAME:String = "SweepStakesBatchWindow";
      
      public static var _obj:Object = {};
      
      private var btnArr:Array = [];
      
      private var _input:TextField;
      
      private var _goldTip:Label;
      
      private var _gold:int;
      
      private var numArr:Array = [10,20,50,100];
      
      private var _callBack:Function;
      
      public var group:int;
      
      public var goldTime:int;
      
      private var freeTime:int;
      
      public function SweepStakesBatchWindow(param1:Function, param2:int, param3:int, param4:int)
      {
         var _loc14_:Button = null;
         super(306,212);
         isLive = true;
         this.setTitleImageData(UIManager.getUISkin("allGuaGua").bitmapData,-20);
         this._callBack = param1;
         this.group = param2;
         this.goldTime = param3;
         this.freeTime = param4;
         var _loc5_:UISkin = addChild(UIManager.getUISkin("pane_bg_light")) as UISkin;
         _loc5_.x = 6;
         _loc5_.y = 30;
         _loc5_.setSize(292,136);
         var _loc6_:UISkin = addChild(UIManager.getUISkin("train_bg")) as UISkin;
         _loc6_.x = 16;
         _loc6_.y = 40;
         _loc6_.setSize(272,64);
         var _loc7_:int = 0;
         while(_loc7_ < this.numArr.length)
         {
            _loc14_ = new Button(String(this.numArr[_loc7_]),null,52,UIManager.getMultiUISkin("BatchStrengthen" + _loc7_));
            _loc14_.x = 30 + 62 * _loc7_;
            _loc14_.y = 46;
            _loc14_.name = this.numArr[_loc7_];
            _loc14_.addEventListener(MouseEvent.CLICK,this.selectClick);
            this.addChild(_loc14_);
            this.btnArr.push(_loc14_);
            _loc7_++;
         }
         var _loc8_:Label = addChild(new Label(Globalization.getString("sweepStakes.8"),TextFormatLib.format_0xFFB932_14px)) as Label;
         var _loc9_:Label = addChild(new Label(Globalization.getString("DigTreasure.13"),TextFormatLib.format_0xFFB932_14px)) as Label;
         _loc8_.x = 68;
         _loc9_.x = 220;
         _loc8_.y = _loc9_.y = 110;
         var _loc10_:UISkin = addChild(UIManager.getUISkin("text_bg_11")) as UISkin;
         _loc10_.x = 136;
         _loc10_.y = 110;
         _loc10_.setSize(82,22);
         this._input = addChild(new TextField()) as TextField;
         this._input.x = 136;
         this._input.y = 111;
         this._input.width = 76;
         this._input.height = 18;
         this._input.type = TextFieldType.INPUT;
         this._input.restrict = "0-9";
         var _loc11_:TextFormat = new TextFormat("Verdana",14,16777215);
         _loc11_.align = TextFormatAlign.CENTER;
         this._input.defaultTextFormat = _loc11_;
         this._input.border = true;
         this._input.maxChars = 3;
         this._input.text = String(this.numArr[0]);
         this._input.addEventListener(Event.CHANGE,this.textInputHandler);
         this._input.addEventListener(FocusEvent.FOCUS_OUT,this._numfocusOutHandler);
         this._input.addEventListener(KeyboardEvent.KEY_DOWN,this.stopEvent);
         this._input.addEventListener(KeyboardEvent.KEY_UP,this.stopEvent);
         this._goldTip = addChild(new Label("",TextFormatLib.format_0xFFB932_12px)) as Label;
         this._goldTip.x = 14;
         this._goldTip.y = 136;
         this._goldTip.autoSize = TextFieldAutoSize.CENTER;
         this._goldTip.width = 277;
         var _loc12_:Button = addChild(new Button(Globalization.getString("Globalization.37"),null,80)) as Button;
         _loc12_.x = 60;
         var _loc13_:Button = addChild(new Button(Globalization.getString("Globalization.38"),null,80)) as Button;
         _loc13_.x = 168;
         _loc12_.y = _loc13_.y = 170;
         _loc12_.addEventListener(MouseEvent.CLICK,this.onConfirmClick);
         _loc13_.addEventListener(MouseEvent.CLICK,this.onCancelClick);
         this.checkInput();
      }
      
      private function onConfirmClick(param1:MouseEvent) : void
      {
         if(this._gold > MainData.getInstance().userData.gold_num)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("worldBoatStr.4"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         _obj.num = int(this._input.text);
         this._callBack(_obj);
         close();
      }
      
      private function onCancelClick(param1:MouseEvent) : void
      {
         close();
      }
      
      public function _numfocusOutHandler(param1:FocusEvent) : void
      {
         this.checkInput();
      }
      
      private function checkInput() : void
      {
         var xml:XML;
         var num:int = 0;
         var max:int = 0;
         num = int(this._input.text);
         max = int(this.numArr[this.numArr.length - 1]);
         if(num < 1)
         {
            num = 1;
         }
         else if(num > max)
         {
            num = max;
         }
         if(num > this.goldTime)
         {
            num = this.goldTime;
         }
         xml = XmlManager.getXml("guaguale").elements().(@id == group)[0];
         this._input.text = num.toString();
         if(num > this.freeTime)
         {
            this._gold = int(num - this.freeTime) * int(xml.@card_cost);
         }
         else
         {
            this._gold = 0;
         }
         this._goldTip.htmlText = StringUtil.substitute(Globalization.getString("sweepStakes.9"),this._gold,this._gold * int(xml.@gold_point));
      }
      
      private function stopEvent(param1:KeyboardEvent) : void
      {
         param1.stopImmediatePropagation();
      }
      
      private function selectClick(param1:MouseEvent) : void
      {
         var _loc2_:int = this.btnArr.indexOf(param1.currentTarget);
         var _loc3_:int = 0;
         while(_loc3_ < this.btnArr.length)
         {
            if(_loc3_ == _loc2_)
            {
               this.btnArr[_loc3_].enabled = false;
               this.btnArr[_loc3_].filters = [];
               this.btnArr[_loc3_].goState(2);
               this._input.text = this.btnArr[_loc3_].name;
               this.checkInput();
            }
            else
            {
               this.btnArr[_loc3_].enabled = true;
               this.btnArr[_loc3_].goState(0);
            }
            _loc3_++;
         }
      }
      
      private function textInputHandler(param1:Event) : void
      {
         this.checkInput();
      }
      
      override public function show(param1:Object) : void
      {
         this.checkInput();
      }
      
      override public function dispose() : void
      {
         this._input.removeEventListener(FocusEvent.FOCUS_OUT,this._numfocusOutHandler);
         this._input.removeEventListener(KeyboardEvent.KEY_DOWN,this.stopEvent);
         this._input.removeEventListener(KeyboardEvent.KEY_UP,this.stopEvent);
         super.dispose();
      }
   }
}

