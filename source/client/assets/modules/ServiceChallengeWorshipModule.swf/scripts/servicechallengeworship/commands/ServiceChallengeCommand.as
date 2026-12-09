package servicechallengeworship.commands
{
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import servicechallengeworship.proxy.ServiceChallengeWorshipProxy;
   
   public class ServiceChallengeCommand extends SimpleCommand
   {
      
      public function ServiceChallengeCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:Boolean = false;
         var _loc2_:ServiceChallengeWorshipProxy = facade.retrieveProxy(ServiceChallengeWorshipProxy.NAME) as ServiceChallengeWorshipProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_SERVICEOLYMPIC_GETTEMPLEINFO:
               _loc2_.getTempleInfo();
               break;
            case NoticeConst.CS_SERVICEOLYMPIC_LEAVEMSG:
               _loc2_.leaveMsg(param1.getBody().index,param1.getBody().msg);
               break;
            case NoticeConst.CS_SERVICEOLYMPIC_GETWORSHIPUSERS:
               _loc2_.getWorshipUsers();
               break;
            case NoticeConst.CS_SERVICEOLYMPIC_WORSHIP:
               _loc2_.worship(param1.getBody().type,param1.getBody().x,param1.getBody().y);
               break;
            case NoticeConst.CS_FIGHTWITH_CHAMP:
               _loc2_.fightChampStart();
               break;
            case NoticeConst.CS_FIGHT_GETCHAMPINFO:
               _loc2_.fightChampGetInfo();
               break;
            case NoticeConst.CS_GET_FIGHT_CHAMPINFO:
               _loc3_ = Boolean(param1.getBody());
               _loc2_.fightChampGetInfoFirst(_loc3_);
               break;
            case NoticeConst.CS_TOGETFIGHTCHAMP_AWARD:
               _loc2_.fightChampGetWinAward(int(param1.getBody()));
         }
      }
   }
}

