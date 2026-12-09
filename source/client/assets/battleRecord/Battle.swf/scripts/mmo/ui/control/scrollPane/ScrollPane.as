package mmo.ui.control.scrollPane
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.scrollBar.ScrollBar_Y;
   import mmo.ui.enum.RenderPriority;
   import mmo.ui.enum.ScrollRenderMode;
   import mmo.ui.event.ScrollBarEvent;
   
   public class ScrollPane extends UISprite
   {
      
      public static var bmp:Bitmap = new Bitmap(new BitmapData(1,1,true,0));
      
      protected var maxW:int = 0;
      
      protected var maxH:int = 0;
      
      protected var pane:UISprite;
      
      protected var scrollBar:ScrollBar_Y;
      
      private var paneHeight:int;
      
      private var _renderMode:int = 0;
      
      private var lockEvent:Boolean = false;
      
      public function ScrollPane(param1:int, param2:int)
      {
         super();
         this.pane = new UISprite();
         addChild(this.pane);
         this.maxW = param1;
         this.maxH = param2;
         this.scrollRect = new Rectangle(0,0,param1,param2);
         this.init();
      }
      
      private function changeEvent(param1:Event) : void
      {
         if(this.lockEvent)
         {
            return;
         }
         this.updateUI();
      }
      
      override public function updateUI() : void
      {
         validateDisplay(RenderPriority.low);
      }
      
      override public function dispose() : void
      {
         this.pane.removeEventListener(Event.ADDED,this.changeEvent);
         this.pane.removeEventListener(Event.REMOVED,this.changeEvent);
         super.dispose();
      }
      
      public function set renderMode(param1:int) : void
      {
         this._renderMode = param1;
      }
      
      private function init() : void
      {
         this.scrollBar = new ScrollBar_Y(this.maxH);
         this.scrollBar.x = this.maxW - this.scrollBar.width;
         this.addChild(this.scrollBar);
         this.scrollBar.addEventListener(ScrollBarEvent.Progress_Update,this.onScroll_Y);
         this.pane.addEventListener(MouseEvent.MOUSE_WHEEL,this.onWheel);
         this.pane.addEventListener(Event.ADDED,this.changeEvent);
         this.pane.addEventListener(Event.REMOVED,this.changeEvent);
         this.updateUI();
      }
      
      public function addToPaneAt(param1:DisplayObject, param2:int) : void
      {
         this.pane.addChildAt(param1,param2);
      }
      
      public function addToPane(param1:DisplayObject) : void
      {
         this.pane.addChild(param1);
      }
      
      public function scrollTo(param1:Number) : void
      {
         this.paneHeight > this.maxH && this.scrollBar.setProgress(param1);
      }
      
      public function delFromPane(param1:DisplayObject) : void
      {
         this.pane.removeChild(param1);
      }
      
      override protected function updateDisplay() : void
      {
         this.lockEvent = true;
         this.pane.addChild(bmp);
         this.paneHeight = this.pane.height;
         this.scrollBar.enabled = this.pane.height > this.maxH;
         if(this.pane.height < this.maxH)
         {
            this.scrollBar.setProgress(0);
         }
         else
         {
            this.checkRender();
         }
         this.pane.removeChild(bmp);
         this.lockEvent = false;
         this.scrollBar.resetScrollButtonSize(this.maxH,this.paneHeight);
      }
      
      private function checkRender() : void
      {
         if(this._renderMode == ScrollRenderMode.renderAll)
         {
            return;
         }
         this.clearRender(this.pane);
      }
      
      private function clearRender(param1:DisplayObjectContainer) : void
      {
         var _loc3_:DisplayObject = null;
         var _loc4_:Boolean = false;
         var _loc2_:int = param1.numChildren;
         var _loc5_:int = 0;
         while(_loc5_ < _loc2_)
         {
            _loc3_ = param1.getChildAt(_loc5_);
            if(_loc3_ is DisplayObjectContainer)
            {
               this.clearRender(_loc3_ as DisplayObjectContainer);
            }
            else
            {
               _loc4_ = this.scrollRect.intersects(_loc3_.getBounds(this));
               if(_loc4_ != _loc3_.visible)
               {
                  _loc3_.visible = _loc4_;
               }
            }
            _loc5_++;
         }
      }
      
      public function updateMaxHeight(param1:int) : void
      {
         this.maxH = param1;
         this.scrollRect = new Rectangle(0,0,this.maxW,param1);
         this.scrollBar.setHeight(param1);
         this.updateUI();
      }
      
      private function onScroll_Y(param1:Event) : void
      {
         this.pane.y = (this.maxH - this.paneHeight) * this.scrollBar.progress >> 0;
         this.checkRender();
      }
      
      private function onWheel(param1:MouseEvent) : void
      {
         if(this.paneHeight <= this.maxH)
         {
            return;
         }
         if(param1.delta > 0)
         {
            this.scrollBar.addProgress(-0.1);
         }
         else
         {
            this.scrollBar.addProgress(0.1);
         }
      }
      
      public function set alwaysHideScrollBar(param1:Boolean) : void
      {
         if(param1)
         {
            this.scrollBar.parent && this.scrollBar.parent.removeChild(this.scrollBar);
         }
         else
         {
            this.addChild(this.scrollBar);
         }
      }
   }
}

