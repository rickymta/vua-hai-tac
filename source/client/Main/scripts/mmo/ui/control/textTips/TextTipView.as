package mmo.ui.control.textTips
{
   import flash.text.TextFormat;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class TextTipView extends UISprite
   {
      
      public var isCenter:Boolean;
      
      public var isSameTargetTips:Boolean;
      
      private var _locationXScale:Number;
      
      private var _locationYScale:Number;
      
      private var _textLabel:Label;
      
      private var _index:int = -1;
      
      public function TextTipView(param1:String, param2:TextFormat)
      {
         super();
         this._textLabel = new Label(param1,param2,[FilterLib.glow_0x272727]);
         this._textLabel.htmlText = param1;
         this.addChild(this._textLabel);
         mouseChildren = false;
         mouseEnabled = false;
      }
      
      public function set locationXScale(param1:Number) : void
      {
         this._locationXScale = param1;
         if(param1 < 0 || param1 > 1)
         {
            this._locationXScale = 0.5;
         }
      }
      
      public function get locationXScale() : Number
      {
         return this._locationXScale;
      }
      
      public function set locationYScale(param1:Number) : void
      {
         this._locationYScale = param1;
         if(param1 < 0 || param1 > 1)
         {
            this._locationYScale = 0.5;
         }
      }
      
      public function get locationYScale() : Number
      {
         return this._locationYScale;
      }
      
      public function resetLocationScaleForBase() : void
      {
         this.locationXScale = this.x / (Core.baseStgW - this.width);
         this.locationYScale = this.y / (Core.baseStgH - this.height);
      }
      
      public function reLocation() : void
      {
         this.x = (Core.stgW - this.width) * this.locationXScale;
         this.y = (Core.stgH - this.height) * this.locationYScale;
      }
      
      public function get index() : int
      {
         return this._index;
      }
      
      public function set index(param1:int) : void
      {
         this._index = param1;
      }
   }
}

