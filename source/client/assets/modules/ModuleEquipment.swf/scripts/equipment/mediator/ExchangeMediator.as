package equipment.mediator
{
   import equipment.command.EquipmentCommand;
   import equipment.proxy.EquipmentProxy;
   import equipment.view.ExchangeWindow;
   import equipment.view.ui.ExchangeNumWin;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.modules.equipmentExchange.event.ExchangeEvent;
   import game.mvc.NoticeConst;
   import game.xmlParsers.exchange.IntegralExchangeManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class ExchangeMediator extends PirateMediator
   {
      
      public static const NAME:String = "EquipmentExchangeMediator";
      
      private var _exchangeWindow:ExchangeWindow;
      
      public function ExchangeMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._exchangeWindow = param1 as ExchangeWindow;
         this._exchangeWindow.showHander = this.showHandler;
         this._exchangeWindow.addEventListener(ExchangeEvent.EQUIPMENT_EXCHANGE,this.onExchangeHandler);
      }
      
      private function showHandler(param1:Object) : void
      {
         checkDataAvialable(this.onComplete);
      }
      
      private function onComplete() : void
      {
         this.updateExchangeData();
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().bagData];
      }
      
      private function updateExchangeData() : void
      {
         var _loc1_:EquipmentProxy = facade.retrieveProxy(EquipmentProxy.NAME) as EquipmentProxy;
         var _loc2_:int = _loc1_.redIntegral;
         var _loc3_:int = _loc1_.purpleIntegral;
         this._exchangeWindow.setIntegralData(_loc2_,_loc3_);
      }
      
      private function onExchangeHandler(param1:ExchangeEvent) : void
      {
         var _loc2_:Array = IntegralExchangeManager.instance.getCostScoreByTempID(param1.itemTemId,"smelt");
         var _loc3_:int = int(_loc2_[0]);
         var _loc4_:int = int(_loc2_[1]);
         var _loc5_:EquipmentProxy = facade.retrieveProxy(EquipmentProxy.NAME) as EquipmentProxy;
         var _loc6_:int = _loc5_.redIntegral;
         var _loc7_:int = _loc5_.purpleIntegral;
         var _loc8_:int = 0;
         if(_loc3_ == 1 && _loc6_ < _loc4_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("equipmentExchange.6"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         if(_loc3_ == 2 && _loc7_ < _loc4_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("equipmentExchange.6"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         if(_loc3_ == 1)
         {
            _loc8_ = _loc6_;
         }
         else
         {
            _loc8_ = _loc7_;
         }
         if(PopUpCenter.containsWin(ExchangeNumWin.NAME))
         {
            PopUpCenter.removePopUp(ExchangeNumWin.NAME);
         }
         var _loc9_:ExchangeNumWin = new ExchangeNumWin();
         var _loc10_:Object = new Object();
         _loc10_.sellNum = int(_loc8_ / _loc4_);
         _loc10_.singlePrice = int(_loc4_);
         _loc10_.itemId = int(param1.itemTemId);
         _loc10_.itemPoint = param1.itemPoint;
         _loc9_.updateData(_loc10_,_loc8_);
         PopUpCenter.addPopUp(ExchangeNumWin.NAME,_loc9_,true,true);
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_EXCHANGE_RING_AND_MAGIC,EquipmentCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_EXCHANGE_RING_AND_MAGIC);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.SC_EXCHANGE_RING_AND_MAGIC:
               this.updateExchangeData();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_EXCHANGE_RING_AND_MAGIC];
      }
   }
}

