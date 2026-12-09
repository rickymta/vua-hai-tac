package mmo.ui.control.button
{
   import flash.display.Bitmap;
   import flash.events.MouseEvent;
   import mmo.ui.control.UISkin;
   
   public class GpButton extends GpButtonModel
   {
      
      public function GpButton(param1:Vector.<UISkin>, param2:String = null, param3:Boolean = false)
      {
         this.skinArr = param1;
         this.selfClose = param3;
         this.skin = new Bitmap(param1[0].bitmapData);
         this.addChildAt(this.skin,0);
         super(param2,param3);
      }
      
      override protected function gpBtn_MouseOver(param1:MouseEvent) : void
      {
         if(this._isCheck)
         {
            return;
         }
         this.skin.bitmapData = this.skinArr[1].bitmapData;
      }
      
      override protected function gpBtn_MouseOut(param1:MouseEvent) : void
      {
         if(this._isCheck)
         {
            return;
         }
         this.skin.bitmapData = this.skinArr[0].bitmapData;
      }
      
      override protected function turnOn(param1:Boolean = true) : void
      {
         this.skin.bitmapData = this.skinArr[2].bitmapData;
         super.turnOn(param1);
      }
      
      override protected function turnOff(param1:Boolean = true) : void
      {
         this.skin.bitmapData = this.skinArr[0].bitmapData;
         super.turnOff(param1);
      }
   }
}

