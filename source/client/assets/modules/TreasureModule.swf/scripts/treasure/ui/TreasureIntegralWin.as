package treasure.ui
{
   import flash.events.Event;
   import game.modules.equipmentExchange.ExchangeUI;
   import game.mvc.AppFacade;
   import mmo.ui.control.window.PopUpWindow;
   import treasure.mediator.TreasureIntegralMediator;
   
   public class TreasureIntegralWin extends PopUpWindow
   {
      
      public var ui:ExchangeUI;
      
      public function TreasureIntegralWin()
      {
         super(638,512);
         isLive = false;
         this.initUI();
         AppFacade.instance.registerMediator(new TreasureIntegralMediator(this));
      }
      
      private function initUI() : void
      {
         this.ui = new ExchangeUI();
         this.ui.addEventListener(ExchangeUI.CONFIRM_EVENT,this.closeHandler);
         pane.addChild(this.ui);
      }
      
      private function closeHandler(param1:Event) : void
      {
         close();
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(TreasureIntegralMediator.NAME);
      }
      
      public function setData(param1:int, param2:int) : void
      {
         this.ui.setData(param1,param2);
      }
   }
}

