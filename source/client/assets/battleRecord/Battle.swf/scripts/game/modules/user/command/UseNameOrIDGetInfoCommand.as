package game.modules.user.command
{
   import game.modules.user.UserBaseInfoGroup;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class UseNameOrIDGetInfoCommand extends SimpleCommand
   {
      
      public function UseNameOrIDGetInfoCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_USER_GETUSERID:
               BabelTimeSocket.getInstance().regCallback(NetConst.RE_GET_USER_ID,this.getUserIDHandler);
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_USER_ID,new SocketCallback(NetConst.RE_GET_USER_ID,[_loc2_.name,_loc2_.callBack]),_loc2_.name);
               break;
            case NoticeConst.CS_USER_GETUSERNAME:
         }
      }
      
      private function getUserIDHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GET_USER_ID,this.getUserIDHandler);
         var _loc2_:String = param1.callbackParames[0];
         var _loc3_:int = int(param1.data);
         var _loc4_:Function = param1.callbackParames[1];
         if(param1.data)
         {
            UserBaseInfoGroup.instance.addUserBaseInfo(_loc3_,_loc2_);
         }
         _loc4_(_loc3_);
      }
   }
}

