package mmo.ui.control.button
{
   import flash.display.Bitmap;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.text.TextFormat;
   import flash.utils.Timer;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class ButtonModel extends UISprite
   {
      
      private var _coldTime:Number = 200;
      
      protected var skin:Bitmap;
      
      protected var skinArr:Vector.<UISkin>;
      
      private var _enabled:Boolean = true;
      
      protected var _textLabel:Label;
      
      protected var _textOffset:Point;
      
      private var _cdTimer:Timer;
      
      private var _cding:Boolean;
      
      private var _skinEnabled:Boolean = false;
      
      private var _oldMouseEnabled:Boolean;
      
      public function ButtonModel()
      {
         super();
         this._textOffset = new Point();
         this.mouseChildren = false;
         this.buttonMode = true;
         this._textLabel = new Label("",TextFormatLib.format_0xFFB932_12px);
         addChild(this._textLabel);
         addEventListener(MouseEvent.MOUSE_UP,this.onMouseUp);
      }
      
      private function onMouseUp(param1:MouseEvent) : void
      {
         this._oldMouseEnabled = this.mouseEnabled;
         super.mouseEnabled = false;
         this._cdTimer = this._cdTimer || new Timer(this._coldTime);
         this._cdTimer.addEventListener(TimerEvent.TIMER,this.onTimer);
         this._cdTimer.start();
         this._cding = true;
      }
      
      private function onTimer(param1:TimerEvent) : void
      {
         this._cding = false;
         this.mouseEnabled = this._oldMouseEnabled;
         this._cdTimer.reset();
      }
      
      override public function dispose() : void
      {
         var _loc1_:UISkin = null;
         for each(_loc1_ in this.skinArr)
         {
            _loc1_.dispose();
         }
         this.skin = null;
         this.skinArr = null;
         super.dispose();
      }
      
      public function setTextOffset(param1:Number, param2:Number) : void
      {
         this._textOffset.x = param1;
         this._textOffset.y = param2;
         this.resTxtPos();
      }
      
      protected function resTxtPos() : void
      {
         this._textLabel.y = (this.skin.height - this._textLabel.height) / 2 + this._textOffset.y >> 0;
         this._textLabel.x = (this.skin.width - this._textLabel.width) / 2 + this._textOffset.x >> 0;
      }
      
      public function set text(param1:String) : void
      {
         this._textLabel.text = param1;
         this.resTxtPos();
      }
      
      public function set textColor(param1:uint) : void
      {
         this._textLabel.textColor = param1;
      }
      
      public function get text() : String
      {
         return this._textLabel.text;
      }
      
      public function set htmlText(param1:String) : void
      {
         this._textLabel.htmlText = param1;
         this.resTxtPos();
      }
      
      public function get htmlText() : String
      {
         return this._textLabel.htmlText;
      }
      
      public function set textFormat(param1:TextFormat) : void
      {
         this.textLabel.defaultTextFormat = param1;
         this.text = this.textLabel.text;
         this.resTxtPos();
      }
      
      public function get textFormat() : TextFormat
      {
         return this.textLabel.defaultTextFormat;
      }
      
      public function get textLabel() : Label
      {
         return this._textLabel;
      }
      
      public function set textFilters(param1:Array) : void
      {
         this._textLabel.filters = param1;
      }
      
      public function set enabled(param1:Boolean) : void
      {
         this._enabled = param1;
         if(!param1)
         {
            this.filters = [FilterLib.enbaleFilter];
            this.mouseEnabled = false;
         }
         else
         {
            this.filters = [];
            this.mouseEnabled = true;
         }
      }
      
      public function get enabled() : Boolean
      {
         return this._enabled;
      }
      
      public function get skinBox() : Bitmap
      {
         return this.skin;
      }
      
      override public function set width(param1:Number) : void
      {
         this.setSize(param1,this.skin.height);
      }
      
      override public function set height(param1:Number) : void
      {
         this.setSize(this.skin.width,param1);
      }
      
      override public function setSize(param1:int, param2:int) : void
      {
         var _loc3_:UISkin = null;
         for each(_loc3_ in this.skinArr)
         {
            _loc3_.setSize(param1,param2);
         }
      }
      
      protected function getCurState() : int
      {
         var _loc2_:int = 0;
         var _loc1_:int = -1;
         if(!(this.skin && this.skinArr))
         {
            return _loc1_;
         }
         while(_loc2_ < this.skinArr.length)
         {
            if(this.skin.bitmapData == this.skinArr[_loc2_].bitmapData)
            {
               _loc1_ = _loc2_;
               break;
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      override public function get mouseEnabled() : Boolean
      {
         if(this._cding)
         {
            return this._oldMouseEnabled;
         }
         return super.mouseEnabled;
      }
      
      override public function set mouseEnabled(param1:Boolean) : void
      {
         this._oldMouseEnabled = param1;
         if(!this._cding)
         {
            super.mouseEnabled = param1;
         }
      }
   }
}

