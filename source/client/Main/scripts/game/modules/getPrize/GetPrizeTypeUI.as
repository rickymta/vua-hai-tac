package game.modules.getPrize
{
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class GetPrizeTypeUI extends UISprite
   {
      
      private var _bg:UISkin;
      
      private var _typeLabel:Label;
      
      public var typeValue:Label;
      
      public function GetPrizeTypeUI(param1:String)
      {
         super();
         this._bg = UIManager.getUISkin("label_money");
         this._bg.width = 144;
         this._bg.height = 21;
         this.addChild(this._bg);
         this._typeLabel = new Label(param1,TextFormatLib.format_0xffb932_12px);
         this._typeLabel.x = 2;
         this._typeLabel.y = 1;
         this.addChild(this._typeLabel);
         this.typeValue = new Label("",TextFormatLib.format_0xFFFFFF_12px_center,null,true);
         this.typeValue.x = 35;
         this.typeValue.y = 1;
         this.typeValue.autoSize = "center";
         this.typeValue.width = 114;
         this.addChild(this.typeValue);
      }
   }
}

