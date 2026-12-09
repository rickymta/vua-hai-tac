package game.modules.groupwar.waroperation.controller
{
   import game.modules.groupwar.waroperation.view.WarOperationMediator;
   import game.modules.groupwar.waroperation.view.components.WarOperationComp;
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
         facade.registerMediator(new WarOperationMediator(param1.getBody()[0] as WarOperationComp));
      }
   }
}

