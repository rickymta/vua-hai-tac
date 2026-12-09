package depositplanmodule.mvc.view.components
{
   import depositplanmodule.mvc.model.DataProxy;
   import depositplanmodule.mvc.model.vo.FundVO;
   import depositplanmodule.mvc.view.utils.GL;
   import depositplanmodule.mvc.view.utils.Texture;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ButtonModel;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.ChineseString;
   
   public class DetailComp extends PopUpWindow
   {
      
      public static const NAME:String = "depositplanmodule.mvc.view.components.DetailComp";
      
      public static const BTN_RECHARGE:String = "btnRecharge";
      
      public static const BTN_BUY:String = "btnBuy";
      
      public static const BTN_CONFIRM:String = "btnConfirm";
      
      private var _fundName:Label;
      
      private var _price:Label;
      
      private var _priceGold:UISkin;
      
      private var _finallyReturn:Label;
      
      private var _finallyReturnGold:UISkin;
      
      private var _income:Label;
      
      private var _vipLevel:Label;
      
      private var _returnCycle:Label;
      
      private var _data:FundVO;
      
      public function DetailComp(param1:FundVO, param2:Boolean)
      {
         var _loc9_:Button = null;
         var _loc10_:Button = null;
         var _loc11_:Button = null;
         super(240,300);
         this._data = param1;
         isLive = false;
         title = GL.DETAIL;
         var _loc3_:UISkin = addChild(UIManager.getUISkin(Texture.PANE_BG_LIGHT)) as UISkin;
         _loc3_.x = 7;
         _loc3_.y = 30;
         _loc3_.setSize(224,215);
         this._fundName = addChild(new Label(this._data.name,TextFormatLib.format_0xffed89_14px)) as Label;
         this._fundName.x = 24;
         this._fundName.y = 54;
         var _loc4_:Label = addChild(new Label(GL.PRICE + ":",TextFormatLib.format_0xffb932_12px)) as Label;
         _loc4_.x = 24;
         this._price = addChild(new Label(String(this._data.gold),TextFormatLib.format_verdana_0xFFF600_12px)) as Label;
         this._price.x = _loc4_.x + _loc4_.textWidth + 6;
         this._priceGold = addChild(UIManager.getUISkin(Texture.GOLD)) as UISkin;
         this._priceGold.x = this._price.x + this._price.textWidth + 6;
         _loc4_.y = this._price.y = this._priceGold.y = 88;
         var _loc5_:Label = addChild(new Label(GL.FINALLY_RETURN + ":",TextFormatLib.format_0xffb932_12px)) as Label;
         _loc5_.x = 24;
         this._finallyReturn = addChild(new Label(String(this._data.returnAllGold),TextFormatLib.format_verdana_0xFFF600_12px)) as Label;
         this._finallyReturn.x = _loc5_.x + _loc5_.textWidth + 6;
         this._finallyReturnGold = addChild(UIManager.getUISkin(Texture.GOLD)) as UISkin;
         this._finallyReturnGold.x = this._finallyReturn.x + this._finallyReturn.textWidth + 6;
         _loc5_.y = this._finallyReturn.y = this._finallyReturnGold.y = 112;
         var _loc6_:Label = addChild(new Label(GL.INCOME + ":",TextFormatLib.format_0xffb932_12px)) as Label;
         _loc6_.x = 26;
         this._income = addChild(new Label(this._data.income + "%",TextFormatLib.format_verdana_0xffed89_12px)) as Label;
         this._income.x = _loc6_.x + _loc6_.textWidth + 6;
         _loc6_.y = this._income.y = 137;
         var _loc7_:Label = addChild(new Label(GL.VIP_LEVEL + ":",TextFormatLib.format_0xffb932_12px)) as Label;
         _loc7_.x = 24;
         this._vipLevel = addChild(new Label(this._data.vipInfo,TextFormatLib.format_verdana_0xffed89_12px)) as Label;
         this._vipLevel.x = _loc7_.x + _loc7_.textWidth + 6;
         _loc7_.y = this._vipLevel.y = 161;
         var _loc8_:Label = addChild(new Label(GL.RETURN_CYCLE + ":",TextFormatLib.format_0xffb932_12px)) as Label;
         _loc8_.x = 24;
         this._returnCycle = addChild(new Label(this._data.info,TextFormatLib.format_verdana_0xffed89_12px)) as Label;
         this._returnCycle.x = _loc8_.x + _loc8_.textWidth + 6;
         _loc8_.y = this._returnCycle.y = 185;
         this._returnCycle.width = 135;
         this._returnCycle.wordWrap = true;
         _loc3_.setSize(224,this._returnCycle.y + this._returnCycle.textHeight);
         setSize(240,_loc3_.y + _loc3_.height + 40);
         if(param2)
         {
            _loc9_ = addChild(new Button(GL.BUY,TextFormatLib.format_0xFFB932_14px,70,UIManager.getMultiUISkin(Texture.BUTTON_BIG))) as Button;
            _loc10_ = addChild(new Button(GL.RECHARGE,TextFormatLib.format_0xFFB932_14px,70,UIManager.getMultiUISkin(Texture.BUTTON_BIG_RED))) as Button;
            _loc9_.x = 40;
            _loc9_.y = height - _loc9_.height - 7;
            _loc9_.name = BTN_BUY;
            _loc10_.x = 126;
            _loc10_.y = height - _loc10_.height - 7;
            _loc10_.name = BTN_RECHARGE;
         }
         else
         {
            _loc11_ = addChild(new Button(GL.CONFIRM,null,80)) as Button;
            _loc11_.x = 75;
            _loc11_.y = height - _loc11_.height - 8;
            _loc11_.name = BTN_CONFIRM;
         }
         addEventListener(MouseEvent.CLICK,this.onClickHandler);
      }
      
      private function onClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:ButtonModel = null;
         var _loc3_:String = null;
         var _loc4_:DataProxy = null;
         if(param1.target is ButtonModel)
         {
            _loc2_ = param1.target as ButtonModel;
            _loc4_ = AppFacade.instance.retrieveProxy(DataProxy.NAME) as DataProxy;
            switch(_loc2_.name)
            {
               case BTN_BUY:
                  _loc3_ = _loc4_.openSendCheck(this._data);
                  if(_loc3_)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":_loc3_,
                        "textFormat":TextFormatLib.format_0x00FF00_14px
                     });
                  }
                  else
                  {
                     PopUpCenter.addPopUp(SendComp.NAME,new SendComp(this._data,_loc4_.dataVO.max - _loc4_.dataVO.purchased,ChineseString.numFloorToString(MainData.getInstance().userData.gold_num,100000)),true,true);
                  }
                  close();
                  break;
               case BTN_RECHARGE:
                  AppFacade.instance.sendNotification(NoticeConst.CHARGEGOLD_QUEST);
                  break;
               case BTN_CONFIRM:
                  close();
            }
         }
      }
   }
}

