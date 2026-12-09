package game.data.task
{
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.data.BindableData;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.data.task.enum.TaskState;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.net.NetConst;
   import util.time.TimeManager;
   
   public class DayTaskData extends BindableData
   {
      
      private var isRun:Boolean;
      
      private var timer:Timer;
      
      public var levelid:int;
      
      public var integral:Number = 0;
      
      public var complete_num:int = 0;
      
      public var targetList:Array = [];
      
      public var taskList:Object = {};
      
      public var integral_reward:Array;
      
      public var freeCount:int;
      
      public function DayTaskData()
      {
         super();
         this.timer = new Timer(0);
         this.timer.addEventListener(TimerEvent.TIMER,this.timerrun);
      }
      
      public function getTaskForId(param1:int) : Array
      {
         var _loc3_:DayTaskInfo = null;
         var _loc2_:Array = [];
         for each(_loc3_ in this.taskList)
         {
            _loc2_.push(_loc3_);
         }
         return _loc2_;
      }
      
      public function getTaskInfoForState(param1:int) : DayTaskInfo
      {
         var _loc2_:DayTaskInfo = null;
         for each(_loc2_ in this.taskList)
         {
            if(_loc2_.taskState == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function getTaskForPos(param1:int) : DayTaskInfo
      {
         var _loc2_:DayTaskInfo = null;
         var _loc3_:DayTaskInfo = null;
         for each(_loc3_ in this.taskList)
         {
            if(_loc3_.pos == param1)
            {
               _loc2_ = _loc3_;
               break;
            }
         }
         return _loc2_;
      }
      
      public function getTaskForKey(param1:int, param2:int) : DayTaskInfo
      {
         return this.taskList[param1 + "_" + param2];
      }
      
      public function timerrun(param1:Event) : void
      {
         this.timer.stop();
         this.timer.delay = this.getNextTime();
         this.timer.start();
         AppFacade.instance.sendNotification(NoticeConst.CS_DAYTASK_GETINFO);
      }
      
      private function getNextTime() : Number
      {
         var _loc1_:Date = null;
         if(TimeManager.getInstance().getHour() < 4)
         {
            _loc1_ = new Date(TimeManager.getInstance().getYear(),TimeManager.getInstance().getMonth(),TimeManager.getInstance().getDate(),4);
         }
         else
         {
            _loc1_ = new Date(TimeManager.getInstance().getYear(),TimeManager.getInstance().getMonth(),TimeManager.getInstance().getDate(),4);
            _loc1_.time += 24 * 60 * 60 * 1000;
         }
         _loc1_.time += 1000;
         return _loc1_.time - TimeManager.getInstance().getTime();
      }
      
      public function startTimer() : void
      {
         if(this.isRun)
         {
            return;
         }
         this.isRun = true;
         this.timer.delay = this.getNextTime();
         this.timer.start();
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_DAYTASK_GETINFO;
      }
      
      public function update(param1:Object) : void
      {
         this.parseProtoData(param1);
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         var _loc2_:DayTaskInfo = null;
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         this.levelid = param1["level"];
         this.integral = param1["integral"];
         this.complete_num = param1["complete_num"];
         this.freeCount = param1["left_free_refresh_num"];
         this.targetList = [];
         this.integral_reward = [];
         this.taskList = {};
         for each(_loc3_ in param1["target_type"])
         {
            _loc2_ = new DayTaskInfo();
            _loc2_.taskType = _loc3_["type"];
            _loc4_ = int(_loc3_["complete"]);
            _loc2_.taskState = _loc4_ ? TaskState.t_Complete : TaskState.t_Execute;
            this.targetList.push(_loc2_);
         }
         for each(_loc3_ in param1["canAccept"])
         {
            _loc2_ = new DayTaskInfo();
            _loc2_.taskid = _loc3_.taskId;
            _loc2_.taskState = TaskState.t_canAccept;
            _loc2_.count = _loc3_.count;
            _loc2_.pos = _loc3_.pos;
            this.taskList[_loc2_.key] = _loc2_;
         }
         for each(_loc3_ in param1["accept"])
         {
            _loc2_ = new DayTaskInfo();
            _loc2_.taskid = _loc3_["taskId"];
            _loc2_.taskState = _loc3_["status"];
            _loc2_.count = _loc3_["count"];
            _loc2_.pos = _loc3_.pos;
            this.taskList[_loc2_.key] = _loc2_;
         }
         for each(_loc3_ in param1["integral_reward"])
         {
            this.integral_reward.push(int(_loc3_));
         }
         this.startTimer();
         AppFacade.instance.sendNotification(NoticeConst.DAYTASK_STATECHANGE);
      }
      
      override public function getOpenSwitchEnums() : Array
      {
         return [OpenSwitchEnum.step28];
      }
   }
}

