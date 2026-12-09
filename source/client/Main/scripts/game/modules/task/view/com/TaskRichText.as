package game.modules.task.view.com
{
   import flash.text.TextField;
   import flash.text.TextFormat;
   import game.modules.task.model.TaskTools;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   
   public class TaskRichText extends TextField
   {
      
      public function TaskRichText(param1:int, param2:Boolean = true, param3:TextFormat = null)
      {
         super();
         this.defaultTextFormat = param3 ? param3 : TextFormatLib.format_0xFFF5CE_12px_leading4;
         this.styleSheet = TaskTools.getLinkStyle();
         this.autoSize = "left";
         this.filters = [FilterLib.glow_0x272727];
         this.wordWrap = param2;
         this.multiline = param2;
         param1 && (this.width = param1);
         this.selectable = false;
         this.mouseWheelEnabled = false;
      }
      
      override public function set text(param1:String) : void
      {
         this.htmlText = TaskTools.transStr(param1);
      }
   }
}

