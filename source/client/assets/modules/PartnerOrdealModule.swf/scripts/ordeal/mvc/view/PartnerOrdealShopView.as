package ordeal.mvc.view
{
   import flash.geom.Point;
   import game.data.group.HeroDetailData;
   import game.events.BaseEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import ordeal.mvc.module.PertnerOrdealShopMediator;
   import ordeal.mvc.view.ui.AttackShopUI;
   import ordeal.mvc.view.ui.PrizeExchangeWin;
   import util.Globalization;
   
   public class PartnerOrdealShopView extends PopUpWindow
   {
      
      public static const NAME:String = "ordeal.mvc.view.PartnerOrdealShopView";
      
      public static const PARTNER_EXCHANGE_WIN_NAME:String = "ordeal.mvc.view.win.PARTNER_EXCHANGE_WIN_NAME";
      
      public static const EXCHANGEPRIZE:String = "ORDEAL.MVC.PROXY.EXCHANGEPRIZE";
      
      public var prizeShopWin:AttackShopUI;
      
      private var titleSkin:UISkin;
      
      public var surplusTxt:Label;
      
      public var surplusNum:Label;
      
      public var _exchangeWin:PrizeExchangeWin;
      
      public function PartnerOrdealShopView()
      {
         super(620,480,UIManager.getUISkin("expeditionWin"));
         this.closeBtn.alpha = 0;
         this.titleSkin = UIManager.getUISkin("convertCenter");
         this.titleSkin.x = 234;
         this.titleSkin.y = -25;
         this.addChild(this.titleSkin);
         pane.y += 22;
         pane.x = 10;
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.setSize(601,398);
         _loc1_.y = -6;
         pane.addChild(_loc1_);
         this.surplusTxt = new Label(Globalization.getString("pertnerOrdeal.1"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.surplusTxt.x = 200;
         this.surplusTxt.y = -28;
         pane.addChild(this.surplusTxt);
         this.surplusNum = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.surplusNum.x = 305;
         this.surplusNum.y = -28;
         pane.addChild(this.surplusNum);
         this.prizeShopWin = new AttackShopUI();
         this.prizeShopWin.x = -4;
         this.prizeShopWin.y = -40;
         this.prizeShopWin.exchangeFun = this.exchangeHandler;
         pane.addChild(this.prizeShopWin);
         this._exchangeWin = new PrizeExchangeWin();
         this._exchangeWin.confirmExchange = this.confirmExchangeHandler;
         this.initMediator();
      }
      
      public static function getPrizeInfo() : Array
      {
         var _loc3_:XML = null;
         var _loc4_:Object = null;
         var _loc1_:Array = [];
         var _loc2_:XML = XmlManager.pertner_shop;
         for each(_loc3_ in _loc2_.children())
         {
            _loc4_ = {};
            _loc4_.integral = int(_loc3_.@consumeScore);
            _loc4_.exchangeId = int(_loc3_.@id);
            _loc4_.tempId = int(_loc3_.@itemTempId);
            _loc4_.lv = int(_loc3_.@neeLevel);
            _loc4_.prestige = int(_loc3_.@needPrestige);
            _loc4_.getNum = int(_loc3_.@limitTime);
            _loc4_.canBatch = int(_loc3_.@canBatch);
            _loc1_.push(_loc4_);
         }
         return _loc1_;
      }
      
      private function confirmExchangeHandler(param1:int, param2:Point, param3:int) : void
      {
         this.dispatchEvent(new BaseEvent(EXCHANGEPRIZE,[param1,param2,param3]));
      }
      
      private function exchangeHandler(param1:Object) : void
      {
         var _loc2_:Object = PrizeExchangeWin.getExchangeInfoByExchangeId(param1.exchangeId);
         if(_loc2_.canBatch == 0)
         {
            this.dispatchEvent(new BaseEvent(EXCHANGEPRIZE,[param1.exchangeId,param1.point,1]));
            return;
         }
         if(PopUpCenter.containsWin(PARTNER_EXCHANGE_WIN_NAME))
         {
            PopUpCenter.removePopUp(PARTNER_EXCHANGE_WIN_NAME);
         }
         else
         {
            PopUpCenter.addPopUp(PARTNER_EXCHANGE_WIN_NAME,this._exchangeWin,true,true);
            this._exchangeWin.setExchangeData(param1.exchangeId,int(this.surplusNum.text));
         }
      }
      
      private function initMediator() : void
      {
         AppFacade.instance.registerMediator(new PertnerOrdealShopMediator(this));
      }
      
      public function setData(param1:Array) : void
      {
         this.prizeShopWin.setHonourShopItem(param1);
      }
      
      private function getInviteHerosData(param1:Array) : Array
      {
         var filterReLiveNum:Function = null;
         var filterLevel:Function = null;
         var filterID:Function = null;
         var data:Array = param1;
         filterReLiveNum = function(param1:*, param2:int, param3:Array):Boolean
         {
            return HeroDetailData(param1).rebirthNum > 0;
         };
         filterLevel = function(param1:*, param2:int, param3:Array):Boolean
         {
            return HeroDetailData(param1).rebirthNum == 0 && HeroDetailData(param1).level > 0;
         };
         filterID = function(param1:*, param2:int, param3:Array):Boolean
         {
            return HeroDetailData(param1).rebirthNum == 0 && HeroDetailData(param1).level == 0;
         };
         var reLiveData:Array = data.filter(filterReLiveNum).sortOn("rebirthNum",Array.DESCENDING | Array.NUMERIC);
         var lvData:Array = data.filter(filterLevel).sortOn("level",Array.DESCENDING | Array.NUMERIC);
         var idData:Array = data.filter(filterID).sortOn("hid",Array.DESCENDING | Array.NUMERIC);
         return reLiveData.concat(lvData).concat(idData);
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(PertnerOrdealShopMediator.NAME);
         super.dispose();
      }
   }
}

