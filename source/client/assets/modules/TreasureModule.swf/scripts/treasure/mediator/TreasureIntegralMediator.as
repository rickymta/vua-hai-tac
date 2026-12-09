package treasure.mediator
{
   import flash.geom.Point;
   import game.data.PirateMediator;
   import game.items.ItemManager;
   import game.items.framework.interfaces.IBasicInterface;
   import game.modules.equipmentExchange.event.ExchangeEvent;
   import game.mvc.NoticeConst;
   import game.xmlParsers.exchange.IntegralExchangeManager;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.interfaces.INotification;
   import treasure.command.TeasureIntegralExchangeCommand;
   import treasure.proxy.IntegralExchangeProxy;
   import treasure.proxy.TreasureProxy;
   import treasure.ui.ExchangeItemComp;
   import treasure.ui.TreasureIntegralWin;
   import util.Globalization;
   
   public class TreasureIntegralMediator extends PirateMediator
   {
      
      public static const NAME:String = "treasure.mediator.TeasureIntegralMediator";
      
      private var srcPoint:Point;
      
      public function TreasureIntegralMediator(param1:Object = null)
      {
         super(NAME,param1);
         TreasureIntegralWin(param1).showHander = this.showHandler;
         TreasureIntegralWin(param1).ui.addEventListener(ExchangeEvent.EQUIPMENT_EXCHANGE,this.exchangeEquipHandler);
      }
      
      private function exchangeEquipHandler(param1:ExchangeEvent) : void
      {
         var _loc2_:int = int(param1.itemTemId);
         var _loc3_:TreasureProxy = facade.retrieveProxy(TreasureProxy.NAME) as TreasureProxy;
         var _loc4_:IBasicInterface = ItemManager.getInstance().getItemTemplate(_loc2_.toString());
         this.srcPoint = param1.itemPoint;
         var _loc5_:Array = IntegralExchangeManager.instance.getCostScoreByTempID(_loc2_,IntegralExchangeManager.TYPE_TREASURE);
         var _loc6_:int = int(_loc5_[0]);
         var _loc7_:int = int(_loc5_[1]);
         var _loc8_:int = _loc3_.myTreasureModel.red_score;
         var _loc9_:int = _loc3_.myTreasureModel.purple_score;
         var _loc10_:int = 0;
         if(_loc6_ == 1)
         {
            _loc10_ = _loc8_;
         }
         else
         {
            _loc10_ = _loc9_;
         }
         if(_loc5_[0] == IntegralExchangeManager.TYPE_RED && _loc3_.myTreasureModel.red_score < _loc5_[1])
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("treasure.18"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(_loc5_[0] == IntegralExchangeManager.TYPE_PURPLE && _loc3_.myTreasureModel.purple_score < _loc5_[1])
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("treasure.18"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(PopUpCenter.containsWin(ExchangeItemComp.NAME))
         {
            PopUpCenter.removePopUp(ExchangeItemComp.NAME);
         }
         var _loc11_:ExchangeItemComp = new ExchangeItemComp();
         var _loc12_:Object = new Object();
         _loc12_.sellNum = int(_loc10_ / _loc7_);
         _loc12_.singlePrice = int(_loc7_);
         _loc12_.itemId = int(param1.itemTemId);
         _loc12_.itemPoint = this.srcPoint;
         _loc11_.updateData(_loc12_,_loc10_);
         PopUpCenter.addPopUp(ExchangeItemComp.NAME,_loc11_,true,true);
      }
      
      private function showHandler(param1:Object) : void
      {
         var _loc2_:TreasureProxy = facade.retrieveProxy(TreasureProxy.NAME) as TreasureProxy;
         var _loc3_:int = _loc2_.myTreasureModel.red_score;
         var _loc4_:int = _loc2_.myTreasureModel.purple_score;
         TreasureIntegralWin(viewComponent).setData(_loc3_,_loc4_);
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_TEASURE_EXCHANGEEQUIP,TeasureIntegralExchangeCommand);
         facade.registerProxy(new IntegralExchangeProxy());
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_TEASURE_EXCHANGEEQUIP);
         facade.removeProxy(IntegralExchangeProxy.NAME);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.SC_TEASURE_EXCHANGEEQUIP:
               this.showHandler(null);
               this.flyToBag(int(param1.getBody()));
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_TEASURE_EXCHANGEEQUIP];
      }
      
      private function flyToBag(param1:int) : void
      {
         var _loc2_:Point = new Point(Core.stgW - 268,60);
         this.srcPoint && sendNotification(NoticeConst.ITEM_EFFECT_CHIP,{
            "itemInfo":[{
               "tempId":param1,
               "point":this.srcPoint
            }],
            "bagPoint":_loc2_
         });
         this.srcPoint = null;
      }
   }
}

