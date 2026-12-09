package game.modules.task
{
   import game.data.MainData;
   import game.data.task.TaskInfo;
   import game.data.task.enum.TaskState;
   import game.data.task.enum.TaskUpdateType;
   import game.manager.XmlManager;
   import game.modules.guide.manager.GuideManager;
   import game.modules.task.autoway.MapLine;
   import game.modules.task.enum.TextLinkCmdType;
   import game.modules.task.guide.GuideTools;
   import game.modules.task.model.CmdData;
   import game.modules.task.model.TaskMainType;
   import game.modules.task.model.TaskStateUtil;
   import game.modules.task.model.TaskTools;
   import game.modules.task.stepOpen.StepOpenManager;
   import game.modules.task.view.TaskTips;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import org.puremvc.as3.interfaces.INotification;
   
   public class NPCTaskMediator extends TaskMediator
   {
      
      private var taskTips:TaskTips;
      
      public function NPCTaskMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         this.taskTips = new TaskTips();
         GuideTools.ins.init();
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Object = null;
         var _loc5_:TaskInfo = null;
         var _loc6_:Object = null;
         switch(param1.getName())
         {
            case NoticeConst.SC_CLICKNPC:
               if(!TaskTools.inTown())
               {
                  return;
               }
               _loc2_ = int(param1.getBody());
               handlerClickNpc(_loc2_);
               GuideManager.getInstance().openNpcDialog(_loc2_);
               break;
            case NoticeConst.TASK_CLICKCMD:
               handlerClickCmd(param1.getBody() as CmdData);
               break;
            case NoticeConst.SC_TASKLIST:
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_TaskTrack));
               this.sendNotification(NoticeConst.TASK_INIT_TASKINFO);
               this.sendNotification(NoticeConst.TASK_INIT_TRACK);
               for each(_loc5_ in MainData.getInstance().taskData.list)
               {
                  TaskStateUtil.updateTaskState(_loc5_.taskId,_loc5_.taskState);
               }
               TaskStateUtil.updateAll();
               this.initTaskGuide();
               break;
            case NoticeConst.SC_TASKREFRESH:
               this.refreshTask(param1.getBody() as Array);
               break;
            case NoticeConst.TASK_LINKCLICK:
               this.handlerLinkClick(param1.getBody()[0],param1.getBody()[1]);
               break;
            case NoticeConst.START_TALK:
               if(param1.getBody().hasOwnProperty("stepid"))
               {
                  _loc6_ = param1.getBody();
                  controlTalk(_loc6_.talkid,_loc6_.stepid);
               }
               else
               {
                  super.startTalk(int(param1.getBody()));
               }
               break;
            case NoticeConst.TASK_SHOWACCEPT:
               this.taskTips.show(TaskTips.accept);
               break;
            case NoticeConst.TASK_SHOWCOMPLETE:
               this.taskTips.show(TaskTips.complete);
               break;
            case NoticeConst.COPYEXITCLICK:
               _loc3_ = Boolean(param1.getBody()) && param1.getBody().hasOwnProperty("taskId") ? int(param1.getBody().taskId) : 0;
               _loc4_ = MapLine.instance.getGoCopyData();
               sendNotification(NoticeConst.AUTOWAY_CLEAR);
               if(!TaskTools.inTown())
               {
                  return;
               }
               if(TaskTools.isHangUp())
               {
                  return;
               }
               if(_loc4_)
               {
                  sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.COPY_CHOOSER,0,{
                     "chooserID":_loc4_.gpCopyId,
                     "currentCopyID":_loc4_.copyId,
                     "autoEnter":true,
                     "taskId":_loc3_
                  },true,true));
               }
               else
               {
                  sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.COPY_CHOOSER,0,null,true,true));
               }
               trace("点击副本传送点");
               break;
            case NoticeConst.AUTOWAY_CLEAR:
               MapLine.instance.isRun = false;
               MapLine.instance.targetData = null;
               break;
            case NoticeConst.TASK_CHAPTERSHOW:
               this.taskTips.showChapter(param1.getBody().toString());
         }
      }
      
      private function handlerLinkClick(param1:String, param2:int) : void
      {
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc3_:Array = param1.split("#");
         _loc4_ = _loc3_[1].toString().split("|");
         switch(int(_loc3_[0]))
         {
            case TextLinkCmdType.gotoNPC:
               _loc5_ = int(_loc4_[0]);
               MapLine.instance.findNpc(_loc5_);
               break;
            case TextLinkCmdType.gotoEXIT:
               MapLine.instance.findCopy(_loc4_[0],_loc4_[1],param2);
         }
      }
      
      public function refreshTask(param1:Array) : void
      {
         var _loc8_:int = 0;
         var _loc9_:TaskInfo = null;
         var _loc10_:TaskInfo = null;
         var _loc2_:Object = new Object();
         var _loc3_:Array = [];
         var _loc4_:Array = [];
         var _loc5_:Array = [];
         var _loc6_:Array = [];
         var _loc7_:int = 0;
         while(_loc7_ < param1.length)
         {
            _loc8_ = int(param1[_loc7_]);
            _loc7_++;
            _loc9_ = param1[_loc7_];
            _loc6_.push(_loc9_.taskId);
            switch(_loc8_)
            {
               case TaskUpdateType.add:
                  MainData.getInstance().taskData.list[_loc9_.taskId] = _loc9_;
                  TaskStateUtil.updateTaskState(_loc9_.taskId,_loc9_.taskState);
                  _loc3_.push(_loc9_);
                  break;
               case TaskUpdateType.del:
                  delete MainData.getInstance().taskData.list[_loc9_.taskId];
                  TaskStateUtil.updateTaskState(_loc9_.taskId,TaskState.t_Del);
                  _loc4_.push(_loc9_);
                  break;
               case TaskUpdateType.update:
                  if(_loc9_.taskState == TaskState.t_Complete && XmlManager.taskConf[_loc9_.taskId].@mainType != TaskMainType.line_Main)
                  {
                     delete MainData.getInstance().taskData.list[_loc9_.taskId];
                     TaskStateUtil.updateTaskState(_loc9_.taskId,TaskState.t_Del);
                     _loc4_.push(_loc9_);
                  }
                  else if(!MainData.getInstance().taskData.list[_loc9_.taskId])
                  {
                     MainData.getInstance().taskData.list[_loc9_.taskId] = _loc9_;
                     TaskStateUtil.updateTaskState(_loc9_.taskId,_loc9_.taskState);
                     _loc3_.push(_loc9_);
                  }
                  else
                  {
                     TaskStateUtil.updateTaskState(_loc9_.taskId,_loc9_.taskState);
                     _loc10_ = MainData.getInstance().taskData.getTaskInfo(_loc9_.taskId);
                     MainData.getInstance().taskData.list[_loc9_.taskId] = _loc9_;
                     _loc5_.push(_loc10_);
                  }
            }
            _loc7_++;
         }
         _loc2_.add = _loc3_;
         _loc2_.del = _loc4_;
         _loc2_.update = _loc5_;
         AppFacade.instance.sendNotification(NoticeConst.TASK_INFO_REFRESH,_loc2_);
         TaskStateUtil.updateAll();
         StepOpenManager.ins.taskChangeCheck(_loc6_);
         this.taskChangeGuide(_loc6_);
      }
      
      public function initTaskGuide() : void
      {
         var _loc1_:TaskInfo = null;
         var _loc2_:XML = null;
         for each(_loc1_ in MainData.getInstance().taskData.list)
         {
            _loc2_ = XmlManager.taskConf[_loc1_.taskId];
            if(_loc2_.@mainType == TaskMainType.line_Main && _loc1_.taskState != TaskState.t_Complete || _loc2_.@mainType != TaskMainType.line_Main)
            {
               GuideManager.getInstance().updateGuide(_loc1_.taskId,_loc1_.taskState,true);
            }
         }
      }
      
      public function taskChangeGuide(param1:Array) : void
      {
         var _loc7_:int = 0;
         var _loc8_:XML = null;
         var _loc9_:TaskInfo = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         while(_loc4_ < param1.length)
         {
            _loc7_ = int(param1[_loc4_]);
            _loc8_ = XmlManager.taskConf[_loc7_];
            _loc9_ = MainData.getInstance().taskData.getTaskInfo(_loc7_);
            if(!_loc9_)
            {
               _loc2_ = _loc7_;
            }
            else if(_loc9_.taskState == TaskState.t_Complete)
            {
               _loc2_ = _loc7_;
            }
            else
            {
               _loc3_ = _loc7_;
            }
            _loc4_++;
         }
         var _loc5_:TaskInfo = MainData.getInstance().taskData.getTaskInfo(_loc2_);
         var _loc6_:int = _loc5_ ? _loc5_.taskState : TaskState.t_Complete;
         if(_loc2_)
         {
            GuideManager.getInstance().updateGuide(_loc2_,_loc6_);
         }
         _loc5_ = MainData.getInstance().taskData.getTaskInfo(_loc3_);
         _loc6_ = _loc5_ ? _loc5_.taskState : TaskState.t_Complete;
         if(_loc3_)
         {
            GuideManager.getInstance().updateGuide(_loc3_,_loc6_);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_CLICKNPC,NoticeConst.TASK_CLICKCMD,NoticeConst.SC_TASKLIST,NoticeConst.SC_TASKREFRESH,NoticeConst.TASK_LINKCLICK,NoticeConst.START_TALK,NoticeConst.TASK_SHOWACCEPT,NoticeConst.TASK_SHOWCOMPLETE,NoticeConst.COPYEXITCLICK,NoticeConst.AUTOWAY_CLEAR,NoticeConst.TASK_CHAPTERSHOW];
      }
   }
}

