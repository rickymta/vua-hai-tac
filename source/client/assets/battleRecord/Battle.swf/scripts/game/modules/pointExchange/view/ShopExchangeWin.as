package game.modules.pointExchange.view
{
   import game.manager.UIManager;
   import game.modules.pointExchange.exchangeManager.ExchangeConfig;
   import game.modules.pointExchange.mediator.ShopExchangeMediator;
   import game.modules.pointExchange.view.mc.PlayShopExchangeUI;
   import game.modules.pointExchange.view.mc.PlayShopTreeUI;
   import game.modules.pointExchange.view.mc.ShopExchangeUI;
   import game.mvc.AppFacade;
   import game.xmlParsers.activity.shopExchange.ShopExchangeXmlManager;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class ShopExchangeWin extends PopUpWindow
   {
      
      public static const EXCHANGE_WIN_NAME:String = "game.modules.pointExchange.ShopExchangeWinName";
      
      private static const _WIDTH:int = 625;
      
      private static const _HEIGHT:int = 510;
      
      private var _shopWinType:String;
      
      private var _myPoint:int;
      
      private var _heroPoint:int = 0;
      
      public var shopExchangeUI:ShopExchangeUI;
      
      public var exchangeDetailWin:ShopExchangeDetailWin;
      
      public var exchangeFun:Function;
      
      public function ShopExchangeWin()
      {
         super(_WIDTH,_HEIGHT);
         this.isLive = false;
         this.exchangeDetailWin = new ShopExchangeDetailWin();
         AppFacade.instance.registerMediator(new ShopExchangeMediator(this));
      }
      
      private function exchangeHandler(param1:Object) : void
      {
         var _loc2_:Object = ShopExchangeXmlManager.getExchangeInfoByExchangeId(param1.exchangeId,this._shopWinType);
         if(_loc2_.canBatch == 0)
         {
            this.exchangeFun && this.exchangeFun(param1.exchangeId,param1.point,1);
            return;
         }
         if(PopUpCenter.containsWin(EXCHANGE_WIN_NAME))
         {
            PopUpCenter.removePopUp(EXCHANGE_WIN_NAME);
         }
         else
         {
            PopUpCenter.addPopUp(EXCHANGE_WIN_NAME,this.exchangeDetailWin,true,true);
            this.exchangeDetailWin.setExchangeData(param1.exchangeId,this._myPoint,this._shopWinType,this._heroPoint);
         }
      }
      
      public function initUI(param1:String) : void
      {
         this._shopWinType = param1;
         if(this._shopWinType == ExchangeConfig.BLOOD_STAR_SHOP)
         {
            this.setTitleImageData(UIManager.getUISkin("bloodStarShopTitle").bitmapData);
            this.shopExchangeUI = new ShopExchangeUI(this._shopWinType);
         }
         else if(this._shopWinType == ExchangeConfig.CARD_SHOP)
         {
            this.setTitleImageData(UIManager.getUISkin("cardShopTitle").bitmapData);
            this.shopExchangeUI = new PlayShopExchangeUI(this._shopWinType);
         }
         else if(this._shopWinType == ExchangeConfig.WORLD_TREE_SHOP)
         {
            this.setTitleImageData(UIManager.getUISkin("worldTreeShopTitle").bitmapData);
            this.shopExchangeUI = new PlayShopTreeUI(this._shopWinType);
         }
         else if(this._shopWinType == ExchangeConfig.BOAT_BATTLE_SHOP)
         {
            this.setTitleImageData(UIManager.getUISkin("bloodStarShopTitle").bitmapData);
            this.shopExchangeUI = new ShopExchangeUI(this._shopWinType);
         }
         else if(this._shopWinType == ExchangeConfig.PIRATE_ARENA_SHOP)
         {
            this.setTitleImageData(UIManager.getUISkin("bloodStarShopTitle").bitmapData);
            this.shopExchangeUI = new ShopExchangeUI(this._shopWinType);
         }
         else if(this._shopWinType == ExchangeConfig.SWEEPSTAKE_SHOP)
         {
            this.height = 385;
            this.setTitleImageData(UIManager.getUISkin("bloodStarShopTitle").bitmapData);
            this.shopExchangeUI = new ShopExchangeUI(this._shopWinType,600,35,true);
         }
         this.titleBmp.y = -15;
         pane.addChild(this.shopExchangeUI);
         this.shopExchangeUI.exchangeFun = this.exchangeHandler;
      }
      
      public function updateStarPoint(param1:Array) : void
      {
         var _loc2_:Number = NaN;
         this._myPoint = 0;
         for each(_loc2_ in param1)
         {
            this._myPoint += _loc2_;
         }
         if(this._shopWinType == ExchangeConfig.BLOOD_STAR_SHOP)
         {
            this.shopExchangeUI.myPoint.htmlText = StringUtil.substitute(Globalization.getString("activity.103"),param1[0]);
         }
         else if(this._shopWinType == ExchangeConfig.CARD_SHOP)
         {
            this.shopExchangeUI.myPoint.htmlText = StringUtil.substitute(Globalization.getString("activity.69"),param1[0]);
            PlayShopExchangeUI(this.shopExchangeUI).unBindPoint.htmlText = StringUtil.substitute(Globalization.getString("activity.70"),param1[1]);
         }
         else if(this._shopWinType == ExchangeConfig.WORLD_TREE_SHOP)
         {
            this.shopExchangeUI.myPoint.htmlText = StringUtil.substitute(Globalization.getString("activity.89"),param1[0]);
            PlayShopTreeUI(this.shopExchangeUI).heroPoint.htmlText = StringUtil.substitute(Globalization.getString("composite.9"),param1[1]);
            this._heroPoint = param1[1];
         }
         else if(this._shopWinType == ExchangeConfig.BOAT_BATTLE_SHOP)
         {
            this.shopExchangeUI.myPoint.htmlText = StringUtil.substitute(Globalization.getString("activity.107"),param1[0]);
         }
         else if(this._shopWinType == ExchangeConfig.PIRATE_ARENA_SHOP)
         {
            this.shopExchangeUI.myPoint.htmlText = StringUtil.substitute(Globalization.getString("activity.114"),param1[0]);
         }
         else if(this._shopWinType == ExchangeConfig.SWEEPSTAKE_SHOP)
         {
            this.shopExchangeUI.myPoint.htmlText = StringUtil.substitute(Globalization.getString("sweepStakes.1"),param1[0]);
         }
         this.exchangeDetailWin.close();
      }
      
      override public function close() : void
      {
         this.exchangeDetailWin.isLive = false;
         this.exchangeDetailWin.close();
         super.close();
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(ShopExchangeMediator.NAME);
      }
   }
}

