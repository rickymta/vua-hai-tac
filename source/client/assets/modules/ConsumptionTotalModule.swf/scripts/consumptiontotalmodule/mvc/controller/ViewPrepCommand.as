package consumptiontotalmodule.mvc.controller
{
   import consumptiontotalmodule.mvc.view.ConsumptionTotalWindowMediator;
   import consumptiontotalmodule.mvc.view.components.ConsumptionTotalWindow;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ViewPrepCommand extends SimpleCommand implements ICommand
   {
      
      public function ViewPrepCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         facade.registerMediator(new ConsumptionTotalWindowMediator(param1.getBody() as ConsumptionTotalWindow));
      }
   }
}

