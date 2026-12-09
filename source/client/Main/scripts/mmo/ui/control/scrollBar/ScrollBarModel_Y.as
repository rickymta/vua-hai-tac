package mmo.ui.control.scrollBar
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import mmo.Core;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.event.ScrollBarEvent;
   
   public class ScrollBarModel_Y extends ScrollBarModel
   {
      
      protected var arrow_Up:ImgButton;
      
      protected var arrow_Down:ImgButton;
      
      public function ScrollBarModel_Y()
      {
         super();
         this.scrollBtn.addEventListener(MouseEvent.MOUSE_DOWN,this.mouseDown);
         this.scrollTrack.addEventListener(MouseEvent.CLICK,this.trackMouseClick);
         this.arrow_Down.addEventListener(MouseEvent.CLICK,this.downClick);
         this.arrow_Up.addEventListener(MouseEvent.CLICK,this.upClick);
      }
      
      private function mouseDown(param1:Event) : void
      {
         this.fixVal = this.scrollBtn.mouseY;
         this.activeStg = this.stage;
         this.stage.addEventListener(MouseEvent.MOUSE_MOVE,this.mouseMove);
         this.stage.addEventListener(MouseEvent.MOUSE_UP,this.mouseUp);
      }
      
      private function mouseMove(param1:MouseEvent) : void
      {
         if(param1.stageX < 5 || param1.stageX > Core.stgW - 5 || param1.stageY < 5 || param1.stageY > Core.stgH - 5)
         {
            this.stopActive();
         }
         this.updateProgress(this.mouseY);
         param1.updateAfterEvent();
      }
      
      private function mouseUp(param1:Event) : void
      {
         this.stopActive();
      }
      
      private function stopActive() : void
      {
         this.activeStg.removeEventListener(MouseEvent.MOUSE_MOVE,this.mouseMove);
         this.activeStg.removeEventListener(MouseEvent.MOUSE_UP,this.mouseUp);
         this.activeStg = null;
      }
      
      private function updateProgress(param1:int, param2:Boolean = true) : void
      {
         var _loc3_:int = param1 - this.fixVal;
         _loc3_ = this.maxVal;
         _loc3_ >= this.maxVal && (_loc3_);
         _loc3_ = this.minVal;
         _loc3_ <= this.minVal && (_loc3_);
         this.scrollBtn.y = _loc3_;
         param2 && this.dispatchEvent(new Event(ScrollBarEvent.Progress_Update));
      }
      
      protected function init(param1:int) : void
      {
      }
      
      private function trackMouseClick(param1:Event) : void
      {
         this.fixVal = this.scrollBtn.height / 2;
         this.updateProgress(this.mouseY);
      }
      
      protected function downClick(param1:Event) : void
      {
         this.fixVal = 0;
         this.addProgress(this.moveStep);
      }
      
      protected function upClick(param1:Event) : void
      {
         this.fixVal = 0;
         this.addProgress(this.moveStep * -1);
      }
      
      public function addProgress(param1:Number) : void
      {
         this.fixVal = 0;
         this.updateProgress(this.scrollBtn.y + this.step * 100 * param1 >> 0);
      }
      
      public function setProgress(param1:Number, param2:Boolean = true) : void
      {
         this.fixVal = 0;
         this.updateProgress(this.minVal + (this.maxVal - this.minVal) * param1,param2);
      }
      
      public function get progress() : Number
      {
         return (this.scrollBtn.y - this.minVal) / (this.step * 100);
      }
   }
}

