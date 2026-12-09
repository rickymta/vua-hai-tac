package christmas2013module.mvc.controller
{
   import christmas2013module.mvc.view.Christmas2013Mediator;
   import christmas2013module.mvc.view.components.Christmas2013Comp;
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
         facade.registerMediator(new Christmas2013Mediator(param1.getBody() as Christmas2013Comp));
      }
   }
}

