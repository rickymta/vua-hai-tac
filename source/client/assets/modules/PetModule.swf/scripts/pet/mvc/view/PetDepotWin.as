package pet.mvc.view
{
   import game.manager.AssetManager;
   import game.mvc.AppFacade;
   import mmo.ui.control.window.PopUpWindow;
   import pet.mvc.mediator.PetDepotWinMediator;
   import pet.mvc.view.depot.DepotPetInfoPane;
   import pet.mvc.view.depot.PetListPane;
   import pet.mvc.view.depot.PetQualityInfoPane;
   
   public class PetDepotWin extends PopUpWindow
   {
      
      public var petList:PetListPane;
      
      public var petInfo:DepotPetInfoPane;
      
      public var petQualityInfo:PetQualityInfoPane;
      
      public function PetDepotWin()
      {
         super(560,522);
         setTitleImageData(AssetManager.getImgData("title_petDepot"));
         this.petList = new PetListPane();
         this.petList.x = 0;
         pane.addChild(this.petList);
         this.petInfo = new DepotPetInfoPane();
         this.petInfo.x = 164;
         pane.addChild(this.petInfo);
         this.petQualityInfo = new PetQualityInfoPane();
         this.petQualityInfo.x = 353;
         pane.addChild(this.petQualityInfo);
         AppFacade.instance.registerMediator(new PetDepotWinMediator(this));
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(PetDepotWinMediator.NAME);
      }
   }
}

