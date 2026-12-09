package depositplanmodule.mvc.view.components
{
   import depositplanmodule.mvc.model.ServiceProxy;
   import depositplanmodule.mvc.model.vo.HadFundVO;
   import depositplanmodule.mvc.view.utils.GL;
   import depositplanmodule.mvc.view.utils.Texture;
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   
   public class ReturnGoldComp extends PopUpWindow
   {
      
      public static const NAME:String = "depositplanmodule.mvc.view.components.ReturnGoldComp";
      
      public static const BTN_CONFIRM:String = "btnConfirm";
      
      public static const BTN_CANCEL:String = "btnCancel";
      
      private var _addH:Number = 0;
      
      private var _data:HadFundVO;
      
      public function ReturnGoldComp(param1:HadFundVO)
      {
         var _loc2_:int = 0;
         var _loc6_:UISprite = null;
         var _loc7_:Label = null;
         var _loc8_:UISkin = null;
         var _loc9_:Label = null;
         var _loc10_:Label = null;
         this._data = param1;
         _loc2_ = int(this._data.canReturns.length);
         if(_loc2_ > 2)
         {
            this._addH = (_loc2_ - 2) * 32;
         }
         super(336,246 + this._addH);
         isLive = false;
         setTitleImageData(UIManager.getUISkin(Texture.TITLE_PROMPT).bitmapData,-10);
         var _loc3_:UISkin = addChild(UIManager.getUISkin(Texture.PANE_BG_LIGHT)) as UISkin;
         _loc3_.x = 7;
         _loc3_.y = 30;
         _loc3_.setSize(322,177 + this._addH);
         var _loc4_:Label = addChild(new Label("",TextFormatLib.format_0xFFD800_14)) as Label;
         _loc4_.x = 14;
         _loc4_.y = 48;
         _loc4_.width = 306;
         _loc4_.autoSize = TextFieldAutoSize.CENTER;
         _loc4_.htmlText = StringUtil.substitute(GL.YOU_BUY_FUND,"<font color=\'#FFFFFF\'>" + this._data.fund.name + "</font>");
         var _loc5_:UISkin = addChild(UIManager.getUISkin(Texture.LINE2)) as UISkin;
         _loc5_.setSize(306,2);
         _loc5_.x = 14;
         _loc5_.y = 75;
         var _loc11_:int = 0;
         while(_loc11_ < _loc2_)
         {
            _loc6_ = addChild(new UISprite()) as UISprite;
            _loc7_ = _loc6_.addChild(new Label(StringUtil.substitute(GL.PHASE_RETURN,this._data.canReturns[_loc11_] + 1),TextFormatLib.format_0xffed89_14px)) as Label;
            _loc8_ = _loc6_.addChild(UIManager.getUISkin(Texture.TEXT_BG_11)) as UISkin;
            _loc8_.x = _loc7_.textWidth + 6;
            _loc8_.y = -1;
            _loc8_.setSize(82,22);
            _loc9_ = _loc6_.addChild(new Label(String(this._data.fund.returnGold[this._data.canReturns[_loc11_]][1] * this._data.num),TextFormatLib.format_0xFFF600_14px)) as Label;
            _loc9_.x = _loc8_.x;
            _loc9_.y = 0;
            _loc9_.width = _loc8_.width;
            _loc9_.autoSize = TextFieldAutoSize.CENTER;
            _loc10_ = _loc6_.addChild(new Label(GL.GOLD,TextFormatLib.format_0xffed89_14px)) as Label;
            _loc10_.x = _loc8_.x + _loc8_.width + 4;
            _loc6_.x = 336 - _loc6_.width >> 1;
            _loc6_.y = 95 + _loc11_ * 32;
            _loc11_++;
         }
         var _loc12_:Label = addChild(new Label("",TextFormatLib.format_0xFFB932_14px)) as Label;
         _loc12_.htmlText = StringUtil.substitute(GL.CONFIRM_RECEIVE,"<font color=\'#FFFFFF\'>" + this._data.nowCanReturn + "</font>");
         _loc12_.x = 336 - _loc12_.width >> 1;
         _loc12_.y = 160 + this._addH;
         var _loc13_:Button = addChild(new Button(GL.CONFIRM,null,80)) as Button;
         _loc13_.x = 78;
         _loc13_.y = 208 + this._addH;
         _loc13_.name = BTN_CONFIRM;
         var _loc14_:Button = addChild(new Button(GL.CANCEL,null,80)) as Button;
         _loc14_.x = 192;
         _loc14_.y = 208 + this._addH;
         _loc14_.name = BTN_CANCEL;
         addEventListener(MouseEvent.CLICK,this.onClickHandler);
      }
      
      private function onClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:Button = null;
         var _loc3_:ServiceProxy = null;
         if(param1.target is Button)
         {
            _loc2_ = param1.target as Button;
            switch(_loc2_.name)
            {
               case BTN_CONFIRM:
                  _loc3_ = AppFacade.instance.retrieveProxy(ServiceProxy.NAME) as ServiceProxy;
                  _loc3_.returnGold(this._data.orderID,this._data.nowCanReturn);
                  close();
                  break;
               case BTN_CANCEL:
                  close();
            }
         }
      }
   }
}

