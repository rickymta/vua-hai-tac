package game.modules.task.model
{
   import game.data.task.enum.TaskState;
   import game.manager.XmlManager;
   import game.modules.task.enum.NpcTaskState;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   
   public class TaskStateUtil
   {
      
      private static var dic:Object = {};
      
      private static var changeDic:Object = {};
      
      public function TaskStateUtil()
      {
         super();
      }
      
      public static function getNpcTaskData(param1:int) : NpcTaskData
      {
         var _loc2_:NpcTaskData = null;
         if(!dic[param1])
         {
            _loc2_ = new NpcTaskData();
            _loc2_.npcid = param1;
            dic[param1] = _loc2_;
         }
         return dic[param1];
      }
      
      public static function updateAll() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.TASK_HEADSTATE_REFRESH,changeDic);
         changeDic = {};
      }
      
      public static function getNpcTaskState(param1:int) : int
      {
         if(!dic[param1])
         {
            return NpcTaskState.none;
         }
         return NpcTaskData(dic[param1]).currentState;
      }
      
      public static function updateTaskState(param1:int, param2:int) : void
      {
         var _loc6_:Boolean = false;
         var _loc3_:XML = XmlManager.taskConf[param1] as XML;
         var _loc4_:NpcTaskData = _loc3_.@acceptNpcId != "" ? getNpcTaskData(_loc3_.@acceptNpcId) : null;
         var _loc5_:NpcTaskData = _loc3_.@comNpcId != "" ? getNpcTaskData(_loc3_.@comNpcId) : null;
         switch(param2)
         {
            case TaskState.t_NoAccept:
               _loc5_ && _loc5_.delTask(param1);
               if(_loc4_)
               {
                  _loc4_.delTask(param1);
                  _loc4_.addTask(param1,param2);
               }
               break;
            case TaskState.t_canAccept:
               _loc5_ && _loc5_.delTask(param1);
               if(_loc4_)
               {
                  _loc4_.delTask(param1);
                  _loc4_.addTask(param1,param2);
               }
               break;
            case TaskState.t_Execute:
               _loc5_ && _loc5_.delTask(param1);
               if(_loc4_)
               {
                  _loc4_.delTask(param1);
                  _loc4_.addTask(param1,param2);
               }
               break;
            case TaskState.t_Del:
            case TaskState.t_Complete:
               _loc5_ && _loc5_.delTask(param1);
               _loc4_ && _loc4_.delTask(param1);
               break;
            case TaskState.t_Finish:
               _loc4_ && _loc4_.delTask(param1);
               if(_loc5_)
               {
                  _loc5_.delTask(param1);
                  _loc5_.addTask(param1,param2);
               }
         }
         if(_loc4_)
         {
            changeDic[_loc4_.npcid] = true;
            if(_loc4_.isNull())
            {
               delete dic[_loc4_.npcid];
            }
         }
         if(_loc5_)
         {
            changeDic[_loc5_.npcid] = true;
            if(_loc5_.isNull())
            {
               delete dic[_loc5_.npcid];
            }
         }
      }
   }
}

