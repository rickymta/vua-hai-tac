package christmas2013module.mvc.view.components
{
   import flash.display.SimpleButton;
   import game.manager.AssetManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class ExpendComp extends UISprite
   {
      
      private var _label:Label;
      
      public function ExpendComp(param1:String, param2:String, param3:String, param4:Number, param5:Number)
      {
         super();
         var _loc6_:SimpleButton = addChild(AssetManager.getObject(param1) as SimpleButton) as SimpleButton;
         _loc6_.name = param2;
         this._label = addChild(new Label("",TextFormatLib.format_0x00FF00_12px)) as Label;
         this._label.htmlText = param3;
         this._label.x = param4;
         this._label.y = param5;
      }
      
      public function get label() : Label
      {
         return this._label;
      }
   }
}

