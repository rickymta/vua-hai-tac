package game.modules.mainUI.component
{
   import flash.text.StyleSheet;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   
   public class StateRichText extends TextField
   {
      
      private var linksStyle:StyleSheet;
      
      public function StateRichText(param1:int, param2:Boolean = true, param3:TextFormat = null)
      {
         super();
         this.linksStyle = new StyleSheet();
         this.linksStyle.parseCSS("a {text-decoration:underline;}");
         this.linksStyle.setStyle("a:active",{"color":"#FF663C"});
         this.defaultTextFormat = param3 ? param3 : TextFormatLib.format_0x00FF00_12px_verdana;
         this.filters = [FilterLib.glow_0x272727];
         this.styleSheet = this.linksStyle;
         this.autoSize = "left";
         this.wordWrap = param2;
         this.multiline = param2;
         param1 && (this.width = param1);
         this.selectable = false;
         this.mouseWheelEnabled = false;
      }
      
      override public function set text(param1:String) : void
      {
         this.htmlText = param1;
      }
   }
}

