package train.map.com
{
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class AutoPathText extends UISprite
   {
      
      private var lbl:Label;
      
      private var isShow:Boolean;
      
      public function AutoPathText()
      {
         super();
         this.mouseChildren = false;
         this.mouseEnabled = false;
         this.lbl = new Label("自动寻路中",TextFormatLib.format_0xFFB932_14px);
         addChild(this.lbl);
         this.visible = false;
      }
      
      public function show() : void
      {
         Object(Core.mainView).uiView.addChild(this);
         this.isShow = true;
         this.reLayout();
      }
      
      public function reLayout() : void
      {
         if(!this.isShow)
         {
            return;
         }
         this.x = Core.stgW - this.width >> 1;
         this.y = Core.stgH * 0.4 >> 0;
      }
      
      public function hide() : void
      {
         if(!this.isShow)
         {
            return;
         }
         this.isShow = false;
         this.parent && this.parent.removeChild(this);
      }
   }
}

