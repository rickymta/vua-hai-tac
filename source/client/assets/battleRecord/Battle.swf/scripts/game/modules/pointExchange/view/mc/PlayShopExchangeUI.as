package game.modules.pointExchange.view.mc
{
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.shopBuy.ShopBuyTypeConfig;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.ButtonBehavior;
   import util.Globalization;
   
   public class PlayShopExchangeUI extends ShopExchangeUI
   {
      
      private var _buyBtn:Button;
      
      public var unBindPoint:Label;
      
      public function PlayShopExchangeUI(param1:String, param2:int = 600, param3:int = 35)
      {
         super(param1,param2,param3);
         myPoint.x = 120;
         this.unBindPoint = new Label("",TextFormatLib.format_verdana_0xffed89_14px);
         this.unBindPoint.y = 6;
         this.unBindPoint.x = 300;
         this.addChild(this.unBindPoint);
         this._buyBtn = new Button(Globalization.getString("activity.68"),null,80,UIManager.getMultiUISkin("button_big"));
         this._buyBtn.x = 510;
         this._buyBtn.y = 3;
         this.addChild(this._buyBtn);
         var _loc4_:XMLList = XmlManager.getXml("card_config").card_config;
         var _loc5_:int = int(_loc4_.@buyVipLevel);
         this._buyBtn.setToolTip(StringUtil.substitute(Globalization.getString("activity.80"),_loc5_));
         var _loc6_:int = MainData.getInstance().userData.vip;
         ButtonBehavior.setBtnStatus(this._buyBtn,_loc6_ >= _loc5_);
         this._buyBtn.addEventListener(MouseEvent.CLICK,this.onBuyHandler);
      }
      
      private function onBuyHandler(param1:MouseEvent) : void
      {
         if(PopUpCenter.containsWin(ModuleName.KONG_BELLY_SHOP_MODULE))
         {
            AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.KONG_BELLY_SHOP_MODULE,ModuleParams.act_Close));
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.KONG_BELLY_SHOP_MODULE,ModuleParams.act_Open,ShopBuyTypeConfig.BUY_ACTIVITY_WIN,true,true));
         }
      }
   }
}

