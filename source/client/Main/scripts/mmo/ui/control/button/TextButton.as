package mmo.ui.control.button
{
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.label.Label;
   
   public class TextButton extends ButtonModel
   {
      
      protected var label:Label;
      
      protected var normalColor:uint;
      
      protected var overColor:uint;
      
      protected var downColor:uint;
      
      public function TextButton(param1:String, param2:int = 0, param3:TextFormat = null, param4:Array = null, param5:uint = 16777215, param6:uint = 16744448, param7:uint = 16750933)
      {
         super();
         this.normalColor = param5;
         this.overColor = param6;
         this.downColor = param7;
         this.label = new Label(param1,param3 ? param3 : TextFormatLib.white_12px,param4,false);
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
         this.addEventListener(MouseEvent.MOUSE_OVER,this.mouseOver);
         this.addEventListener(MouseEvent.MOUSE_OUT,this.mouseOut);
         this.addEventListener(MouseEvent.MOUSE_DOWN,this.mouseDown);
         this.addEventListener(MouseEvent.MOUSE_UP,this.mouseUp);
      }
      
      protected function mouseOver(param1:MouseEvent) : void
      {
         this.label.textColor = this.overColor;
      }
      
      protected function mouseOut(param1:MouseEvent) : void
      {
         this.label.textColor = this.normalColor;
      }
      
      protected function mouseDown(param1:MouseEvent) : void
      {
         this.label.textColor = this.downColor;
      }
      
      protected function mouseUp(param1:MouseEvent) : void
      {
         this.label.textColor = this.overColor;
      }
      
      public function setText(param1:String) : void
      {
         this.label.text = param1;
      }
      
      public function getText() : String
      {
         return this.label.text;
      }
      
      public function setHtmlText(param1:String) : void
      {
         this.label.htmlText = param1;
      }
      
      override public function set htmlText(param1:String) : void
      {
         this._textLabel.htmlText = param1;
      }
      
      override public function get htmlText() : String
      {
         return this._textLabel.htmlText;
      }
   }
}

