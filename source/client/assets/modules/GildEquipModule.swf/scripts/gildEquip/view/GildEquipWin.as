package gildEquip.view
{
   import game.mvc.AppFacade;
   import gildEquip.mediator.GildEquipMediator;
   import mmo.ui.control.window.PopUpWindow;
   
   public class GildEquipWin extends PopUpWindow
   {
      
      public var heroPanel:HeroPanel;
      
      public var equipPanel:EquipPanel;
      
      public var gildPanel:EquipGildInfoPane;
      
      public function GildEquipWin()
      {
         super(716,454);
         this.heroPanel = new HeroPanel();
         pane.addChild(this.heroPanel);
         this.equipPanel = new EquipPanel();
         this.equipPanel.x = 118;
         pane.addChild(this.equipPanel);
         this.gildPanel = new EquipGildInfoPane();
         this.gildPanel.x = 430;
         pane.addChild(this.gildPanel);
         AppFacade.instance.registerMediator(new GildEquipMediator(this));
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(GildEquipMediator.NAME);
      }
   }
}

