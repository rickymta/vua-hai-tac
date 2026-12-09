package game.modules.user.view.HeroInfoBoard.heroInfoPanel.propertyInfo
{
   import flash.text.TextFormat;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.customTooltip.AbToolTipContainer;
   import mmo.ui.control.label.Label;
   
   public class SingleToolTip extends AbToolTipContainer
   {
      
      private var label:Label;
      
      public function SingleToolTip(param1:UISkin = null)
      {
         super(param1);
         this.label = new Label("");
         var _loc2_:TextFormat = new TextFormat();
         _loc2_.color = 16711680;
         this.label.defaultTextFormat = _loc2_;
         this.addChild(this.label);
         this.label.x = 3;
         this.label.y = 3;
      }
      
      override public function show(param1:Object = null) : void
      {
         if(param1)
         {
            this.label.text = param1.toString();
            this.resizeBackGroundSize(this.label.width + 6,this.label.height + 6);
         }
      }
   }
}

