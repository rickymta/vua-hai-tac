package mmo.ui.control.window
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;
   import mmo.Core;
   import mmo.ui.control.UISprite;
   import mmo.ui.event.WindowEvent;
   
   public class WindowModel extends UISprite
   {
      
      private static var modalArr:Array = [];
      
      public var allowDrag:Boolean = true;
      
      public var autoSwap:Boolean = true;
      
      public var closeEffect:Boolean = true;
      
      public var pane:UISprite;
      
      public var winName:String;
      
      public var showHander:Function;
      
      public var closeHander:Function;
      
      private var modalLayer:Sprite;
      
      private var _locationXScale:Number;
      
      private var _locationYScale:Number;
      
      public var canEscClose:Boolean = true;
      
      public function WindowModel()
      {
         super();
         this.isLive = false;
         this.pane = new UISprite();
         this.pane.mouseEnabled = false;
         this.addChild(this.pane);
         this.locationXScale = 0;
         this.locationYScale = 0;
         this.addEventListener(MouseEvent.MOUSE_DOWN,this.beginDrag);
         this.addEventListener(MouseEvent.MOUSE_UP,this.endDrag);
      }
      
      public static function reSizeModal() : void
      {
         var _loc1_:Sprite = null;
         for each(_loc1_ in modalArr)
         {
            chkSizeModel(_loc1_);
         }
      }
      
      private static function chkSizeModel(param1:Sprite) : void
      {
         var _loc2_:Bitmap = null;
         if(param1.width != Core.stgW || param1.height != Core.stgH)
         {
            if(!param1.numChildren)
            {
               param1.addChild(new Bitmap(new BitmapData(1,1,false,0)));
            }
            _loc2_ = param1.getChildAt(0) as Bitmap;
            _loc2_.width = Core.stgW;
            _loc2_.height = Core.stgH;
            param1.alpha = 0.3;
         }
      }
      
      public function handlerKeyboard(param1:Object) : void
      {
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
         this.locationXScale = this.x / (Core.baseStgW - this.posWidth);
         this.locationYScale = this.y / (Core.baseStgH - this.posHeight);
      }
      
      public function resetLocationScale() : void
      {
         this.locationXScale = this.x / (Core.stgW - this.posWidth);
         this.locationYScale = this.y / (Core.stgH - this.posHeight);
      }
      
      public function get posWidth() : Number
      {
         return this.width;
      }
      
      public function get posHeight() : Number
      {
         return this.height;
      }
      
      public function reLocation() : void
      {
         this.x = (Core.stgW - this.posWidth) * this.locationXScale >> 0;
         this.y = (Core.stgH - this.posHeight) * this.locationYScale >> 0;
      }
      
      public function get isShow() : Boolean
      {
         return this.parent;
      }
      
      public function show(param1:Object) : void
      {
      }
      
      public function close() : void
      {
         this.dispatchEvent(new Event(WindowEvent.Window_Close));
      }
      
      private function beginDrag(param1:Event) : void
      {
         this.autoSwap && this.setToTop();
         if(param1.target != this)
         {
            return;
         }
         this.allowDrag && this.startDrag(false,new Rectangle(this.width / -2,this.height / -2,Core.stgW,Core.stgH));
         this.addEventListener(Event.REMOVED_FROM_STAGE,this.endDrag);
      }
      
      private function endDrag(param1:Event) : void
      {
         this.removeEventListener(Event.REMOVED_FROM_STAGE,this.endDrag);
         this.allowDrag && this.stopDrag();
         this.x >>= 0;
         this.y >>= 0;
         this.resetLocationScale();
      }
      
      private function die(param1:Event) : void
      {
         this.setModal(false);
      }
      
      public function addToPane(param1:DisplayObject) : void
      {
         this.pane.addChild(param1);
      }
      
      public function addChildToPane(param1:DisplayObject) : DisplayObject
      {
         return this.pane.addChild(param1);
      }
      
      public function addChildAtToPane(param1:DisplayObject, param2:int) : DisplayObject
      {
         return this.pane.addChildAt(param1,param2);
      }
      
      public function removeChildToPane(param1:DisplayObject) : DisplayObject
      {
         return this.pane.removeChild(param1);
      }
      
      public function removeChildAtToPane(param1:int) : DisplayObject
      {
         return this.pane.removeChildAt(param1);
      }
      
      public function setToTop() : void
      {
         this.parent && this.parent.addChild(this);
      }
      
      private function addModalQueue(param1:Sprite) : void
      {
         var _loc2_:int = WindowModel.modalArr.indexOf(param1);
         if(_loc2_ == -1)
         {
            WindowModel.modalArr.push(param1);
         }
      }
      
      private function delModalQueue(param1:Sprite) : void
      {
         var _loc2_:int = WindowModel.modalArr.indexOf(param1);
         if(_loc2_ == -1)
         {
            return;
         }
         WindowModel.modalArr.splice(_loc2_,1);
         Bitmap(param1.getChildAt(0)).bitmapData = null;
      }
      
      public function setModal(param1:Boolean = true) : void
      {
         if(param1)
         {
            if(!this.modalLayer)
            {
               this.modalLayer = new Sprite();
               chkSizeModel(this.modalLayer);
               this.addModalQueue(this.modalLayer);
            }
            this.addEventListener(Event.ADDED_TO_STAGE,this.addModalLayer);
            this.addEventListener(Event.REMOVED_FROM_STAGE,this.removeModalLayer);
         }
         else
         {
            this.modalLayer && this.modalLayer.parent && this.parent.removeChild(this.modalLayer);
            this.delModalQueue(this.modalLayer);
            this.removeEventListener(Event.ADDED_TO_STAGE,this.addModalLayer);
            this.removeEventListener(Event.REMOVED_FROM_STAGE,this.removeModalLayer);
            this.modalLayer = null;
         }
      }
      
      private function addModalLayer(param1:Event) : void
      {
         this.removeEventListener(Event.ADDED_TO_STAGE,this.addModalLayer);
         this.parent.addChild(this.modalLayer);
         this.setToTop();
      }
      
      private function removeModalLayer(param1:Event) : void
      {
         this.setModal(false);
      }
   }
}

