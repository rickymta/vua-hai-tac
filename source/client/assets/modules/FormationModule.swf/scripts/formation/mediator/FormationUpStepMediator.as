package formation.mediator
{
   import formation.commmand.FormationSmithCommand;
   import game.data.PirateMediator;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   
   public class FormationUpStepMediator extends PirateMediator
   {
      
      public static const NAME:String = "formation.mediator.FormationUpStepMediator";
      
      public function FormationUpStepMediator(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step51),NoticeConst.SC_FORMATION_ADVFORMATION];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step51):
               if(viewComponent.stage)
               {
                  viewComponent.formationsIconList.showUpStep();
               }
               break;
            case NoticeConst.SC_FORMATION_ADVFORMATION:
               viewComponent.freshStepInfo(param1.getBody()[0],param1.getBody()[1]);
         }
      }
      
      override public function onRegister() : void
      {
         AppFacade.instance.registerMultiCommand(FormationSmithCommand,NoticeConst.CS_FORMATION_ADVFORMATION);
      }
      
      override public function onRemove() : void
      {
         AppFacade.instance.removeMultiCommand(NoticeConst.CS_FORMATION_ADVFORMATION);
      }
   }
}

