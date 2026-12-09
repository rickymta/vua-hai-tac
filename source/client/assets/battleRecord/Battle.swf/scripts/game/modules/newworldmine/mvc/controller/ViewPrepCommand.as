package game.modules.newworldmine.mvc.controller
{
   import game.modules.newworldmine.mvc.view.NewWorldMineMediator;
   import game.modules.newworldmine.mvc.view.components.NewWorldMineComp;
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
         facade.registerMediator(new NewWorldMineMediator(param1.getBody() as NewWorldMineComp));
      }
   }
}

