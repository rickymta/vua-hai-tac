package blacksmith.mc
{
   import flash.display.Sprite;
   import flash.text.TextFormat;
   import game.items.SealInfo;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class SealTransferLayerMC extends Sprite
   {
      
      private var _propertyLayer:int;
      
      private var _text2:Label;
      
      private var _text3:Label;
      
      private var _star:UISkin;
      
      public var maxLabel:Label;
      
      private var _tfFFb932:TextFormat;
      
      private var _tfFcff00:TextFormat;
      
      private var _tfDe23aa:TextFormat;
      
      public function SealTransferLayerMC(param1:int, param2:Boolean = false)
      {
         var _loc3_:Label = null;
         super();
         this._propertyLayer = param1;
         this._tfFFb932 = TextFormatLib.format_0xFFB932_12px;
         this._tfFcff00 = TextFormatLib.format_0xfcff00_12px;
         this._tfDe23aa = TextFormatLib.format_0xDE23AA_12px;
         this._text2 = new Label("",TextFormatLib.format_0xFFB932_12px);
         this.addChild(this._text2);
         this._text3 = new Label("",TextFormatLib.format_0xFFF600_12px);
         this.addChild(this._text3);
         this._text3.visible = false;
         this._star = UIManager.getUISkin("star");
         this._star.y = -2;
         this.addChild(this._star);
         this._star.visible = false;
         this.maxLabel = new Label(Globalization.getString("infoMc.69"),TextFormatLib.format_0xfcff00_12px);
         this.addChild(this.maxLabel);
         this.maxLabel.visible = false;
         if(param2)
         {
            _loc3_ = new Label(StringUtil.substitute(Globalization.getString("treasureSmith.9"),param1),TextFormatLib.format_0xFFB932_12px);
            this.addChild(_loc3_);
            this._text2.x = _loc3_.width + 2;
            this._text3.x = 156;
            this._star.x = 172;
         }
         else
         {
            this._text3.x = 116;
            this._star.x = 132;
         }
         this.maxLabel.x = this._star.x + this._star.width - 2;
      }
      
      private function parseColor(param1:uint, param2:int) : String
      {
         var _loc3_:int = int(SealInfo.getSealInfoColorByQuality(param1,param2));
         return "#" + _loc3_.toString(16);
      }
      
      public function showProperty(param1:int, param2:String = "", param3:int = 0, param4:int = 0, param5:Boolean = false) : void
      {
         var _loc6_:String = null;
         switch(param1)
         {
            case 0:
               this._text2.visible = true;
               this._text3.visible = true;
               this._star.visible = true;
               this._text2.defaultTextFormat = this._tfFFb932;
               _loc6_ = this.parseColor(param3,param4);
               this._text2.htmlText = "<font color=\'" + _loc6_ + "\'>" + param2 + "</font>";
               this._text3.text = String(param3);
               this._text3.x = this._star.x - this._text3.width + 4;
               if(this.maxLabel)
               {
                  this.maxLabel.visible = param3 >= param4 ? true : false;
               }
               break;
            case 1:
               this._text2.defaultTextFormat = param5 ? this._tfFcff00 : this._tfDe23aa;
               this._text2.text = param5 ? Globalization.getString("treasureSmith.11") : Globalization.getString("treasureSmith.12");
               this._text3.visible = false;
               this._star.visible = false;
               this.maxLabel.visible = false;
               break;
            case 2:
               this._text2.visible = true;
               this._text2.defaultTextFormat = this._tfDe23aa;
               this._text2.text = Globalization.getString("treasureSmith.13");
               this._text3.visible = false;
               this._star.visible = false;
               this.maxLabel.visible = false;
               break;
            default:
               this._text2.visible = false;
               this._text3.visible = false;
               this._star.visible = false;
         }
      }
      
      public function get propertyLayer() : int
      {
         return this._propertyLayer;
      }
   }
}

