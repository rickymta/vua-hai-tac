package mmo.ui.control.textTips
{
   import flash.filters.GlowFilter;
   import flash.text.TextFormat;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class ImgAndTextTipsView extends UISprite
   {
      
      public static const ICON_SIZE:int = 24;
      
      private var _icon:Icon;
      
      private var _textLabel:Label;
      
      public function ImgAndTextTipsView(param1:String, param2:String, param3:TextFormat, param4:GlowFilter)
      {
         super();
         this.mouseEnabled = false;
         this.mouseChildren = false;
         this._icon = new Icon();
         this._icon.setData(param1);
         this.addChild(this._icon);
         this._textLabel = new Label(param2,param3,[param4]);
         this._textLabel.htmlText = param2;
         this._textLabel.x = ICON_SIZE;
         this._textLabel.y = ICON_SIZE - this._textLabel.height >> 1;
         this.addChild(this._textLabel);
      }
   }
}

