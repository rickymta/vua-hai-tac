package mmo.ui.control.menu
{
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.ItemRender;
   import mmo.ui.control.label.Label;
   
   public class MenuItemRender extends ItemRender
   {
      
      private var label:Label;
      
      public function MenuItemRender()
      {
         super();
         this.label = new Label("",TextFormatLib.white_12px);
         addChild(this.label);
      }
      
      override public function setData(param1:Object, param2:Array = null) : void
      {
         this.label.text = param1.toString();
      }
   }
}

