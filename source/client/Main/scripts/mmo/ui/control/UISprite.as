package mmo.ui.control
{
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import mmo.Core;
   import mmo.ui.control.toolTip.ToolTip;
   
   public class UISprite extends Sprite implements IDispose
   {
      
      public static var toolTip:ToolTip = null;
      
      protected static var activeArea:Sprite = null;
      
      public static var stg:Sprite = null;
      
      public static const LEFT_TOP:String = "leftTop";
      
      public static const LEFT_MIDDLE:String = "leftMiddle";
      
      public static const LEFT_BOTTOM:String = "leftBottom";
      
      public static const CENTER_TOP:String = "centerTop";
      
      public static const CENTER_MIDDLE:String = "centerMiddle";
      
      public static const CENTER_BOTTOM:String = "centerBottom";
      
      public static const RIGHT_TOP:String = "rightTop";
      
      public static const RIGHT_MIDDLE:String = "rightMiddle";
      
      public static const RIGHT_BOTTOM:String = "rightBottom";
      
      private var showTip:Boolean = false;
      
      private var tipText:String = "";
      
      private var EventDict:Object = {};
      
      private var dicEvent:Object = {};
      
      protected var isStopPrg:Boolean = true;
      
      private var _position:String;
      
      protected var $defaultWidth:Number;
      
      protected var $defaultHeight:Number;
      
      protected var $hasDefaultSkin:Boolean = Boolean(numChildren) && !getChildAt(0);
      
      private var _isLive:Boolean = true;
      
      public function UISprite()
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:DisplayObject = null;
         super();
         if(this.$hasDefaultSkin)
         {
            _loc1_ = scaleX;
            _loc2_ = scaleY;
            this.$defaultWidth = width;
            this.$defaultHeight = height;
            scaleX = scaleY = 1;
            _loc3_ = getChildAt(0);
            if(_loc3_)
            {
               removeChild(_loc3_);
            }
         }
      }
      
      public static function initial(param1:Sprite) : void
      {
         if(!UISprite.toolTip)
         {
            UISprite.toolTip = new ToolTip("");
         }
         UISprite.stg = param1;
      }
      
      public static function reActiveSize() : void
      {
         if(UISprite.activeArea.width != Core.stgW || UISprite.activeArea.height != Core.stgH)
         {
            UISprite.activeArea.graphics.clear();
            UISprite.activeArea.graphics.beginBitmapFill(new BitmapData(Core.stgW,Core.stgH));
            UISprite.activeArea.graphics.drawRect(0,0,Core.stgW,Core.stgW);
            UISprite.activeArea.graphics.endFill();
            UISprite.activeArea.alpha = 0;
         }
      }
      
      public function get isLive() : Boolean
      {
         return this._isLive;
      }
      
      public function set isLive(param1:Boolean) : void
      {
         this._isLive = param1;
      }
      
      protected function validateDisplay(param1:int = 0) : void
      {
         this.addEventListener(Event.ENTER_FRAME,this.onRenderListener,false,param1);
      }
      
      private function onRenderListener(param1:Event) : void
      {
         this.removeEventListener(Event.ENTER_FRAME,this.onRenderListener);
         this.updateDisplay();
      }
      
      protected function updateDisplay() : void
      {
      }
      
      public function updateUI() : void
      {
         this.validateDisplay();
      }
      
      public function nowUpdateUI() : void
      {
         this.removeEventListener(Event.ENTER_FRAME,this.onRenderListener);
         this.updateDisplay();
      }
      
      public function setToolTip(param1:String, param2:String = "rightBottom") : void
      {
         this.showTip = true;
         this.tipText = param1;
         this._position = param2;
         this.addEventListener(MouseEvent.ROLL_OVER,this.rollOver);
         this.addEventListener(MouseEvent.ROLL_OUT,this.rollOut);
      }
      
      public function unSetToolTip() : void
      {
         this.showTip = false;
         this.removeEventListener(MouseEvent.ROLL_OVER,this.rollOver);
         this.removeEventListener(MouseEvent.ROLL_OUT,this.rollOut);
         this.tipText = "";
         if(UISprite.toolTip.target == this)
         {
            this.rollOut(null);
         }
      }
      
      private function rollOver(param1:Event) : void
      {
         UISprite.toolTip.setText(this.tipText);
         UISprite.toolTip.target = this;
         var _loc2_:Point = this.getToolTipPosition();
         UISprite.toolTip.x = _loc2_.x;
         UISprite.toolTip.y = _loc2_.y;
         UISprite.stg.addChild(UISprite.toolTip);
      }
      
      public function getRectangle() : Rectangle
      {
         return this.getBounds(this.parent);
      }
      
      private function getToolTipPosition() : Point
      {
         var _loc1_:Rectangle = this.getRectangle();
         var _loc2_:Point = this.parent.localToGlobal(new Point(_loc1_.x + _loc1_.width + 2,_loc1_.y + _loc1_.height + 2));
         switch(this._position)
         {
            case LEFT_TOP:
               _loc2_.y -= this.height;
               _loc2_.x -= this.width;
               break;
            case LEFT_BOTTOM:
               _loc2_.x -= this.width;
               break;
            case LEFT_MIDDLE:
               _loc2_.y -= this.height / 2;
               _loc2_.x -= this.width;
               break;
            case CENTER_TOP:
               _loc2_.y -= this.height;
               _loc2_.x -= this.width / 2;
               break;
            case CENTER_BOTTOM:
               _loc2_.x -= this.width / 2;
               break;
            case CENTER_MIDDLE:
               _loc2_.y -= this.height / 2;
               _loc2_.x -= this.width / 2;
               break;
            case RIGHT_TOP:
               _loc2_.y -= this.height;
               break;
            case RIGHT_MIDDLE:
               _loc2_.y -= this.height / 2;
         }
         _loc2_.x > Core.stgW - UISprite.toolTip.width - 3 && (_loc2_.x = Core.stgW - UISprite.toolTip.width - 3);
         _loc2_.x < 0 && (_loc2_.x = 0);
         _loc2_.y > Core.stgH - UISprite.toolTip.height && (_loc2_.y = _loc2_.y - (this.height + UISprite.toolTip.height));
         return _loc2_;
      }
      
      private function rollOut(param1:Event) : void
      {
         UISprite.toolTip.target = null;
         UISprite.toolTip.parent && UISprite.toolTip.parent.removeChild(UISprite.toolTip);
      }
      
      override public function addEventListener(param1:String, param2:Function, param3:Boolean = false, param4:int = 0, param5:Boolean = false) : void
      {
         var _loc6_:Dictionary = null;
         if(!this.dicEvent[param1])
         {
            this.dicEvent[param1] = {
               "useCap":new Dictionary(true),
               "noCap":new Dictionary(true)
            };
         }
         _loc6_ = param3 ? this.dicEvent[param1].useCap : this.dicEvent[param1].noCap;
         _loc6_[param2] = true;
         super.addEventListener(param1,param2,param3,param4,param5);
      }
      
      override public function removeEventListener(param1:String, param2:Function, param3:Boolean = false) : void
      {
         if(!this.dicEvent[param1])
         {
            return;
         }
         var _loc4_:Dictionary = param3 ? this.dicEvent[param1].useCap : this.dicEvent[param1].noCap;
         delete _loc4_[param1];
         super.removeEventListener(param1,param2,param3);
      }
      
      public function clearAllEvent() : void
      {
         var _loc1_:String = null;
         var _loc2_:Object = null;
         var _loc3_:Object = null;
         var _loc4_:Object = null;
         for(_loc1_ in this.dicEvent)
         {
            _loc2_ = this.dicEvent[_loc1_];
            for(_loc3_ in _loc2_.useCap)
            {
               delete _loc2_.useCap[_loc3_];
               super.removeEventListener(_loc1_,_loc3_ as Function,true);
            }
            for(_loc4_ in _loc2_.noCap)
            {
               delete _loc2_.noCap[_loc4_];
               super.removeEventListener(_loc1_,_loc4_ as Function,false);
            }
            delete this.dicEvent[_loc1_];
         }
      }
      
      public function dispose() : void
      {
         this.clearAllEvent();
         this.clearAllChild(this);
      }
      
      public function clearAllChild(param1:DisplayObjectContainer) : void
      {
         var _loc2_:DisplayObject = null;
         if(param1 is MovieClip)
         {
            MovieClip(param1).stop();
         }
         while(param1.numChildren > 0)
         {
            _loc2_ = param1.getChildAt(0);
            if(!_loc2_)
            {
               break;
            }
            param1.removeChild(_loc2_);
            if(_loc2_ is IDispose)
            {
               Object(_loc2_).dispose();
            }
            else if(_loc2_ is DisplayObjectContainer)
            {
               this.clearAllChild(_loc2_ as DisplayObjectContainer);
            }
            _loc2_ = null;
         }
      }
      
      public function setSize(param1:int, param2:int) : void
      {
         super.width = param1;
         super.height = param2;
      }
      
      override public function set width(param1:Number) : void
      {
         this.setSize(param1,height);
      }
      
      override public function set height(param1:Number) : void
      {
         this.setSize(width,param1);
      }
      
      public function setTipText(param1:String) : void
      {
         this.tipText = param1;
      }
   }
}

