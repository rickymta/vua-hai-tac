package spirit.view
{
   import game.manager.AssetManager;
   import game.mvc.AppFacade;
   import mmo.ui.control.window.PopUpWindow;
   import spirit.mediator.SpiritRoomMediator;
   
   public class SpiritRoomWin extends PopUpWindow
   {
      
      public var petList:SpiritPetListPane;
      
      public var petInfo:SpiritDepotPetInfoPane;
      
      public var petQualityInfo:SpiritPetQualityInfoPane;
      
      public function SpiritRoomWin()
      {
         super(455,460);
         setTitleImageData(AssetManager.getImgData("spiritRoomTitle"),-25);
         this.petList = new SpiritPetListPane();
         this.petList.x = 20;
         pane.addChild(this.petList);
         this.petInfo = new SpiritDepotPetInfoPane();
         this.petInfo.x = 164 + this.petList.x;
         pane.addChild(this.petInfo);
         this.petQualityInfo = new SpiritPetQualityInfoPane();
         this.petQualityInfo.x = 353;
         AppFacade.instance.registerMediator(new SpiritRoomMediator(this));
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(SpiritRoomMediator.NAME);
      }
   }
}

