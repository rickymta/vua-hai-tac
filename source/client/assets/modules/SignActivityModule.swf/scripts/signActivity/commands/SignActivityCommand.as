package signActivity.commands
{
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import signActivity.control.SignActivityDataProxy;
   
   public class SignActivityCommand extends SimpleCommand
   {
      
      public function SignActivityCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:SignActivityDataProxy = facade.retrieveProxy(SignActivityDataProxy.NAME) as SignActivityDataProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_SIGNACTIVITY_GETSIGNDATA:
               _loc2_.getSignActivityData();
               break;
            case NoticeConst.CS_RECEIVE_SIGNACTIVITY_GIFT:
               _loc2_.recievePrize(int(param1.getBody()));
         }
      }
   }
}

