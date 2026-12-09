package copy.ui.copyGroup
{
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class AwardLabelUI extends UISprite
   {
      
      private var _bg:UISkin;
      
      private var _label:Label;
      
      public var labelValue:Label;
      
      public function AwardLabelUI(param1:String, param2:int = 108, param3:int = 32, param4:String = "label_money", param5:TextFormat = null, param6:TextFormat = null)
      {
         super();
         this._bg = UIManager.getUISkin(param4);
         this._bg.width = param2;
         this.addChild(this._bg);
         this._label = new Label(param1,TextFormatLib.format_Verdana_0xFFB932_12px);
         if(param5)
         {
            this._label.textColor = int(param5.color);
         }
         this._label.x = 2;
         this._label.y = 1;
         this.addChild(this._label);
         param5 = param6;
         this.labelValue = new Label("",null,null,true);
         this.labelValue.defaultTextFormat = param5 || TextFormatLib.format_Verdana_0xFFFFFF_12px;
         this.labelValue.x = this._label.x + this._label.width;
         this.labelValue.y = 1;
         this.labelValue.autoSize = "center";
         this.labelValue.width = param2 - param3;
         this.addChild(this.labelValue);
      }
   }
}

