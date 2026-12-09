package WorldResSignup.mediator
{
   import WorldResSignup.command.CmdGetAllWorldResSignupInfo;
   import WorldResSignup.proxy.SignupProxy;
   import WorldResSignup.ui.SignupWindow;
   import game.data.PirateMediator;
   import game.events.PageNavigatorEvent;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SignupMediator extends PirateMediator
   {
      
      private static const NAME:String = "SignupMediator";
      
      private var vc:SignupWindow = null;
      
      public function SignupMediator(param1:SignupWindow)
      {
         super(NAME,param1);
         this.vc = param1;
         this.vc.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChange);
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new SignupProxy());
         facade.registerCommand(NoticeConst.CS_WORLDRES_SIGNUPINFO_GET_ALL,CmdGetAllWorldResSignupInfo);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_WORLDRES_SIGNUPINFO_GET_ALL];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:SignupProxy = facade.retrieveProxy(SignupProxy.NAME) as SignupProxy;
         switch(param1.getName())
         {
            case NoticeConst.SC_WORLDRES_SIGNUPINFO_GET_ALL:
               this.vc.setPageCount(_loc2_.signupInfoCount);
               this.vc.setContent(_loc2_.signupInfos);
         }
      }
      
      private function onPageChange(param1:PageNavigatorEvent) : void
      {
         var _loc2_:SignupProxy = facade.retrieveProxy(SignupProxy.NAME) as SignupProxy;
         this.vc.setContent(_loc2_.signupInfos);
      }
   }
}

