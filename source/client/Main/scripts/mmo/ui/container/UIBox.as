package mmo.ui.container
{
   import flash.display.DisplayObject;
   import flash.events.Event;
   import mmo.ui.control.UISprite;
   
   public class UIBox extends UISprite
   {
      
      public static const STYLE_LINE:uint = 1;
      
      public static const STYLE_ROW_STYLE:uint = 2;
      
      public static const STYLE_RECTANGLE_STYLE:uint = 3;
      
      public static const STYLE_RECTANGLE_FIXWIDTH:uint = 4;
      
      private var _type:uint = 1;
      
      private var _lineSpace:int = 5;
      
      private var _rowSpace:int = 3;
      
      private var _topSpace:int = 0;
      
      private var _leftSpace:int = 0;
      
      private var _lineMaxChildrenNumber:int = -1;
      
      private var _rowMaxChildrenNumber:int = -1;
      
      private var _fixWidth:int;
      
      private var _fixToCenter:Boolean;
      
      public function UIBox()
      {
         super();
      }
      
      public function styleToLine(param1:int = -1) : void
      {
         this._type = STYLE_LINE;
         if(param1 > 0)
         {
            this.lineMaxChildrenNumber = param1;
         }
      }
      
      public function styleToRow(param1:int = -1) : void
      {
         this._type = STYLE_ROW_STYLE;
         if(param1 > 0)
         {
            this.rowMaxChildrenNumber = param1;
         }
      }
      
      public function refresh() : void
      {
         switch(this._type)
         {
            case STYLE_LINE:
               this.refreshByLineStyle();
               break;
            case STYLE_ROW_STYLE:
               this.refreshByRowStyle();
               break;
            case STYLE_RECTANGLE_FIXWIDTH:
               this.freshByFixWidth();
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
      
      override public function addChild(param1:DisplayObject) : DisplayObject
      {
         super.addChild(param1);
         this.validateDisplay();
         return param1;
      }
      
      override public function removeChild(param1:DisplayObject) : DisplayObject
      {
         super.removeChild(param1);
         this.validateDisplay();
         return param1;
      }
      
      override public function addChildAt(param1:DisplayObject, param2:int) : DisplayObject
      {
         super.addChildAt(param1,param2);
         this.validateDisplay();
         return param1;
      }
      
      override public function removeChildAt(param1:int) : DisplayObject
      {
         var _loc2_:DisplayObject = super.removeChildAt(param1);
         this.validateDisplay();
         return _loc2_;
      }
      
      protected function refreshByLineStyle() : void
      {
         var _loc2_:DisplayObject = null;
         var _loc3_:DisplayObject = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc1_:int = this.numChildren;
         var _loc6_:uint = 0;
         while(_loc6_ < _loc1_)
         {
            _loc2_ = this.getChildAt(_loc6_);
            if(_loc6_ > 0)
            {
               _loc3_ = this.getChildAt(_loc6_ - 1);
            }
            if(this.lineMaxChildrenNumber <= 0 || _loc1_ < this.lineMaxChildrenNumber)
            {
               if(_loc3_ != null)
               {
                  _loc4_ = this.leftSpace + _loc3_.x + _loc3_.width + this.rowSpace;
               }
               else
               {
                  _loc4_ = this.leftSpace + _loc6_ * (_loc2_.width + this.rowSpace);
               }
               _loc5_ = this.topSpace;
            }
            else
            {
               _loc7_ = _loc6_ % this.lineMaxChildrenNumber;
               _loc8_ = Math.floor(_loc6_ / this.lineMaxChildrenNumber);
               _loc4_ = this.leftSpace + _loc7_ * (_loc2_.width + this.rowSpace);
               _loc5_ = this.topSpace + _loc8_ * (_loc2_.height + this.lineSpace);
            }
            if(_loc4_ != _loc2_.x || _loc5_ != _loc2_.y)
            {
               _loc2_.x = _loc4_;
               _loc2_.y = _loc5_;
            }
            _loc6_++;
         }
      }
      
      protected function refreshByRowStyle() : void
      {
         var _loc2_:DisplayObject = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc1_:int = this.numChildren;
         var _loc5_:uint = 0;
         while(_loc5_ < _loc1_)
         {
            _loc2_ = this.getChildAt(_loc5_);
            if(this.rowMaxChildrenNumber <= 0 || _loc1_ < this.rowMaxChildrenNumber)
            {
               _loc3_ = this.leftSpace;
               _loc4_ = this.topSpace + _loc5_ * (_loc2_.height + this.lineSpace);
            }
            else
            {
               _loc6_ = Math.floor(_loc5_ / this.rowMaxChildrenNumber);
               _loc7_ = _loc5_ % this.rowMaxChildrenNumber;
               _loc3_ = this.leftSpace + _loc6_ * (_loc2_.width + this.rowSpace);
               _loc4_ = this.topSpace + _loc7_ * (_loc2_.height + this.lineSpace);
            }
            if(_loc3_ != _loc2_.x || _loc4_ != _loc2_.y)
            {
               _loc2_.x = _loc3_;
               _loc2_.y = _loc4_;
            }
            _loc5_++;
         }
      }
      
      override public function get width() : Number
      {
         var _loc4_:DisplayObject = null;
         var _loc1_:Number = this.leftSpace;
         var _loc2_:int = this.numChildren;
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = this.getChildAt(_loc3_);
            if(this.lineMaxChildrenNumber <= 0 || _loc2_ < this.lineMaxChildrenNumber)
            {
               _loc1_ += this.rowSpace + _loc4_.width;
            }
            _loc3_++;
         }
         return _loc1_;
      }
      
      override public function get height() : Number
      {
         var _loc4_:DisplayObject = null;
         var _loc1_:Number = this.topSpace;
         var _loc2_:int = this.numChildren;
         var _loc3_:int = 0;
         while(_loc3_ < this.numChildren)
         {
            _loc4_ = this.getChildAt(_loc3_);
            if(_loc3_ % this.lineMaxChildrenNumber == 0)
            {
               _loc1_ += _loc4_.height + this.lineSpace;
            }
            _loc3_++;
         }
         return _loc1_;
      }
      
      override protected function validateDisplay(param1:int = 0) : void
      {
         this.addEventListener(Event.ENTER_FRAME,this.onRenderListener,false,param1);
      }
      
      private function onRenderListener(param1:Event) : void
      {
         this.removeEventListener(Event.ENTER_FRAME,this.onRenderListener);
         this.updateDisplay();
      }
      
      override protected function updateDisplay() : void
      {
         this.refresh();
      }
      
      public function get leftSpace() : int
      {
         return this._leftSpace;
      }
      
      public function set leftSpace(param1:int) : void
      {
         this._leftSpace = param1;
      }
      
      public function get topSpace() : int
      {
         return this._topSpace;
      }
      
      public function set topSpace(param1:int) : void
      {
         this._topSpace = param1;
      }
      
      public function get rowSpace() : int
      {
         return this._rowSpace;
      }
      
      public function set rowSpace(param1:int) : void
      {
         this._rowSpace = param1;
      }
      
      public function get lineSpace() : int
      {
         return this._lineSpace;
      }
      
      public function set lineSpace(param1:int) : void
      {
         this._lineSpace = param1;
      }
      
      public function get type() : uint
      {
         return this._type;
      }
      
      public function set type(param1:uint) : void
      {
         this._type = param1;
      }
      
      public function get rowMaxChildrenNumber() : int
      {
         return this._rowMaxChildrenNumber;
      }
      
      public function set rowMaxChildrenNumber(param1:int) : void
      {
         this._rowMaxChildrenNumber = param1;
      }
      
      public function get lineMaxChildrenNumber() : int
      {
         return this._lineMaxChildrenNumber;
      }
      
      public function set lineMaxChildrenNumber(param1:int) : void
      {
         this._lineMaxChildrenNumber = param1;
      }
      
      public function get fixToCenter() : Boolean
      {
         return this._fixToCenter;
      }
      
      public function freshByFixWidth() : void
      {
         var _loc2_:DisplayObject = null;
         var _loc3_:DisplayObject = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc1_:int = this.numChildren;
         var _loc6_:uint = 0;
         while(_loc6_ < _loc1_)
         {
            _loc2_ = this.getChildAt(_loc6_);
            if(_loc6_ > 0)
            {
               _loc3_ = this.getChildAt(_loc6_ - 1);
            }
            if(this.lineMaxChildrenNumber <= 0 || _loc1_ < this.lineMaxChildrenNumber)
            {
               if(_loc3_ != null)
               {
                  _loc4_ = this.leftSpace + _loc3_.x + this.fixWidth + this.rowSpace;
               }
               else
               {
                  _loc4_ = this.leftSpace + _loc6_ * (this.fixWidth + this.rowSpace);
               }
               _loc5_ = this.topSpace;
            }
            else
            {
               _loc7_ = _loc6_ % this.lineMaxChildrenNumber;
               _loc8_ = Math.floor(_loc6_ / this.lineMaxChildrenNumber);
               _loc4_ = this.leftSpace + _loc7_ * (this.fixWidth + this.rowSpace);
               _loc5_ = this.topSpace + _loc8_ * (_loc2_.height + this.lineSpace);
            }
            if(_loc4_ != _loc2_.x || _loc5_ != _loc2_.y)
            {
               _loc2_.x = _loc4_;
               _loc2_.y = _loc5_;
            }
            _loc6_++;
         }
      }
      
      public function get fixWidth() : int
      {
         return this._fixWidth;
      }
      
      public function set fixWidth(param1:int) : void
      {
         this._fixWidth = param1;
      }
   }
}

