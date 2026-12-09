package roulettewheelmodule.mvc.view.components
{
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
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
   import roulettewheelmodule.mvc.view.utils.GL;
   
   public class BatchComp extends PopUpWindow
   {
      
      public static const NAME:String = "roulettewheelmodule.mvc.view.components.BatchComp";
      
      public static const BTN_CONFIRM:String = "BTN_CONFIRM";
      
      private var _input:TextField;
      
      private var _tip:Label;
      
      public function BatchComp()
      {
         super(306,212);
         isLive = true;
         setTitleImageData(UIManager.getUISkin("TitlePrompt").bitmapData,-10);
         var _loc1_:UISkin = addChild(UIManager.getUISkin("pane_bg_light")) as UISkin;
         _loc1_.x = 6;
         _loc1_.y = 30;
         _loc1_.setSize(292,136);
         var _loc2_:Label = addChild(new Label(GL.ROULETTEWHEEL_17,TextFormatLib.format_0xFFED89_12px)) as Label;
         _loc2_.x = 22;
         _loc2_.y = 50;
         var _loc3_:UISkin = addChild(UIManager.getUISkin("line2")) as UISkin;
         _loc3_.x = 14;
         _loc3_.y = 75;
         _loc3_.setSize(277,2);
         var _loc4_:Label = addChild(new Label(GL.ROULETTEWHEEL_18,TextFormatLib.format_0xFFB932_14px)) as Label;
         var _loc5_:Label = addChild(new Label(GL.TIMES,TextFormatLib.format_0xFFB932_14px)) as Label;
         _loc4_.x = 70;
         _loc5_.x = 222;
         _loc4_.y = _loc5_.y = 90;
         var _loc6_:UISkin = addChild(UIManager.getUISkin("text_bg_11")) as UISkin;
         _loc6_.x = 135;
         _loc6_.y = 90;
         _loc6_.setSize(82,22);
         this._input = addChild(new TextField()) as TextField;
         this._input.width = 76;
         this._input.height = 18;
         this._input.x = 138;
         this._input.y = 92;
         this._input.type = TextFieldType.INPUT;
         this._input.restrict = "0-9";
         this._input.setTextFormat(TextFormatLib.format_0xFFFFFF_14px);
         var _loc7_:TextFormat = this._input.getTextFormat();
         _loc7_.align = TextFormatAlign.CENTER;
         this._input.setTextFormat(_loc7_);
         this._input.border = true;
         this._input.maxChars = 3;
         this._input.addEventListener(KeyboardEvent.KEY_DOWN,this.stopEvent);
         this._input.addEventListener(KeyboardEvent.KEY_UP,this.stopEvent);
         this._tip = addChild(new Label("",TextFormatLib.format_0xFFB932_12px)) as Label;
         this._tip.x = 18;
         this._tip.y = 120;
         this._tip.autoSize = TextFieldAutoSize.CENTER;
         this._tip.width = 270;
         this._tip.wordWrap = true;
         var _loc8_:Button = addChild(new Button(GL.CONFIRM,null,80)) as Button;
         _loc8_.x = 60;
         var _loc9_:Button = addChild(new Button(GL.CANCEL,null,80)) as Button;
         _loc9_.x = 168;
         _loc8_.y = _loc9_.y = 170;
         _loc8_.name = BTN_CONFIRM;
         _loc8_.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
         _loc9_.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         close();
      }
      
      private function stopEvent(param1:KeyboardEvent) : void
      {
         param1.stopImmediatePropagation();
      }
      
      public function update(param1:int, param2:int, param3:int, param4:int, param5:int, param6:int, param7:String) : void
      {
         var _loc8_:String = "";
         if(param2)
         {
            _loc8_ += StringUtil.substitute(GL.ROULETTEWHEEL_19,param2);
         }
         if(param3)
         {
            if(_loc8_ != "")
            {
               _loc8_ += "，";
            }
            _loc8_ += StringUtil.substitute(GL.ROULETTEWHEEL_21,param3) + "，" + StringUtil.substitute(GL.ROULETTEWHEEL_23,param5,param7);
         }
         if(param4)
         {
            if(_loc8_ != "")
            {
               _loc8_ += "，";
            }
            _loc8_ += StringUtil.substitute(GL.ROULETTEWHEEL_20,param4) + "，" + StringUtil.substitute(GL.ROULETTEWHEEL_22,param6);
         }
         this._tip.htmlText = _loc8_;
         this._input.text = String(param1);
         this._input.setTextFormat(TextFormatLib.format_0xFFFFFF_14px);
         var _loc9_:TextFormat = this._input.getTextFormat();
         _loc9_.align = TextFormatAlign.CENTER;
         this._input.setTextFormat(_loc9_);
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
      
      public function get tip() : Label
      {
         return this._tip;
      }
   }
}

