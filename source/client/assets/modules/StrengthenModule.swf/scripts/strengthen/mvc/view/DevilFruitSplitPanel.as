package strengthen.mvc.view
{
   import game.data.MainData;
   import game.events.BaseEvent;
   import game.items.framework.items.DevilFruit;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.slot.SlotItem;
   import strengthen.mvc.view.mc.DevilFruitReftUpSplitWin;
   import strengthen.mvc.view.mc.DevilFruitSplitBagWin;
   
   public class DevilFruitSplitPanel extends UISprite
   {
      
      public var devilFruitSplitBagWin:DevilFruitSplitBagWin;
      
      public var devilFruitReftUpSplitWin:DevilFruitReftUpSplitWin;
      
      public var selectFruit:DevilFruit;
      
      public function DevilFruitSplitPanel()
      {
         super();
         this.devilFruitSplitBagWin = new DevilFruitSplitBagWin();
         this.devilFruitSplitBagWin.y = 205;
         this.addChild(this.devilFruitSplitBagWin);
         this.devilFruitReftUpSplitWin = new DevilFruitReftUpSplitWin();
         this.addChild(this.devilFruitReftUpSplitWin);
         this.devilFruitSplitBagWin.addEventListener("ADDDEVILFRUITSPLITPANEL",this.devilFruitSplitAddhandler);
         this.devilFruitSplitBagWin.addEventListener("DELDEVILFRUITSPLIT",this.devilFruitSplitDelhandler);
         this.devilFruitSplitBagWin.setBagData(MainData.getInstance().bagData.userBag);
      }
      
      private function devilFruitSplitDelhandler(param1:BaseEvent) : void
      {
         this.selectFruit = param1.data as DevilFruit;
         this.devilFruitReftUpSplitWin.clearInfo();
      }
      
      private function devilFruitSplitAddhandler(param1:BaseEvent) : void
      {
         this.selectFruit = SlotItem(param1.data).item as DevilFruit;
         this.devilFruitReftUpSplitWin.setData(this.selectFruit);
      }
   }
}

