package bloodybattlepreparemodule.bloodybattleprepareteam.mvc.controller
{
   import bloodybattlepreparemodule.bloodybattleprepareteam.mvc.view.BloodyBattlePrepareTeamMediator;
   import bloodybattlepreparemodule.bloodybattleprepareteam.mvc.view.components.BloodyBattlePrepareTeamComp;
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
         facade.registerMediator(new BloodyBattlePrepareTeamMediator(param1.getBody() as BloodyBattlePrepareTeamComp));
      }
   }
}

