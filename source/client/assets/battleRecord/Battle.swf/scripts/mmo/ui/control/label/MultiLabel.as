package mmo.ui.control.label
{
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   
   public class MultiLabel extends TextField
   {
      
      public function MultiLabel(param1:Number, param2:Number = 0, param3:TextFormat = null)
      {
         super();
         this.autoSize = TextFieldAutoSize.LEFT;
         this.selectable = false;
         this.multiline = true;
         this.wordWrap = true;
         this.width = param1;
         this.mouseWheelEnabled = false;
         param2 && (this.height = param2);
         this.filters = [FilterLib.glow_dust];
         this.defaultTextFormat = param3 || TextFormatLib.black_14px;
      }
      
      override public function set height(param1:Number) : void
      {
         super.height = param1;
         this.autoSize = TextFieldAutoSize.NONE;
      }
      
      public function adjustH(param1:Number) : void
      {
         this.height = param1;
         this.autoSize = TextFieldAutoSize.NONE;
      }
   }
}

