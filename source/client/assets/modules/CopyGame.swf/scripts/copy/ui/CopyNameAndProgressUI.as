package copy.ui
{
   import flash.display.Sprite;
   import flash.text.TextField;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   
   public class CopyNameAndProgressUI extends Sprite
   {
      
      public var bg:UISkin;
      
      public var tf:TextField;
      
      public function CopyNameAndProgressUI()
      {
         super();
         this.bg = UIManager.getUISkin("copy_progressPanel");
         addChild(this.bg);
         this.tf = new TextField();
         this.tf.selectable = false;
         this.tf.defaultTextFormat = TextFormatLib.format_0xFFED89_12px;
         this.tf.filters = [FilterLib.glow_0x272727];
         this.tf.autoSize = "left";
         addChild(this.tf);
      }
   }
}

