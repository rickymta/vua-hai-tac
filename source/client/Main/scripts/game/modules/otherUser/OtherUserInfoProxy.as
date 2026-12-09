package game.modules.otherUser
{
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleManager;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class OtherUserInfoProxy extends Proxy
   {
      
      public static const NAME:String = "game.modules.otherUser.OtherUserInfoProxy";
      
      public function OtherUserInfoProxy()
      {
         super(NAME);
      }
      
      public function getOtherUserInfo(param1:int) : void
      {
         if(ModuleManager.instance.chkModuleIsOpen(ModuleName.MODULE_OtherUserInfoBox))
         {
            OtherUserInfoBox(ModuleManager.instance.getContent(ModuleName.MODULE_OtherUserInfoBox)).close();
         }
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_USER_GETSIMPLEINFO,this.getSimpleInfoHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_USER_GETSIMPLEINFO,new SocketCallback(NetConst.RE_USER_GETSIMPLEINFO,[param1]),param1);
      }
      
      private function getSimpleInfoHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_USER_GETSIMPLEINFO,this.getSimpleInfoHandler);
         var _loc2_:Object = param1.data;
         _loc2_.uid = param1.callbackParames[0];
         sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.MODULE_OtherUserInfoBox,ModuleParams.act_Open,_loc2_,false));
      }
   }
}

