package mmo.ui.control.scrollBar
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import mmo.Core;
   import mmo.ui.control.button.TextButton;
   import mmo.ui.event.ScrollBarEvent;
   
   public class ScrollBarModel_X extends ScrollBarModel
   {
      
      protected var arrow_Left:TextButton;
      
      protected var arrow_Right:TextButton;
      
      public function ScrollBarModel_X()
      {
         super();
         this.scrollBtn.addEventListener(MouseEvent.MOUSE_DOWN,this.mouseDown);
         this.scrollTrack.addEventListener(MouseEvent.CLICK,this.trackMouseClick);
         this.arrow_Right.addEventListener(MouseEvent.CLICK,this.rightClick);
         this.arrow_Left.addEventListener(MouseEvent.CLICK,this.leftClick);
      }
      
      private function mouseDown(param1:Event) : void
      {
         this.fixVal = this.scrollBtn.mouseX;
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
         this.updateProgress(this.mouseX);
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
         this.scrollBtn.x = _loc3_;
         param2 && this.dispatchEvent(new Event(ScrollBarEvent.Progress_Update));
      }
      
      private function trackMouseClick(param1:Event) : void
      {
         this.fixVal = this.scrollBtn.width / 2;
         this.updateProgress(this.mouseX);
      }
      
      private function rightClick(param1:Event) : void
      {
         this.fixVal = 0;
         this.addProgress(6);
      }
      
      private function leftClick(param1:Event) : void
      {
         this.fixVal = 0;
         this.addProgress(-6);
      }
      
      public function addProgress(param1:int, param2:Boolean = true) : void
      {
         this.fixVal = 0;
         this.updateProgress(this.scrollBtn.x + step * param1,param2);
      }
      
      public function setProgress(param1:Number, param2:Boolean = true) : void
      {
         this.fixVal = 0;
         this.updateProgress(this.minVal + (this.maxVal - this.minVal) * param1,param2);
      }
      
      public function get progress() : Number
      {
         return ((this.scrollBtn.x - this.minVal) / this.step >> 0) / 100;
      }
   }
}

