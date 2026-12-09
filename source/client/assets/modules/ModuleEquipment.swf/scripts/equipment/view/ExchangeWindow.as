package equipment.view
{
   import equipment.mediator.ExchangeMediator;
   import flash.events.Event;
   import game.manager.UIManager;
   import game.modules.equipmentExchange.ExchangeUI;
   import game.modules.equipmentExchange.event.ExchangeEvent;
   import game.mvc.AppFacade;
   import mmo.ui.control.window.PopUpWindow;
   
   public class ExchangeWindow extends PopUpWindow
   {
      
      private var _exchangeUI:ExchangeUI;
      
      public function ExchangeWindow()
      {
         super(636,503);
         this.isLive = false;
         this.setTitleImageData(UIManager.getUISkin("title_exchange").bitmapData);
         this._exchangeUI = new ExchangeUI("smelt");
         pane.addChild(this._exchangeUI);
         this.initUI();
         AppFacade.instance.registerMediator(new ExchangeMediator(this));
      }
      
      private function initUI() : void
      {
         this._exchangeUI.addEventListener(ExchangeEvent.EQUIPMENT_EXCHANGE,this.onExchangeHandler);
         this._exchangeUI.addEventListener(ExchangeUI.CONFIRM_EVENT,this.onConfirmBtnHandler);
      }
      
      private function onConfirmBtnHandler(param1:Event) : void
      {
         this.close();
      }
      
      private function onExchangeHandler(param1:ExchangeEvent) : void
      {
         this.dispatchEvent(param1);
      }
      
      public function setIntegralData(param1:int, param2:int) : void
      {
         this._exchangeUI.setData(param1,param2);
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(ExchangeMediator.NAME);
         super.dispose();
      }
   }
}

