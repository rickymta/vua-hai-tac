package game.modules.formation.commands
{
   import game.modules.formation.proxy.FormationNetProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class FormationCommands extends SimpleCommand
   {
      
      public function FormationCommands()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         if(!facade.hasProxy(FormationNetProxy.NAME))
         {
            facade.registerProxy(new FormationNetProxy());
         }
         var _loc2_:FormationNetProxy = facade.retrieveProxy(FormationNetProxy.NAME) as FormationNetProxy;
         _loc2_.type = param1.getType();
         switch(param1.getName())
         {
            case NoticeConst.CS_FORMATION_INCREASELV:
               _loc2_.upGrade(int(param1.getBody()));
               break;
            case NoticeConst.CS_FORMATION_USE:
               _loc2_.useFormation(param1.getBody());
               break;
            case NoticeConst.CS_FORMATION_UPDATE:
               _loc2_.updateFormation(param1.getBody());
               break;
            case NoticeConst.CS_FORMATION_GETCD_ENDTIME:
               _loc2_.getCDEndTime();
               break;
            case NoticeConst.CS_CARDFORMATION_READY:
               _loc2_.updateCardFormation(param1.getBody() as Array);
         }
      }
   }
}

