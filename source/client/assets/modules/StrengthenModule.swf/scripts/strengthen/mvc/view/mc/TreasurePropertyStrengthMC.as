package strengthen.mvc.view.mc
{
   import flash.display.Sprite;
   import flash.text.TextFieldAutoSize;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.label.Label;
   
   public class TreasurePropertyStrengthMC extends Sprite
   {
      
      private var _propertyName:Label;
      
      private var _propertyBaseValue:Label;
      
      private var _propertyGrowValue:Label;
      
      public function TreasurePropertyStrengthMC(param1:String = "")
      {
         super();
         this._propertyName = new Label(param1,TextFormatLib.format_0x00FF00_12px);
         this._propertyName.autoSize = TextFieldAutoSize.RIGHT;
         this._propertyName.width = 30;
         this.addChild(this._propertyName);
         this._propertyBaseValue = new Label("",TextFormatLib.format_0x00FF00_12px);
         this._propertyBaseValue.x = 85;
         this.addChild(this._propertyBaseValue);
         this._propertyGrowValue = new Label("",TextFormatLib.format_0x00A8FF_12px);
         this._propertyGrowValue.x = 120;
         this.addChild(this._propertyGrowValue);
         this.visible = false;
      }
      
      public function setPropertyData(param1:int, param2:int) : void
      {
         if(param1 <= 0 && param2 <= 0)
         {
            this.visible = false;
            return;
         }
         this.visible = true;
         this._propertyBaseValue.text = param1 == 0 ? "" : String(param1);
         this._propertyGrowValue.text = param2 > 0 ? "+" + param2 : "";
      }
   }
}

