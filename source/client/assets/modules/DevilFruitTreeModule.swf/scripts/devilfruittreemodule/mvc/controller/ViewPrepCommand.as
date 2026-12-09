package devilfruittreemodule.mvc.controller
{
   import devilfruittreemodule.mvc.view.DevilFruitTreeMediator;
   import devilfruittreemodule.mvc.view.components.DevilFruitTreeComp;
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
         facade.registerMediator(new DevilFruitTreeMediator(param1.getBody() as DevilFruitTreeComp));
      }
   }
}

