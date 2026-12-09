package depositplanmodule.mvc.view.components
{
   import depositplanmodule.mvc.model.vo.HadFundVO;
   import depositplanmodule.mvc.view.utils.GL;
   import depositplanmodule.mvc.view.utils.Texture;
   import flash.text.TextFieldAutoSize;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   
   public class HadFundComp extends UISprite
   {
      
      private var _data:HadFundVO;
      
      public function HadFundComp(param1:HadFundVO)
      {
         super();
         this._data = param1;
         addChild(UIManager.getUISkin(Texture.SC_LINE)) as UISkin;
         var _loc2_:UISprite = addChild(new UISprite()) as UISprite;
         _loc2_.x = 0;
         _loc2_.y = 2;
         var _loc3_:Label = _loc2_.addChild(new Label(this._data.fund.name,TextFormatLib.format_0xFFB932_12px)) as Label;
         _loc3_.x = 0;
         _loc3_.y = 0;
         _loc3_.width = 82;
         _loc3_.autoSize = TextFieldAutoSize.CENTER;
         var _loc4_:Label = _loc2_.addChild(new Label(this._data.num + GL.UNIT,TextFormatLib.format_0xFFB932_12px)) as Label;
         _loc4_.x = 85;
         _loc4_.y = 0;
         _loc4_.width = 70;
         _loc4_.autoSize = TextFieldAutoSize.CENTER;
         var _loc5_:Label = _loc2_.addChild(new Label(GL.num(this._data.fund.returnAllGold * this._data.num),TextFormatLib.format_0xFFF600_12px)) as Label;
         _loc5_.x = 158;
         _loc5_.y = 0;
         _loc5_.width = 75;
         _loc5_.autoSize = TextFieldAutoSize.CENTER;
         var _loc6_:Label = _loc2_.addChild(new Label(GL.num(this._data.returnedGold),TextFormatLib.format_0xFFF600_12px)) as Label;
         _loc6_.x = 236;
         _loc6_.y = 0;
         _loc6_.width = 71;
         _loc6_.autoSize = TextFieldAutoSize.CENTER;
         var _loc7_:Label = _loc2_.addChild(new Label("",TextFormatLib.format_0xFFF600_12px)) as Label;
         _loc7_.x = 310;
         _loc7_.y = 0;
         var _loc11_:String = this._data.nextCanReturnInfo;
         var _loc12_:String = String(this._data.nextCanReturn);
         if(this._data.nextCanReturn > 0 && _loc11_.indexOf(_loc12_) == 0)
         {
            _loc11_ = GL.num(this._data.nextCanReturn) + _loc11_.substr(_loc12_.length);
         }
         _loc7_.htmlText = _loc11_;
         _loc7_.width = 113;
         _loc7_.autoSize = TextFieldAutoSize.CENTER;
         var _loc8_:Label = _loc2_.addChild(new Label(GL.num(this._data.nowCanReturn),TextFormatLib.format_0xFFF600_12px)) as Label;
         _loc8_.x = 426;
         _loc8_.y = 0;
         _loc8_.width = 74;
         _loc8_.autoSize = TextFieldAutoSize.CENTER;
         var _loc9_:Button = _loc2_.addChild(new Button(GL.RECEIVE,TextFormatLib.format_0xFFB932_12px,48,UIManager.getMultiUISkin(Texture.BUTTON_SMALL_RED))) as Button;
         _loc9_.x = 508;
         _loc9_.y = -1;
         _loc9_.setTextOffset(0,-2);
         _loc9_.name = DepositPlanReturnComp.BTN_RECEIVE;
         if(this._data.nowCanReturn == 0)
         {
            _loc9_.enabled = false;
         }
         var _loc10_:Button = _loc2_.addChild(new Button(GL.DETAIL,TextFormatLib.format_0xFFB932_12px,48,UIManager.getMultiUISkin(Texture.BUTTON_SMALL_RED))) as Button;
         _loc10_.x = 562;
         _loc10_.y = -1;
         _loc10_.setTextOffset(0,-2);
         _loc10_.name = DepositPlanReturnComp.BTN_DETAIL;
      }
      
      public function get data() : HadFundVO
      {
         return this._data;
      }
   }
}

