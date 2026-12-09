package mmo.ui.control.label
{
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import mmo.ext.font.TextFormatLib;
   
   public class TxtLabel extends Label
   {
      
      protected var normalColor:uint;
      
      protected var overColor:uint;
      
      protected var downColor:uint;
      
      public function TxtLabel(param1:String, param2:int = 0, param3:TextFormat = null, param4:Array = null, param5:uint = 16777215, param6:uint = 16744448, param7:uint = 16750933)
      {
         this.normalColor = param5;
         this.overColor = param6;
         this.downColor = param7;
         super(param1,param3 ? param3 : TextFormatLib.white_12px,param4,true);
         param2 && (this.width = param2);
         this.textColor = this.normalColor;
         this.addEventListener(MouseEvent.MOUSE_OVER,this.mouseOver);
         this.addEventListener(MouseEvent.MOUSE_OUT,this.mouseOut);
         this.addEventListener(MouseEvent.MOUSE_DOWN,this.mouseDown);
         this.addEventListener(MouseEvent.MOUSE_UP,this.mouseUp);
      }
      
      override public function set width(param1:Number) : void
      {
         super.width = param1;
         this.autoSize = TextFieldAutoSize.NONE;
      }
      
      override public function set height(param1:Number) : void
      {
         super.height = param1;
         this.autoSize = TextFieldAutoSize.NONE;
      }
      
      protected function mouseOver(param1:MouseEvent) : void
      {
         this.textColor = this.overColor;
      }
      
      protected function mouseOut(param1:MouseEvent) : void
      {
         this.textColor = this.normalColor;
      }
      
      protected function mouseDown(param1:MouseEvent) : void
      {
         this.textColor = this.downColor;
      }
      
      protected function mouseUp(param1:MouseEvent) : void
      {
         this.textColor = this.overColor;
      }
   }
}

