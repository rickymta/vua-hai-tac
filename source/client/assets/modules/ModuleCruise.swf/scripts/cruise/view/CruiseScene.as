package cruise.view
{
   import cruise.mediator.CruiseMediator;
   import cruise.view.mc.ChooseDirectionWin;
   import cruise.view.mc.CruiseMainUI;
   import cruise.view.mc.FortuitousWin;
   import game.manager.KeyboardManager;
   import game.mvc.AppFacade;
   import game.mvc.module.ModulePart;
   import mmo.ui.control.PopUpCenter;
   
   public class CruiseScene extends ModulePart
   {
      
      public var cruiseUI:CruiseMainUI;
      
      public function CruiseScene()
      {
         super();
         this.isLive = false;
         this.cruiseUI = new CruiseMainUI();
         this.addChild(this.cruiseUI);
         AppFacade.instance.registerMediator(new CruiseMediator(this));
         KeyboardManager.instance.lockState = true;
      }
      
      override public function dispose() : void
      {
         KeyboardManager.instance.lockState = false;
         this.cruiseUI.dispose();
         AppFacade.instance.removeMediator(CruiseMediator.NAME);
         if(PopUpCenter.containsWin(FortuitousWin.WIN_NAME))
         {
            PopUpCenter.removePopUp(FortuitousWin.WIN_NAME);
         }
         if(PopUpCenter.containsWin(ChooseDirectionWin.NAME))
         {
            PopUpCenter.removePopUp(ChooseDirectionWin.NAME);
         }
         super.dispose();
      }
   }
}

