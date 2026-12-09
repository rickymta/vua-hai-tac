package scorechangegoods.view
{
   import flash.display.DisplayObject;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.ItemRender;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class ChangeGoodsJifenListItem extends ItemRender
   {
      
      private var nameLabel:DisplayObject;
      
      private var id:int;
      
      public function ChangeGoodsJifenListItem()
      {
         super();
         this.nameLabel = addChild(new Label("",TextFormatLib.format_0x00FF00_12px)) as Label;
         this.mouseChildren = this.mouseEnabled = false;
      }
      
      override public function setData(param1:Object, param2:Array = null) : void
      {
         super.setData(param1);
         (this.nameLabel as Label).htmlText = StringUtil.substitute(Globalization.getString("change.5"),param1.opration,param1.score);
      }
   }
}

