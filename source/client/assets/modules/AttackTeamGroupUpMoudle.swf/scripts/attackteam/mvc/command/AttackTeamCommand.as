package attackteam.mvc.command
{
   import attackteam.mvc.proxy.AttackTeamFormatProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class AttackTeamCommand extends SimpleCommand
   {
      
      public function AttackTeamCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:Object = null;
         var _loc2_:AttackTeamFormatProxy = facade.retrieveProxy(AttackTeamFormatProxy.NAME) as AttackTeamFormatProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_ATTACKTEAMFORMATINFO:
               _loc2_.getInfo();
               break;
            case NoticeConst.CS_ATTACKSAVETEAMFORMAT:
               _loc3_ = param1.getBody();
               _loc2_.saveFormatTeam(_loc3_);
         }
      }
   }
}

