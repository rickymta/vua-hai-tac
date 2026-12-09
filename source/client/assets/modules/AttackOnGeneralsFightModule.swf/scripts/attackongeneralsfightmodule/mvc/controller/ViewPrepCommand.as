package attackongeneralsfightmodule.mvc.controller
{
   import attackongeneralsfightmodule.mvc.view.AttackOnGeneralsFightMediator;
   import attackongeneralsfightmodule.mvc.view.components.AttackOnGeneralsFightComp;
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
         facade.registerMediator(new AttackOnGeneralsFightMediator(param1.getBody() as AttackOnGeneralsFightComp));
      }
   }
}

