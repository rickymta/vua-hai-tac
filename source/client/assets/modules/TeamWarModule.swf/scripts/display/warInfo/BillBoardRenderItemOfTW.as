package display.warInfo
{
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public final class BillBoardRenderItemOfTW extends UISprite
   {
      
      public var mingCiValue:Label;
      
      public var xingMing:Label;
      
      public var lianSheng:Label;
      
      public var fangShouFang:Label;
      
      public function BillBoardRenderItemOfTW()
      {
         super();
         this.addUI();
      }
      
      private function addUI() : void
      {
         this.mingCiValue = new Label("",TextFormatLib.format_0xfff5ce_12px,[FilterLib.glow_0x272727]);
         this.mingCiValue.x = 9;
         this.mingCiValue.y = 1;
         this.addChild(this.mingCiValue);
         this.xingMing = new Label("",TextFormatLib.format_0xfff5ce_12px_center,[FilterLib.glow_0x272727],false);
         this.xingMing.x = 36;
         this.xingMing.y = 1;
         this.xingMing.width = 99;
         this.xingMing.height = 20;
         this.addChild(this.xingMing);
         this.lianSheng = new Label("",TextFormatLib.format_0xfff5ce_12px,[FilterLib.glow_0x272727]);
         this.lianSheng.x = 154;
         this.lianSheng.y = 1;
         this.addChild(this.lianSheng);
         this.fangShouFang = new Label("",TextFormatLib.format_0xff0000_12px,[FilterLib.glow_0x272727]);
         this.fangShouFang.x = 202;
         this.fangShouFang.y = 1;
         this.addChild(this.fangShouFang);
      }
      
      public function defenseStyle() : void
      {
         if(this.fangShouFang)
         {
            this.fangShouFang.defaultTextFormat = TextFormatLib.format_0x00FF00_12px;
         }
      }
      
      public function attackStyle() : void
      {
         if(this.fangShouFang)
         {
            this.fangShouFang.defaultTextFormat = TextFormatLib.format_0xff0000_12px;
         }
      }
      
      private function removeUI() : void
      {
      }
      
      public function reset() : void
      {
         this.mingCiValue.text = "";
         this.xingMing.text = "";
         this.lianSheng.text = "";
         this.fangShouFang.text = "";
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this.removeUI();
      }
   }
}

