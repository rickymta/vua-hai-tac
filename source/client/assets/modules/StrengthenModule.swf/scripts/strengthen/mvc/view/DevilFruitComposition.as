package strengthen.mvc.view
{
   import game.data.MainData;
   import mmo.ui.control.UISprite;
   import strengthen.mvc.view.mc.CompositionBagPanel;
   import strengthen.mvc.view.mc.CompositionUpPanel;
   
   public class DevilFruitComposition extends UISprite
   {
      
      public var compositionPanel:CompositionBagPanel;
      
      public var compositionUpWin:CompositionUpPanel;
      
      public function DevilFruitComposition()
      {
         super();
         this.compositionUpWin = new CompositionUpPanel();
         addChild(this.compositionUpWin);
         this.compositionPanel = new CompositionBagPanel();
         this.compositionPanel.y = 200;
         addChild(this.compositionPanel);
         this.compositionPanel.setBagData(MainData.getInstance().bagData.userBag);
      }
   }
}

