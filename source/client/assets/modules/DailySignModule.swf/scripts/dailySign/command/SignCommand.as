package dailySign.command
{
   import dailySign.proxy.SignProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class SignCommand extends SimpleCommand
   {
      
      public function SignCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:SignProxy = facade.retrieveProxy(SignProxy.NAME) as SignProxy;
         switch(param1.getName())
         {
            case NoticeConst.SIGN_DAILY_SIGN:
               _loc2_.sign(int(param1.getBody()));
               break;
            case NoticeConst.CS_SIGN_UPGRADE:
               _loc2_.upgrade();
         }
      }
   }
}

