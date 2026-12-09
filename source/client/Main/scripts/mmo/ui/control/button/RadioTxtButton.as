package mmo.ui.control.button
{
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.label.Label;
   
   public class RadioTxtButton extends GpButtonModel
   {
      
      protected var normalColor:uint;
      
      protected var overColor:uint;
      
      protected var selectColor:uint;
      
      private var label:Label;
      
      public function RadioTxtButton(param1:String, param2:int = 0, param3:String = null, param4:TextFormat = null, param5:Array = null, param6:Boolean = false, param7:uint = 16777215, param8:uint = 16744448, param9:uint = 16750933)
      {
         this.normalColor = param7;
         this.overColor = param8;
         this.selectColor = param9;
         this.label = new Label(param1,param4 ? param4 : TextFormatLib.white_12px,param5,false);
         if(param2)
         {
            this.label.width = param2;
         }
         else
         {
            this.label.autoSize = "left";
         }
         this.label.height = 20;
         this.label.textColor = this.normalColor;
         this.addChild(this.label);
         super(param3,param6);
         this.addEventListener(MouseEvent.MOUSE_UP,this.mouseUp);
         this.addEventListener(MouseEvent.MOUSE_DOWN,this.mouseDown);
      }
      
      override protected function gpBtn_MouseOver(param1:MouseEvent) : void
      {
         if(this._isCheck)
         {
            return;
         }
         this.label.textColor = this.overColor;
      }
      
      override protected function gpBtn_MouseOut(param1:MouseEvent) : void
      {
         if(this._isCheck)
         {
            return;
         }
         this.label.textColor = this.normalColor;
      }
      
      private function mouseDown(param1:MouseEvent) : void
      {
      }
      
      private function mouseUp(param1:MouseEvent) : void
      {
      }
      
      override protected function turnOn(param1:Boolean = true) : void
      {
         super.turnOn(param1);
         this.label.textColor = this.selectColor;
      }
      
      override protected function turnOff(param1:Boolean = true) : void
      {
         super.turnOff(param1);
         this.label.textColor = this.normalColor;
      }
   }
}

