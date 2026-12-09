package bloodwar.commands
{
   import bloodwar.proxy.BloodWarProxy;
   import flash.geom.Point;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class BloodWarCommand extends SimpleCommand
   {
      
      public function BloodWarCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:BloodWarProxy = AppFacade.instance.retrieveProxy(BloodWarProxy.NAME) as BloodWarProxy;
         switch(param1.getName())
         {
            case NoticeConst.BLOOD_WAR_INIT:
               _loc2_.init(param1.getBody().teamId);
               break;
            case NoticeConst.CS_BLOOD_WAR_SERVER_RANK:
               _loc2_.rank(int(param1.getBody()));
               break;
            case NoticeConst.CS_BLOOD_WAR_START:
               _loc2_.start(int(param1.getBody()));
               break;
            case NoticeConst.CS_BLOOD_WAR_ATTRIBUTE:
               _loc2_.alloca(int(param1.getBody()));
               break;
            case NoticeConst.CS_BLOOD_WAR_TAKE_STAR:
               _loc2_.takeStar(param1.getBody() as Point);
               break;
            case NoticeConst.CS_BLOOD_BUT_TAKE_COUNT:
               _loc2_.buyTakeCount(int(param1.getBody()));
               break;
            case NoticeConst.CS_BLOOD_BUY_FAIL_COUNT:
               _loc2_.buyFailCount();
               break;
            case NoticeConst.CS_BLOOD_WAR_RECHALLENGE:
               _loc2_.reChallenge();
               break;
            case NoticeConst.CS_BLOOD_ALLOCA_ALL:
               _loc2_.allocaAll();
               break;
            case NoticeConst.CS_BLOOD_END_OPRATION:
               _loc2_.bloodEndOpration(int(param1.getBody()));
               break;
            case NoticeConst.CS_BLOOD_WAR_NOTIFY:
               _loc2_.bloodNotify(param1.getBody());
         }
      }
   }
}

