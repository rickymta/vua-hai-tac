package game.modules.task.stepOpen
{
   import game.data.task.enum.TaskState;
   
   public class StepOpenInfo
   {
      
      public var statedic:Object;
      
      public var taskid:int;
      
      public function StepOpenInfo()
      {
         super();
         this.statedic = {};
      }
      
      public function addState(param1:int, param2:int) : void
      {
         var _loc3_:Array = this.statedic[param1];
         if(!_loc3_)
         {
            _loc3_ = [];
            this.statedic[param1] = _loc3_;
         }
         if(_loc3_.indexOf(param2) == -1)
         {
            _loc3_.push(param2);
         }
      }
      
      public function getTypeArr(param1:int) : Array
      {
         if(!this.statedic[param1] && (param1 == TaskState.t_Execute || param1 == TaskState.t_Finish))
         {
            param1 = param1 == TaskState.t_Execute ? TaskState.t_Finish : TaskState.t_Execute;
         }
         return this.statedic[param1] as Array;
      }
   }
}

