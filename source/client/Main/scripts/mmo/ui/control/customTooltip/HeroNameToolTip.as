package mmo.ui.control.customTooltip
{
   import flash.text.TextField;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   
   public class HeroNameToolTip extends AbToolTipContainer
   {
      
      private var label:TextField;
      
      public function HeroNameToolTip(param1:UISkin = null)
      {
         if(param1 == null)
         {
            bgSkin = UIManager.getUISkin("info_bg");
         }
         else
         {
            bgSkin = param1;
         }
         super(bgSkin);
         this.mouseEnabled = false;
         this.mouseChildren = false;
         this.filters = [FilterLib.drop_shadow];
         this.label = new TextField();
         this.addChild(this.label);
         this.label.defaultTextFormat = TextFormatLib.white_12px;
         this.label.filters = [FilterLib.glow_soft];
         this.label.x = 7;
         this.label.y = 7;
         this.label.autoSize = "left";
         this.setText("");
      }
      
      override public function show(param1:Object = null) : void
      {
         if(param1 != null && param1.toString() != null)
         {
            this.setText(param1.toString());
         }
      }
      
      public function setText(param1:String) : void
      {
         this.label.wordWrap = false;
         this.label.multiline = false;
         this.label.text = param1;
         var _loc2_:TextFormat = this.label.defaultTextFormat;
         if(this.label.transform.pixelBounds.width >= 180)
         {
            this.label.width = 180;
            this.label.wordWrap = true;
            this.label.multiline = true;
            _loc2_.leading = 2;
         }
         else
         {
            _loc2_.leading = 0;
         }
         this.label.setTextFormat(_loc2_);
         this.label.htmlText = param1;
         if(bgSkin)
         {
            this.bgSkin.setSize(this.label.width + 15,this.label.height + 15);
         }
      }
   }
}

