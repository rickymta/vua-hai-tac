package game.modules.groupwar.warinfo.controller
{
   import game.modules.groupwar.warinfo.view.WarInfoMediator;
   import game.modules.groupwar.warinfo.view.components.WarInfoComp;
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
         facade.registerMediator(new WarInfoMediator(param1.getBody()[0] as WarInfoComp));
      }
   }
}

