package game.data.task.enum
{
   public class TaskState
   {
      
      public static var t_Finish:int = 1;
      
      public static var t_canAccept:int = 2;
      
      public static var t_Execute:int = 3;
      
      public static var t_Complete:int = 4;
      
      public static var t_Lost:int = 5;
      
      public static var t_NoAccept:int = 6;
      
      public static var t_Del:int = 999;
      
      public function TaskState()
      {
         super();
      }
   }
}

