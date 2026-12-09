package game.modules.activityCopy
{
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ActivityCopyCheckTimesOverCommand extends SimpleCommand
   {
      
      public function ActivityCopyCheckTimesOverCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_CHECK_ACTIVITY_COPY_CHECK_TIMES_OVER,this.callback);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_COPY_GETACTIVITYGROUPARMYDEFEATNUM,new SocketCallback(NetConst.RE_CHECK_ACTIVITY_COPY_CHECK_TIMES_OVER),0);
      }
      
      private function callback(param1:SocketDataEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:int = 0;
         var _loc4_:String = null;
         if(int(param1.data) != -1)
         {
            for(_loc4_ in param1.data)
            {
               _loc3_ += param1.data[_loc4_];
            }
            if(_loc3_ == 0)
            {
               _loc2_ = true;
            }
            else
            {
               _loc2_ = false;
            }
         }
         else
         {
            _loc2_ = true;
         }
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_CHECK_ACTIVITY_COPY_CHECK_TIMES_OVER,this.callback);
      }
   }
}

