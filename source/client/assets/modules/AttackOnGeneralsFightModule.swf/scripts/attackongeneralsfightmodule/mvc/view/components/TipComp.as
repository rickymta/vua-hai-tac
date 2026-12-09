package attackongeneralsfightmodule.mvc.view.components
{
   import attackongeneralsfightmodule.mvc.view.utils.Texture;
   import flash.text.TextFieldAutoSize;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class TipComp extends UISprite
   {
      
      public function TipComp(param1:String, param2:String, param3:String = null, param4:String = null, param5:String = null, param6:String = null, param7:String = null)
      {
         var _loc13_:Label = null;
         var _loc14_:Number = NaN;
         var _loc15_:Number = NaN;
         super();
         this.mouseChildren = false;
         this.mouseEnabled = false;
         var _loc8_:Number = 140;
         var _loc9_:UISkin = addChild(UIManager.getUISkin(Texture.INFO_BG)) as UISkin;
         _loc9_.width = 160;
         var _loc10_:UISprite = addChild(new UISprite()) as UISprite;
         _loc10_.x = _loc10_.y = 10;
         _loc10_.addChild(new Label(param1,TextFormatLib.format_0xFFB932_12px)) as Label;
         var _loc11_:Label = _loc10_.addChild(new Label(param2,TextFormatLib.format_0xFFB932_12px)) as Label;
         _loc11_.x = _loc11_.y = 0;
         _loc11_.autoSize = TextFieldAutoSize.RIGHT;
         _loc11_.width = _loc8_;
         var _loc12_:UISkin = _loc10_.addChild(UIManager.getUISkin(Texture.SPLIT_HORIZONTAL)) as UISkin;
         _loc12_.setSize(_loc8_,2);
         _loc12_.y = 20;
         if(param3)
         {
            _loc13_ = _loc10_.addChild(new Label(Globalization.getString("AttackOnGenerals.24"),TextFormatLib.format_0xFFB932_12px)) as Label;
            _loc13_.y = 24;
            _loc15_ = _loc13_.y + _loc13_.textHeight + 4;
            _loc13_ = _loc10_.addChild(new Label(param3,TextFormatLib.format_0xFFFFFF_12px)) as Label;
            _loc13_.x = 0;
            _loc13_.y = _loc15_;
            _loc13_.wordWrap = true;
            _loc13_.width = _loc8_ + 4;
            _loc15_ = _loc13_.y + _loc13_.textHeight + 6;
            _loc13_ = _loc10_.addChild(new Label(Globalization.getString("AttackOnGenerals.25"),TextFormatLib.format_0xFFB932_12px)) as Label;
            _loc13_.y = _loc15_;
            _loc14_ = _loc13_.textWidth + 4;
            _loc13_ = _loc10_.addChild(new Label(param4,TextFormatLib.format_0xFFFFFF_12px)) as Label;
            _loc13_.x = _loc14_;
            _loc13_.y = _loc15_;
            _loc15_ = _loc13_.y + _loc13_.textHeight + 4;
            _loc13_ = _loc10_.addChild(new Label(Globalization.getString("AttackOnGenerals.26"),TextFormatLib.format_0xFFB932_12px)) as Label;
            _loc13_.y = _loc15_;
            _loc14_ = _loc13_.textWidth + 4;
            _loc13_ = _loc10_.addChild(new Label(param5,TextFormatLib.format_0xFFFFFF_12px)) as Label;
            _loc13_.x = _loc14_;
            _loc13_.y = _loc15_;
         }
         else
         {
            _loc13_ = _loc10_.addChild(new Label(param6,TextFormatLib.format_0xFFB932_12px)) as Label;
            _loc13_.x = 0;
            _loc13_.y = 24;
            _loc15_ = _loc13_.y + _loc13_.textHeight + 4;
            _loc13_ = _loc10_.addChild(new Label(Globalization.getString("AttackOnGenerals.27"),TextFormatLib.format_0xFFB932_12px)) as Label;
            _loc13_.y = _loc15_;
            _loc15_ = _loc13_.y + _loc13_.textHeight + 4;
            _loc13_ = _loc10_.addChild(new Label(param7,TextFormatLib.format_0xFFFFFF_12px)) as Label;
            _loc13_.x = 0;
            _loc13_.y = _loc15_;
            _loc13_.wordWrap = true;
            _loc13_.width = _loc8_ + 4;
         }
         _loc9_.height = _loc13_.y + _loc13_.textHeight + 30;
      }
   }
}

