package newHappybigwheelmodule.mvc.controller
{
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import newHappybigwheelmodule.mvc.model.NewHappyBigWheelProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class NewHappyBigWheelCommand extends SimpleCommand
   {
      
      public function NewHappyBigWheelCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:NewHappyBigWheelProxy = AppFacade.instance.retrieveProxy(NewHappyBigWheelProxy.NAME) as NewHappyBigWheelProxy;
         switch(param1.getName())
         {
            case 0:
               break;
            case NoticeConst.CS_NEWHAPPYWHEEL_REFRESHGOLD + "new":
               _loc2_.refreshGold();
               break;
            case NoticeConst.CS_NEWHAPPYWHEEL_GETAWARDLIST + "new":
               _loc2_.getAwardList();
         }
      }
   }
}

