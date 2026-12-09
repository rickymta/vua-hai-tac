package teamchallengeentermodule.teamchallengeteamoperation.mvc.controller
{
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import teamchallengeentermodule.teamchallengeteamoperation.mvc.view.TeamChallengeTeamOperationMediator;
   import teamchallengeentermodule.teamchallengeteamoperation.mvc.view.components.TeamChallengeTeamOperationComp;
   
   public class ViewPrepCommand extends SimpleCommand implements ICommand
   {
      
      public function ViewPrepCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         facade.registerMediator(new TeamChallengeTeamOperationMediator(param1.getBody() as TeamChallengeTeamOperationComp));
      }
   }
}

