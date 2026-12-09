package bloodybattlepreparemodule.bloodybattlepreparedeploy.mvc.controller
{
   import bloodybattlepreparemodule.bloodybattlepreparedeploy.mvc.view.BloodyBattlePrepareDeployMediator;
   import bloodybattlepreparemodule.bloodybattlepreparedeploy.mvc.view.components.BloodyBattlePrepareDeployComp;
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
         facade.registerMediator(new BloodyBattlePrepareDeployMediator(param1.getBody() as BloodyBattlePrepareDeployComp));
      }
   }
}

