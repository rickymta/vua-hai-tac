package mmo.ui.control.customTooltip
{
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.toolTip.ToolTip;
   
   public class SingleTextToolTipContent extends AbToolTipContainer
   {
      
      private var lable:Label;
      
      private var tip:ToolTip;
      
      public function SingleTextToolTipContent(param1:UISkin = null)
      {
         super(param1);
         if(this.bgSkin)
         {
            this.bgSkin.visible = false;
         }
         this.tip = new ToolTip("");
         this.addChild(this.tip);
      }
      
      override public function show(param1:Object = null) : void
      {
         if(param1 != null && param1.toString() != null)
         {
            this.tip.parent && this.tip.setText(param1.toString());
         }
      }
   }
}

