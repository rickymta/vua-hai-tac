package game.data.task
{
   public class DayTaskInfo
   {
      
      public var taskid:int;
      
      public var count:int;
      
      public var taskState:int;
      
      public var taskType:int;
      
      public var pos:int;
      
      public function DayTaskInfo()
      {
         super();
      }
      
      public function get key() : String
      {
         return this.taskid + "_" + this.pos;
      }
   }
}

