package peakedness.mvc.view
{
   import game.mvc.AppFacade;
   import mmo.ui.control.window.PopUpWindow;
   import peakedness.mvc.mediator.PeakednessHireMediator;
   
   public class PeakednessHireWindow extends PopUpWindow
   {
      
      public function PeakednessHireWindow()
      {
         super();
         AppFacade.instance.registerMediator(new PeakednessHireMediator(this));
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(PeakednessHireMediator.NAME);
         super.dispose();
      }
   }
}

