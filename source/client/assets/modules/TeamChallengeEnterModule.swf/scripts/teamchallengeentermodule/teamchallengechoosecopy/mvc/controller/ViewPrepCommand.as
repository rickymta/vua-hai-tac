package teamchallengeentermodule.teamchallengechoosecopy.mvc.controller
{
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import teamchallengeentermodule.teamchallengechoosecopy.mvc.view.TeamChallengeChooseCopyMediator;
   import teamchallengeentermodule.teamchallengechoosecopy.mvc.view.components.TeamChallengeChooseCopyComp;
   
   public class ViewPrepCommand extends SimpleCommand implements ICommand
   {
      
      public function ViewPrepCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         facade.registerMediator(new TeamChallengeChooseCopyMediator(param1.getBody() as TeamChallengeChooseCopyComp));
      }
   }
}

