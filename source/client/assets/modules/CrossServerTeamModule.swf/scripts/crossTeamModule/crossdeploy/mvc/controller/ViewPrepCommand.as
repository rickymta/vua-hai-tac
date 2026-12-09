package crossTeamModule.crossdeploy.mvc.controller
{
   import crossTeamModule.crossdeploy.mvc.view.CrossServerDeployMediator;
   import crossTeamModule.crossdeploy.mvc.view.components.CrossServerDeployComp;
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
         facade.registerMediator(new CrossServerDeployMediator(param1.getBody() as CrossServerDeployComp));
      }
   }
}

