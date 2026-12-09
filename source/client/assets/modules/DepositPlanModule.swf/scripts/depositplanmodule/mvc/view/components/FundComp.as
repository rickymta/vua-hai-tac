package depositplanmodule.mvc.view.components
{
   import depositplanmodule.mvc.model.vo.FundVO;
   import depositplanmodule.mvc.view.utils.GL;
   import depositplanmodule.mvc.view.utils.Texture;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   
   public class FundComp extends UISprite
   {
      
      private var _data:FundVO;
      
      public function FundComp(param1:FundVO, param2:Boolean)
      {
         var _loc4_:UISkin = null;
         var _loc5_:UISkin = null;
         super();
         this._data = param1;
         addChild(UIManager.getUISkin(Texture.FUND + this._data.id)) as UISkin;
         var _loc3_:UISprite = addChild(new UISprite()) as UISprite;
         _loc3_.x = 42;
         _loc3_.y = 40;
         var _loc6_:int = this._data.income.length;
         var _loc7_:int = 0;
         while(_loc7_ < _loc6_)
         {
            _loc4_ = _loc3_.addChild(UIManager.getUISkin(Texture.NUM + this._data.income.charAt(_loc7_))) as UISkin;
            if(_loc7_)
            {
               _loc5_ = _loc3_.getChildAt(_loc7_ - 1) as UISkin;
               _loc4_.x = _loc5_.x + _loc5_.width - (_loc5_.width >> 1) + 2;
            }
            _loc7_++;
         }
         _loc3_.x = _loc3_.x - _loc3_.width + 10;
         var _loc8_:Label = addChild(new Label("",TextFormatLib.format_0xFFB932_12px)) as Label;
         _loc8_.x = 0;
         _loc8_.y = 209;
         _loc8_.htmlText = StringUtil.substitute(GL.FUND_INFO,this._data.gold,this._data.returnGold[this._data.returnGold.length - 1][0],this._data.returnAllGold);
         _loc8_.x = (this.width - _loc8_.textWidth >> 1) + 4;
         var _loc9_:Button = addChild(new Button(GL.BUY,null,60)) as Button;
         _loc9_.x = 26;
         _loc9_.name = DepositPlanComp.BTN_BUY;
         _loc9_.enabled = param2;
         var _loc10_:Button = addChild(new Button(GL.DETAIL,null,60)) as Button;
         _loc10_.x = 100;
         _loc10_.y = _loc9_.y = 248;
         _loc10_.name = DepositPlanComp.BTN_DETAIL;
      }
      
      public function get data() : FundVO
      {
         return this._data;
      }
   }
}

