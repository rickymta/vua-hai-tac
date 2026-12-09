package strengthen.mvc.view
{
   import game.data.MainData;
   import game.events.BaseEvent;
   import game.items.framework.items.DevilFruit;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.slot.SlotItem;
   import strengthen.mvc.view.mc.DevilFruitFusionPanel;
   import strengthen.mvc.view.mc.FusionBagPanel;
   
   public class DevilFruitFusion extends UISprite
   {
      
      public var selectFruit:DevilFruit;
      
      public var compositionPanel:FusionBagPanel;
      
      public var devilFruitFusionPanel:DevilFruitFusionPanel;
      
      public function DevilFruitFusion()
      {
         super();
         this.compositionPanel = new FusionBagPanel();
         this.compositionPanel.x = 70;
         this.compositionPanel.y = 200;
         addChild(this.compositionPanel);
         this.devilFruitFusionPanel = new DevilFruitFusionPanel();
         this.devilFruitFusionPanel.x = 70;
         addChild(this.devilFruitFusionPanel);
         this.compositionPanel.addEventListener("DELFRUITINSTALL",this.compositionDelHandler);
         this.compositionPanel.addEventListener("FRUITINSTALL",this.compositionHandler);
         this.compositionPanel.setBagData(MainData.getInstance().bagData.userBag);
      }
      
      private function compositionDelHandler(param1:BaseEvent) : void
      {
         this.selectFruit = param1.data as DevilFruit;
         this.devilFruitFusionPanel.delData(this.selectFruit);
      }
      
      private function compositionHandler(param1:BaseEvent) : void
      {
         this.selectFruit = SlotItem(param1.data).item as DevilFruit;
         this.devilFruitFusionPanel.setFruitData(this.selectFruit);
      }
   }
}

