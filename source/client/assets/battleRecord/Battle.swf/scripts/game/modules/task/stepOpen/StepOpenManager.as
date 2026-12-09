package game.modules.task.stepOpen
{
   import game.data.MainData;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.data.task.TaskInfo;
   import game.data.task.enum.TaskState;
   import game.manager.XmlManager;
   import game.modules.task.model.TaskMainType;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   
   public class StepOpenManager
   {
      
      private static var _ins:StepOpenManager;
      
      private var dic:Object;
      
      private var noneTask:int = 100;
      
      public function StepOpenManager()
      {
         super();
         this.dic = {};
         this.init();
      }
      
      public static function get ins() : StepOpenManager
      {
         if(!_ins)
         {
            _ins = new StepOpenManager();
         }
         return _ins;
      }
      
      private function init() : void
      {
         var _loc1_:XML = null;
         var _loc2_:StepOpenInfo = null;
         for each(_loc1_ in XmlManager.opentermConf.elements())
         {
            _loc2_ = this.getStepOpenInfo(_loc1_.@taskid);
            _loc2_.addState(_loc1_.@state,_loc1_.@type);
         }
      }
      
      private function getStepOpenInfo(param1:int) : StepOpenInfo
      {
         var _loc2_:StepOpenInfo = this.dic[param1];
         if(!_loc2_)
         {
            _loc2_ = new StepOpenInfo();
            _loc2_.taskid = param1;
            this.dic[param1] = _loc2_;
         }
         return _loc2_;
      }
      
      private function getTaskState(param1:int) : int
      {
         var _loc2_:TaskInfo = MainData.getInstance().taskData.getTaskInfo(param1);
         if(!_loc2_)
         {
            if(XmlManager.taskConf[param1].@mainType != TaskMainType.line_Main)
            {
               return TaskState.t_Complete;
            }
            return this.noneTask;
         }
         return _loc2_.taskState;
      }
      
      public function taskChangeCheck(param1:Array) : void
      {
         var _loc2_:int = 0;
         for each(_loc2_ in param1)
         {
            this.changeCheck(_loc2_);
         }
      }
      
      private function changeCheck(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc2_:int = this.getTaskState(param1);
         var _loc3_:StepOpenInfo = this.dic[param1];
         if(!_loc3_)
         {
            return;
         }
         var _loc4_:Array = _loc3_.getTypeArr(_loc2_);
         if(!_loc4_)
         {
            return;
         }
         for each(_loc5_ in _loc4_)
         {
            if(!MainData.getInstance().openSwitchData.isAlreadyOpen(_loc5_))
            {
               MainData.getInstance().openSwitchData.openStep(_loc5_);
               AppFacade.instance.sendNotification(OpenSwitchEnum.getNoticeName(_loc5_));
               AppFacade.instance.sendNotification(NoticeConst.OPEN_NEWSTEP,_loc5_);
               trace("--------------------发送节点打开",OpenSwitchEnum.getNoticeName(_loc5_));
            }
         }
      }
   }
}

