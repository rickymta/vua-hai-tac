package roulettewheelmodule.mvc.controller
{
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import roulettewheelmodule.mvc.view.RouletteWheelMediator;
   import roulettewheelmodule.mvc.view.components.RouletteWheelComp;
   
   public class ViewPrepCommand extends SimpleCommand implements ICommand
   {
      
      public function ViewPrepCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         facade.registerMediator(new RouletteWheelMediator(param1.getBody() as RouletteWheelComp));
      }
   }
}

