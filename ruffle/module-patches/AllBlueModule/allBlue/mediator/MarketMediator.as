package allBlue.mediator
{
   import allBlue.command.MarketCommand;
   import allBlue.dataManager.AllBlueManager;
   import allBlue.dataManager.MarketManager;
   import allBlue.event.DealEvent;
   import allBlue.proxy.MarketProxy;
   import allBlue.view.MarketWindow;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.items.ItemManager;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MarketMediator extends PirateMediator
   {
      
      public static const NAME:String = "AllBlueMarketMediator";
      
      private var _marketWin:MarketWindow;
      
      public function MarketMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._marketWin = param1 as MarketWindow;
         this._marketWin.showHander = this.showHandler;
         this._marketWin.addEventListener(DealEvent.DEAL_ITEM,this.onDealItemHandler);
         this._marketWin.addEventListener(DealEvent.REFRESH_ITEM,this.onRefreshItemHandler);
      }
      
      private function showHandler(param1:Object) : void
      {
         checkDataAvialable(this.onComplete);
      }
      
      private function onComplete() : void
      {
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData,MainData.getInstance().bagData];
      }
      
      private function onDealItemHandler(param1:DealEvent) : void
      {
         var _loc2_:MarketProxy = facade.retrieveProxy(MarketProxy.NAME) as MarketProxy;
         var _loc3_:int = param1.tempId;
         var _loc4_:int = int(MarketManager.instance.getDealNeedItemInfo(_loc3_)[1]);
         var _loc5_:int = int(ItemManager.getInstance().numItems(_loc3_));
         if(_loc2_.surplusDealNum <= 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":"今日交易次数已用完，交易失败!",
               "textFormat":TextFormatLib.format_0xFFFFFF_14px
            });
            return;
         }
         if(_loc5_ < _loc4_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":"所需材料不足，交易失败!",
               "textFormat":TextFormatLib.format_0xFFFFFF_14px
            });
            return;
         }
         sendNotification(NoticeConst.CS_ALLBLUE_DEAL,_loc3_);
      }
      
      private function onRefreshItemHandler(param1:DealEvent) : void
      {
         var needGold:int = 0;
         var userGold:Number = 0;
         var event:DealEvent = param1;
         var proxy:MarketProxy = facade.retrieveProxy(MarketProxy.NAME) as MarketProxy;
         var totalTimes:int = AllBlueManager.instance.getDealNum();
         var yetTimes:int = totalTimes - proxy.surplusDealNum;
         var baseGold:int = AllBlueManager.instance.getMarketGoldBase();
         var growGold:int = AllBlueManager.instance.getMarketGoldGrow();
         needGold = baseGold + growGold * yetTimes;
         userGold = Number(MainData.getInstance().userData.gold_num);
         PopUpCenter.confirmWin(StringUtil.substitute("花费{0}金币可刷新当前市场的交易物品，是否刷新？",needGold),function():void
         {
            if(needGold > userGold)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":"金币不足，刷新失败!",
                  "textFormat":TextFormatLib.format_0xFFFFFF_14px
               });
               return;
            }
            sendNotification(NoticeConst.CS_ALLBLUE_MARKET_REFRESH);
         },null,0,true);
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new MarketProxy());
         facade.registerCommand(NoticeConst.CS_ALLBLUE_ENTER_MARKET,MarketCommand);
         facade.registerCommand(NoticeConst.CS_ALLBLUE_DEAL,MarketCommand);
         facade.registerCommand(NoticeConst.CS_ALLBLUE_MARKET_REFRESH,MarketCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy(MarketProxy.NAME);
         facade.removeCommand(NoticeConst.CS_ALLBLUE_ENTER_MARKET);
         facade.removeCommand(NoticeConst.CS_ALLBLUE_DEAL);
         facade.removeCommand(NoticeConst.CS_ALLBLUE_MARKET_REFRESH);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.SC_ALLBLUE_ENTER_MARKET:
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_ALLBLUE_ENTER_MARKET,NoticeConst.SC_ALLBLUE_DEAL,NoticeConst.SC_ALLBLUE_MARKET_REFRESH];
      }
   }
}

