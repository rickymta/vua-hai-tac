package pet.mvc.view
{
   import game.mvc.AppFacade;
   import game.mvc.module.IModulePart;
   import mmo.Core;
   import mmo.ui.control.window.PopUpWindow;
   import pet.mvc.mediator.PetInfoMediator;
   import pet.mvc.view.petInfo.PetInfoPane;
   import pet.mvc.view.petInfo.PetQualityReiforcePane;
   
   public class PetInfoWin extends PopUpWindow implements IModulePart
   {
      
      public var petInfo:PetInfoPane;
      
      public var reiforcePane:PetQualityReiforcePane;
      
      public function PetInfoWin()
      {
         super(420,430);
         isLive = false;
         this.petInfo = new PetInfoPane();
         this.petInfo.x = 5;
         this.petInfo.y = 0;
         pane.addChild(this.petInfo);
         this.reiforcePane = new PetQualityReiforcePane();
         this.reiforcePane.x = 252;
         this.reiforcePane.y = 0;
         pane.addChild(this.reiforcePane);
         AppFacade.instance.registerMediator(new PetInfoMediator(this));
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(PetInfoMediator.NAME);
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         this.x = Core.stgW - this.width;
         this.y = 72;
      }
      
      public function updateGrowValue(param1:int, param2:int, param3:int, param4:int) : void
      {
         this.petInfo.updateGrowValue(param1,param2,param3,param4);
      }
   }
}

