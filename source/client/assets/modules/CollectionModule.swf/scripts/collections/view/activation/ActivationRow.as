package collections.view.activation
{
   import collections.view.SlotUI;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class ActivationRow extends UISprite
   {
      
      public var icon:SlotUI;
      
      public var label:Label;
      
      public var howToGet:Label;
      
      public var quantity:Label;
      
      public var isQualified:Boolean;
      
      public function ActivationRow(slotClaz:Class)
      {
         super();
         this.icon = new slotClaz();
         addChild(this.icon);
         this.label = new Label("Doflamingo-S",TextFormatLib.format_0xff0000_12px);
         this.label.x = 60;
         this.label.y = 0;
         addChild(this.label);
         this.howToGet = new Label("Doflamingo-S",TextFormatLib.format_0xFFED89_12px);
         this.howToGet.width = 160;
         this.howToGet.wordWrap = true;
         this.howToGet.mouseWheelEnabled = false;
         this.howToGet.x = 60;
         this.howToGet.y = 17;
         addChild(this.howToGet);
         this.quantity = new Label("(1/1)",TextFormatLib.format_0x00FF00_16px_right);
         this.quantity.x = 220;
         this.quantity.y = 12;
         addChild(this.quantity);
      }
      
      public function setData(id:int, serverData:Object) : void
      {
         this.icon.setData(id);
         this.label.htmlText = this.getItemName(id);
         this.howToGet.htmlText = decodeURIComponent(decodeURIComponent(this.getHowToGet(id)).replace(/\\n/g,"\n"));
         this.isQualified = serverData.collection[id] >= 1;
         this.quantity.text = StringUtil.substitute(Globalization.getString("collections.20"),serverData.collection[id],1);
         if(this.isQualified)
         {
            this.icon.filters = [];
         }
         else
         {
            this.icon.filters = [FilterLib.enbaleFilter];
         }
      }
      
      protected function getItemName(id:int) : String
      {
         return "";
      }
      
      protected function getHowToGet(id:int) : String
      {
         return "";
      }
   }
}

