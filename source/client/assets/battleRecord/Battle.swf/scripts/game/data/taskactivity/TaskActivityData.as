package game.data.taskactivity
{
   import game.data.BindableData;
   import game.modules.taskactivity.TaskActivityManager;
   import game.net.NetConst;
   
   public class TaskActivityData extends BindableData
   {
      
      public function TaskActivityData()
      {
         super();
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_TASKACTIVITY_GETINFO;
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         var _loc3_:* = undefined;
         TaskActivityManager.getInstance().curTaskDay = param1.curTaskDay;
         TaskActivityManager.getInstance().curTaskTimes = param1.curTaskTimes;
         var _loc2_:Array = [];
         for(_loc3_ in param1.finished)
         {
            _loc2_[_loc3_] = param1.finished[_loc3_];
         }
         TaskActivityManager.getInstance().finished = _loc2_;
         TaskActivityManager.getInstance().canShow();
      }
   }
}

