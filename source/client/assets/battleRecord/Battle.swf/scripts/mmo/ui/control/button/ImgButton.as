package mmo.ui.control.button
{
   import flash.display.Bitmap;
   import flash.events.MouseEvent;
   import mmo.ui.control.UISkin;
   
   public class ImgButton extends ButtonModel
   {
      
      public function ImgButton(param1:Vector.<UISkin>)
      {
         this.skinArr = param1;
         skin = new Bitmap();
         addChildAt(skin,0);
         this.updateState(0);
         super();
         this.init();
      }
      
      private function init() : void
      {
         this.addEventListener(MouseEvent.MOUSE_OVER,this.mouseOver);
         this.addEventListener(MouseEvent.MOUSE_DOWN,this.mouseDown);
         this.addEventListener(MouseEvent.MOUSE_UP,this.mouseUp);
         this.addEventListener(MouseEvent.MOUSE_OUT,this.mouseOut);
      }
      
      override public function setSize(param1:int, param2:int) : void
      {
         var _loc3_:int = getCurState();
         super.setSize(param1,param2);
         this.updateState(_loc3_);
      }
      
      public function setSkins(param1:Vector.<UISkin>) : void
      {
         this.skinArr = param1;
         this.updateState(0);
      }
      
      private function mouseOver(param1:MouseEvent) : void
      {
         if(enabled)
         {
            this.updateState(1);
         }
      }
      
      protected function updateState(param1:int) : void
      {
         this.skin.bitmapData = this.skinArr[param1].bitmapData;
      }
      
      private function mouseDown(param1:MouseEvent) : void
      {
         if(enabled)
         {
            this.updateState(2);
         }
      }
      
      private function mouseUp(param1:MouseEvent) : void
      {
         if(enabled)
         {
            this.updateState(1);
         }
      }
      
      private function mouseOut(param1:MouseEvent) : void
      {
         if(enabled)
         {
            this.updateState(0);
         }
      }
      
      public function goState(param1:int) : void
      {
         this.updateState(param1);
      }
   }
}

