package cruise.view.mc.component
{
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.RadioButton;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class EffectPane extends UISprite
   {
      
      public var efOpenBtn:RadioButton;
      
      public var efCloseBtn:RadioButton;
      
      public function EffectPane()
      {
         super();
         this.initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:Label = new Label("",TextFormatLib.format_0xFFEDB5_16px,[FilterLib.glow_0x272727]);
         _loc1_.x = 40;
         _loc1_.y = 75;
         _loc1_.htmlText = Globalization.getString("mystreySail.27");
         addChild(_loc1_);
         this.efOpenBtn = new RadioButton(Globalization.getString("mystreySail.28"),TextFormatLib.format_0xffb932_12px);
         this.efOpenBtn.x = 175;
         this.efOpenBtn.y = 77;
         addChild(this.efOpenBtn);
         this.efCloseBtn = new RadioButton(Globalization.getString("mystreySail.29"),TextFormatLib.format_0xffb932_12px);
         this.efCloseBtn.x = 235;
         this.efCloseBtn.y = 77;
         addChild(this.efCloseBtn);
         this.efOpenBtn.gpName = this.efCloseBtn.gpName = "efOpenBtn";
         var _loc2_:Label = new Label("",TextFormatLib.orange_12px_4,[FilterLib.glow_0x272727]);
         _loc2_.x = 28;
         _loc2_.y = 120;
         _loc2_.htmlText = Globalization.getString("mystreySail.30");
         addChild(_loc2_);
      }
      
      public function updateData(param1:Boolean) : void
      {
         this.efOpenBtn.isCheck = param1;
         this.efCloseBtn.isCheck = !param1;
      }
   }
}

