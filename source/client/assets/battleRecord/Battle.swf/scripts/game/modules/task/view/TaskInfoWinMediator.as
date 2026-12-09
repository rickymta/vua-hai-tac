package game.modules.task.view
{
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.task.TaskInfo;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TaskInfoWinMediator extends PirateMediator
   {
      
      public static var NAME:String = "TaskInfoWinMediator";
      
      private var _view:TaskInfoWin;
      
      public function TaskInfoWinMediator(param1:String = null, param2:Object = null)
      {
         var mediatorName:String = param1;
         var viewComponent:Object = param2;
         super(NAME,viewComponent);
         this._view = viewComponent as TaskInfoWin;
         checkDataAvialable(function():*
         {
         });
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().taskData];
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.TASK_INIT_TASKINFO,NoticeConst.TASK_INFO_REFRESH];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         if(!this._view.isShow)
         {
            this._view.isChange = true;
            return;
         }
         switch(param1.getName())
         {
            case NoticeConst.TASK_INIT_TASKINFO:
               this._view.isShow && this._view.initdata();
               break;
            case NoticeConst.TASK_INFO_REFRESH:
               this.taskRefresh(param1.getBody());
         }
      }
      
      private function taskRefresh(param1:Object) : *
      {
         var _loc5_:TaskInfo = null;
         var _loc6_:TaskInfo = null;
         var _loc2_:Array = param1.add as Array;
         var _loc3_:Array = param1.del as Array;
         var _loc4_:Array = param1.update as Array;
         for each(_loc5_ in _loc3_)
         {
            this._view.delTask(_loc5_.taskId);
         }
         for each(_loc5_ in _loc2_)
         {
            this._view.addTask(_loc5_);
         }
         for each(_loc6_ in _loc4_)
         {
            this._view.updateTask(_loc6_.taskId,_loc6_);
         }
      }
      
      override public function onRegister() : void
      {
      }
      
      override public function onRemove() : void
      {
         this._view = null;
      }
   }
}

