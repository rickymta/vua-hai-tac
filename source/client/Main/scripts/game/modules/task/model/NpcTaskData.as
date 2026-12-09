package game.modules.task.model
{
   import game.data.task.enum.TaskState;
   import game.modules.task.enum.NpcTaskState;
   
   public class NpcTaskData
   {
      
      private var numAccept:int = 0;
      
      private var numExcute:int = 0;
      
      private var numFinish:int = 0;
      
      private var numNoAccept:int = 0;
      
      private var dicAccept:Object = {};
      
      private var dicExcute:Object = {};
      
      private var dicFinish:Object = {};
      
      private var dicNoAccept:Object = {};
      
      public var npcid:int;
      
      public function NpcTaskData()
      {
         super();
      }
      
      public function get currentState() : int
      {
         if(this.numFinish)
         {
            return NpcTaskState.finish;
         }
         if(this.numAccept)
         {
            return NpcTaskState.canAccept;
         }
         if(this.numExcute)
         {
            return NpcTaskState.execute;
         }
         if(this.numNoAccept)
         {
            return NpcTaskState.noAccept;
         }
         return NpcTaskState.none;
      }
      
      public function addTask(param1:int, param2:int) : void
      {
         switch(param2)
         {
            case TaskState.t_canAccept:
               this.dicAccept[param1] = true;
               ++this.numAccept;
               break;
            case TaskState.t_Execute:
               this.dicExcute[param1] = true;
               ++this.numExcute;
               break;
            case TaskState.t_Finish:
               this.dicFinish[param1] = true;
               ++this.numFinish;
               break;
            case TaskState.t_NoAccept:
               this.dicNoAccept[param1] = true;
               ++this.numNoAccept;
         }
      }
      
      public function isNull() : Boolean
      {
         if(Boolean(this.numAccept) || Boolean(this.numExcute) || Boolean(this.numFinish) || Boolean(this.numNoAccept))
         {
            return false;
         }
         return true;
      }
      
      public function delTask(param1:int) : void
      {
         if(this.dicFinish[param1])
         {
            delete this.dicFinish[param1];
            --this.numFinish;
         }
         else if(this.dicAccept[param1])
         {
            delete this.dicAccept[param1];
            --this.numAccept;
         }
         else if(this.dicExcute[param1])
         {
            delete this.dicExcute[param1];
            --this.numExcute;
         }
         else if(this.dicNoAccept[param1])
         {
            delete this.dicNoAccept[param1];
            --this.numNoAccept;
         }
      }
   }
}

