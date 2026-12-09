package game.modules.taskactivity.proxys
{
   import game.data.MainData;
   import game.data.taskactivity.TaskActivityInfo;
   import game.items.framework.items.ItemFactory;
   import game.modules.taskactivity.TaskActivityManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class TaskActivityProxy extends Proxy
   {
      
      public static const NAME:String = "TaskActivityProxy";
      
      public function TaskActivityProxy()
      {
         super(NAME);
      }
      
      public function getInfo(param1:* = null) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_TASKACTIVITY_GETINFO,this.getInfoResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TASKACTIVITY_GETINFO,new SocketCallback(NetConst.CS_TASKACTIVITY_GETINFO));
      }
      
      private function getInfoResult(param1:SocketDataEvent) : void
      {
         var _loc3_:* = undefined;
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_TASKACTIVITY_GETINFO,this.getInfoResult);
         if(param1.data == "err")
         {
            return;
         }
         TaskActivityManager.getInstance().curTaskDay = param1.data.curTaskDay;
         TaskActivityManager.getInstance().curTaskTimes = param1.data.curTaskTimes;
         var _loc2_:Array = [];
         for(_loc3_ in param1.data.finished)
         {
            _loc2_[_loc3_] = param1.data.finished[_loc3_];
         }
         TaskActivityManager.getInstance().finished = _loc2_;
         AppFacade.instance.sendNotification(NoticeConst.TASKACTIVITY_UPDATE);
      }
      
      public function getReward(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_TASKACTIVITY_REWARD,this.getRewardResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TASKACTIVITY_REWARD,new SocketCallback(NetConst.CS_TASKACTIVITY_REWARD,[param1,param2]),param1);
      }
      
      private function getRewardResult(param1:SocketDataEvent) : void
      {
         var _loc5_:* = undefined;
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_TASKACTIVITY_REWARD,this.getRewardResult);
         if(param1.data == "err")
         {
            return;
         }
         var _loc2_:int = int(param1.callbackParames[0]);
         TaskActivityManager.getInstance().finished[_loc2_] = 1;
         var _loc3_:int = int(param1.callbackParames[1]);
         var _loc4_:TaskActivityInfo = TaskActivityManager.getInstance().getTaskByTaskID(_loc3_);
         _loc4_.addReward();
         for(_loc5_ in param1.data.baginfo)
         {
            MainData.getInstance().bagData.setGridItem(int(_loc5_),ItemFactory.creatItem(param1.data.baginfo[_loc5_]));
         }
         AppFacade.instance.sendNotification(NoticeConst.TASKACTIVITY_UPDATE);
      }
      
      public function finishByGold(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_TASKACTIVITY_FINISHBYGOLD,this.finishByGoldResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TASKACTIVITY_FINISHBYGOLD,new SocketCallback(NetConst.CS_TASKACTIVITY_FINISHBYGOLD,[param2]),param1);
      }
      
      private function finishByGoldResult(param1:SocketDataEvent) : void
      {
         var _loc3_:* = undefined;
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_TASKACTIVITY_FINISHBYGOLD,this.finishByGoldResult);
         if(param1.data == "err")
         {
            return;
         }
         TaskActivityManager.getInstance().curTaskDay = param1.data.curTaskDay;
         TaskActivityManager.getInstance().curTaskTimes = param1.data.curTaskTimes;
         var _loc2_:Array = [];
         for(_loc3_ in param1.data.finished)
         {
            _loc2_[_loc3_] = param1.data.finished[_loc3_];
         }
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - param1.callbackParames[0];
         TaskActivityManager.getInstance().finished = _loc2_;
         AppFacade.instance.sendNotification(NoticeConst.TASKACTIVITY_UPDATE);
      }
   }
}

