package game.modules.task.view
{
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.task.TaskInfo;
   import game.data.task.enum.TaskState;
   import game.manager.XmlManager;
   import game.modules.task.model.TaskMainType;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TrackingWinMediator extends PirateMediator
   {
      
      public static var NAME:String = "TrackingWinMediator";
      
      private var _view:TrackingWin;
      
      public function TrackingWinMediator(param1:String = null, param2:Object = null)
      {
         var mediatorName:String = param1;
         var viewComponent:Object = param2;
         super(NAME,viewComponent);
         this._view = viewComponent as TrackingWin;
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
         return [NoticeConst.TASK_INIT_TRACK,NoticeConst.TASK_INFO_REFRESH,NoticeConst.STAGE_RESIZE,NoticeConst.TASKTRACKING_SHOWGUIDE,NoticeConst.TASKTRACKING_HIDEGUIDE];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.TASK_INIT_TRACK:
               this._view.initTask();
               break;
            case NoticeConst.TASK_INFO_REFRESH:
               this.taskinfoRefresh(param1.getBody());
               break;
            case NoticeConst.STAGE_RESIZE:
               this._view.x = Core.stgW - 172;
               this._view.y = 170;
               break;
            case NoticeConst.TASKTRACKING_SHOWGUIDE:
               this._view.checkGuide();
               break;
            case NoticeConst.TASKTRACKING_HIDEGUIDE:
               this._view.hideGuide();
         }
      }
      
      private function taskinfoRefresh(param1:Object) : void
      {
         var _loc5_:TaskInfo = null;
         var _loc6_:TaskInfo = null;
         var _loc7_:TaskInfo = null;
         var _loc2_:Array = param1.add as Array;
         var _loc3_:Array = param1.del as Array;
         var _loc4_:Array = param1.update as Array;
         for each(_loc5_ in _loc3_)
         {
            this._view.delTask(_loc5_.taskId,false);
         }
         for each(_loc5_ in _loc2_)
         {
            this._view.addTask(_loc5_.taskId,false);
         }
         for each(_loc6_ in _loc4_)
         {
            _loc7_ = MainData.getInstance().taskData.getTaskInfo(_loc6_.taskId);
            if(_loc7_.taskState != _loc6_.taskState)
            {
               if(XmlManager.taskConf[_loc7_.taskId].@mainType == TaskMainType.line_Main && _loc7_.taskState == TaskState.t_Complete)
               {
                  this._view.delTask(_loc7_.taskId,false);
               }
               else if(_loc6_.taskState == TaskState.t_NoAccept || _loc6_.taskState == TaskState.t_canAccept || _loc7_.taskState == TaskState.t_canAccept)
               {
                  this._view.delTask(_loc6_.taskId,false);
                  this._view.addTask(_loc7_.taskId,false);
               }
               else
               {
                  this._view.updateTask(_loc7_.taskId,false);
               }
            }
            else
            {
               this._view.updateTask(_loc7_.taskId,false);
            }
         }
         this._view.refreshNow();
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

