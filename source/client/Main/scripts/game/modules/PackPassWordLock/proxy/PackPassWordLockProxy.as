package game.modules.PackPassWordLock.proxy
{
   import game.data.MainData;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class PackPassWordLockProxy extends Proxy
   {
      
      public static const NAME:String = "game.modules.PackPassWordLock.proxy.PackPassWordLockProxy";
      
      public function PackPassWordLockProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      public function setState(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PROPERTYLOCK_SETSTATE,this.returnSetState);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PROPERTYLOCK_SETSTATE,new SocketCallback(NetConst.RE_PROPERTYLOCK_SETSTATE,[param1]),param1);
      }
      
      private function returnSetState(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PROPERTYLOCK_SETSTATE,this.returnSetState);
         MainData.getInstance().packPassWordLockData.state = param1.callbackParames[0];
         sendNotification(NoticeConst.PACKPASSWORDLOCK_SETSTATE,param1.data.ret);
      }
      
      public function initPassword(param1:String, param2:String, param3:int, param4:String) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PROPERTYLOCK_INITPASSWORD,this.returnInitPassword);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PROPERTYLOCK_INITPASSWORD,new SocketCallback(NetConst.RE_PROPERTYLOCK_INITPASSWORD,[param3]),param1,param2,param3,param4);
      }
      
      private function returnInitPassword(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PROPERTYLOCK_INITPASSWORD,this.returnInitPassword);
         sendNotification(NoticeConst.PACKPASSWORDLOCK_INITPASSWORD,param1);
      }
      
      public function unlock(param1:String, param2:int = 0, param3:int = 0, param4:String = "") : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PROPERTYLOCK_UNLOCK,this.returnUnLock);
         if(param2 == 1)
         {
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PROPERTYLOCK_UNLOCK,new SocketCallback(NetConst.RE_PROPERTYLOCK_UNLOCK,[param2]),param1,param2,param3,param4);
         }
         else
         {
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PROPERTYLOCK_UNLOCK,new SocketCallback(NetConst.RE_PROPERTYLOCK_UNLOCK,[param2]),param1);
         }
      }
      
      private function returnUnLock(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PROPERTYLOCK_UNLOCK,this.returnUnLock);
         if(param1.callbackParames[0] == 1)
         {
            sendNotification(NoticeConst.PACKPASSWORDLOCK_PERMANENTUNLOCK,param1);
         }
         else
         {
            sendNotification(NoticeConst.PACKPASSWORDLOCK_UNLOCK,param1);
         }
      }
      
      public function passWordReset(param1:int, param2:String, param3:String = "", param4:String = "") : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PROPERTYLOCK_QUESTIONRESET,this.returnPassWordReset);
         if(param3 != "" && param4 != "")
         {
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PROPERTYLOCK_QUESTIONRESET,new SocketCallback(NetConst.RE_PROPERTYLOCK_QUESTIONRESET,[param3,param4]),param1,param2,param3,param4);
         }
         else
         {
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PROPERTYLOCK_QUESTIONRESET,new SocketCallback(NetConst.RE_PROPERTYLOCK_QUESTIONRESET),param1,param2);
         }
      }
      
      private function returnPassWordReset(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PROPERTYLOCK_QUESTIONRESET,this.returnPassWordReset);
         if(param1.callbackParames == null)
         {
            sendNotification(NoticeConst.PACKPASSWORDLOCK_PASSWORDRESET,param1);
         }
         else
         {
            sendNotification(NoticeConst.PACKPASSWORDLOCK_PASSWORDRESET1,param1);
         }
      }
      
      public function changePassWord(param1:String, param2:String, param3:String) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PROPERTYLOCK_RESET,this.returnChangePassWord);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PROPERTYLOCK_RESET,new SocketCallback(NetConst.RE_PROPERTYLOCK_RESET),param1,param2,param3);
      }
      
      private function returnChangePassWord(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PROPERTYLOCK_RESET,this.returnChangePassWord);
         sendNotification(NoticeConst.PACKPASSWORDLOCK_CHANGEPASSWORD,param1);
      }
   }
}

