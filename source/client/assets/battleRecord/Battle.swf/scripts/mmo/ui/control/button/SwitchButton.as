package mmo.ui.control.button
{
   import flash.display.Bitmap;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import mmo.ui.control.UISkin;
   import mmo.ui.event.ButtonEvent;
   
   public class SwitchButton extends ButtonModel
   {
      
      protected var _isCheck:Boolean = false;
      
      public function SwitchButton(param1:Vector.<UISkin>)
      {
         super();
         this.skinArr = param1;
         this.skin = new Bitmap(this.skinArr[0].bitmapData);
         this.addChildAt(this.skin,0);
         this.init();
      }
      
      private function init() : void
      {
         this.addEventListener(MouseEvent.MOUSE_OVER,this.mouseOver);
         this.addEventListener(MouseEvent.CLICK,this.mouseClick);
         this.addEventListener(MouseEvent.MOUSE_OUT,this.mouseOut);
      }
      
      private function mouseOver(param1:MouseEvent) : void
      {
         if(this._isCheck)
         {
            return;
         }
         this.skin.bitmapData = this.skinArr[1].bitmapData;
      }
      
      private function mouseOut(param1:MouseEvent) : void
      {
         if(this._isCheck)
         {
            return;
         }
         this.skin.bitmapData = this.skinArr[0].bitmapData;
      }
      
      private function mouseClick(param1:Event) : void
      {
         if(this._isCheck)
         {
            this.turnOff();
         }
         else
         {
            this.turnOn();
         }
      }
      
      protected function turnOn(param1:Boolean = true) : void
      {
         this._isCheck = true;
         this.skin.bitmapData = this.skinArr[2].bitmapData;
         param1 && this.dispatchEvent(new Event(ButtonEvent.Button_Update));
      }
      
      protected function turnOff(param1:Boolean = true) : void
      {
         this._isCheck = false;
         this.skin.bitmapData = this.skinArr[0].bitmapData;
         param1 && this.dispatchEvent(new Event(ButtonEvent.Button_Update));
      }
      
      public function get isCheck() : Boolean
      {
         return this._isCheck;
      }
      
      public function set isCheck(param1:Boolean) : void
      {
         if(param1)
         {
            this.turnOn();
         }
         else
         {
            this.turnOff();
         }
      }
   }
}

