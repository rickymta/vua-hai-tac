package WorldResSignup.command
{
   import WorldResSignup.proxy.SignupProxy;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class CmdGetAllWorldResSignupInfo extends SimpleCommand
   {
      
      public function CmdGetAllWorldResSignupInfo()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_WORLDRES_GET_ALL_SIGNUPINFO,this.callback);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_WORLDRES_GET_ALL_SIGNUPINFO,new SocketCallback(NetConst.RE_WORLDRES_GET_ALL_SIGNUPINFO),_loc2_);
      }
      
      private function callback(param1:SocketDataEvent) : void
      {
         var _loc2_:SignupProxy = facade.retrieveProxy(SignupProxy.NAME) as SignupProxy;
         _loc2_.signupInfos = param1.data as Array;
         facade.sendNotification(NoticeConst.SC_WORLDRES_SIGNUPINFO_GET_ALL);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_WORLDRES_GET_ALL_SIGNUPINFO,this.callback);
      }
   }
}

