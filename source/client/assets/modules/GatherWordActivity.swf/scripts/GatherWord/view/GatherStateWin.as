package GatherWord.view
{
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class GatherStateWin extends UISprite
   {
      
      public var ui:UISkin;
      
      public var txt:Label;
      
      public var signTime:Label;
      
      public function GatherStateWin()
      {
         super();
         this.txt = new Label("",TextFormatLib.format_0xFFFFFF_12px_songti,[FilterLib.glow_0x272727]);
         this.txt.width = 560;
         this.txt.multiline = true;
         this.txt.wordWrap = true;
         this.txt.x = 16;
         this.txt.y = 45;
         this.addChild(this.txt);
         this.txt.htmlText = Globalization.getString("expeditionWorld.74");
         this.signTime = new Label("",TextFormatLib.format_0xffc600_12px,[FilterLib.glow_0x272727]);
         this.signTime.x = 16;
         this.signTime.y = 15;
         this.addChild(this.signTime);
      }
      
      public function setTime(param1:String) : void
      {
         this.signTime.text = param1;
         this.signTime.x = 600 / 2 - this.signTime.width / 2;
      }
   }
}

