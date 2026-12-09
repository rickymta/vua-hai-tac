package interService.command
{
   import game.mvc.NoticeConst;
   import interService.proxy.ServiceChallengeProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ServiceChallengeCommand extends SimpleCommand
   {
      
      public function ServiceChallengeCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:ServiceChallengeProxy = facade.retrieveProxy(ServiceChallengeProxy.NAME) as ServiceChallengeProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_SERVICECHALLENGE_CHEER:
               _loc2_.cheer(_loc3_.uid,_loc3_.rank,_loc3_.round,_loc3_.server_id);
               break;
            case NoticeConst.CS_SERVICECHALLENGE_LEAVE:
               _loc2_.leaveChallenge();
               break;
            case NoticeConst.CS_SERVICECHALLENGE_ENTER:
               _loc2_.enterChallenge();
               break;
            case NoticeConst.CS_SERVICECHALLENGE_GETFIGHTRSULT:
               _loc2_.getFightResult();
               break;
            case NoticeConst.CS_SERVICECHALLENGE_GET_MYCHEERS:
               _loc2_.getMyCheersInfo();
               break;
            case NoticeConst.CS_SERVICECHALLENGE_CLEARCD:
               _loc2_.clearCD();
         }
      }
   }
}

