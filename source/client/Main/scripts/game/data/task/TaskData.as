package game.data.task
{
   import flash.display.MovieClip;
   import game.data.BindableData;
   import game.data.MainData;
   import game.data.task.enum.TaskState;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.modules.task.model.TaskMainType;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.net.NetConst;
   import mmo.Core;
   
   public class TaskData extends BindableData
   {
      
      public var firstGameEffectid:int = 1;
      
      public var list:Object = new Object();
      
      public function TaskData()
      {
         super();
      }
      
      public function getTaskInfo(param1:int) : TaskInfo
      {
         return this.list[param1] as TaskInfo;
      }
      
      public function getTaskEffect(param1:int) : Array
      {
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc6_:String = null;
         var _loc7_:Array = null;
         var _loc8_:TaskInfo = null;
         var _loc2_:Array = [];
         var _loc3_:String = XmlManager.townConf[param1].@effectid;
         if(_loc3_ != "")
         {
            _loc4_ = _loc3_.split(",");
            _loc5_ = 0;
            while(_loc5_ < _loc4_.length)
            {
               _loc6_ = _loc4_[_loc5_];
               _loc7_ = _loc6_.split("|");
               _loc8_ = this.list[int(_loc7_[1])];
               if((Boolean(_loc8_)) && Boolean(_loc8_.taskState != TaskState.t_Complete) || !_loc8_)
               {
                  _loc2_.push(UrlManager.getChapterEffectUrl(_loc7_[0]));
               }
               _loc5_++;
            }
         }
         if(MainData.getInstance().userData.isFirstGame)
         {
            _loc2_.push(UrlManager.getChapterEffectUrl(this.firstGameEffectid));
         }
         return _loc2_;
      }
      
      public function stopEffect(param1:int) : void
      {
         var _loc3_:String = null;
         var _loc4_:MovieClip = null;
         var _loc2_:Array = this.getTaskEffect(param1);
         for each(_loc3_ in _loc2_)
         {
            _loc4_ = Core.dataLib.getObject(_loc3_) as MovieClip;
            _loc4_.stop();
            if(_loc4_.numChildren > 0)
            {
               MovieClip(_loc4_.getChildAt(0)).stop();
            }
         }
      }
      
      public function hasTask(param1:int) : Boolean
      {
         return Boolean(this.list[param1]);
      }
      
      public function hasTaskForState(param1:int, param2:int) : Boolean
      {
         var _loc3_:TaskInfo = this.list[param1];
         if(!_loc3_)
         {
            return false;
         }
         return _loc3_.taskState == param2;
      }
      
      public function hasExecutingTask(param1:int) : Boolean
      {
         if(!this.list[param1])
         {
            return false;
         }
         var _loc2_:TaskInfo = this.list[param1];
         return _loc2_.taskState == TaskState.t_Execute;
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_TASK_GETALLTASK;
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         var _loc4_:TaskInfo = null;
         var _loc6_:Object = null;
         var _loc7_:Object = null;
         var _loc8_:Object = null;
         var _loc9_:int = 0;
         var _loc10_:TaskInfo = null;
         var _loc11_:int = 0;
         var _loc12_:TaskInfo = null;
         var _loc2_:Object = param1;
         var _loc3_:Object = _loc2_["accept"];
         var _loc5_:Array = [];
         for each(_loc6_ in _loc3_)
         {
            _loc4_ = new TaskInfo();
            _loc4_.taskId = _loc6_.taskId;
            _loc4_.taskState = _loc6_.status;
            _loc4_.completeNum = _loc6_.completeNum;
            _loc7_ = _loc6_["va_task"];
            if(_loc7_)
            {
               for each(_loc8_ in _loc7_)
               {
                  _loc4_.moreData[_loc8_["key"]] = _loc8_;
               }
            }
            if(XmlManager.taskConf[_loc4_.taskId].@mainType == TaskMainType.line_Main)
            {
               _loc5_.push({
                  "id":_loc4_.taskId,
                  "order":int(XmlManager.taskConf[_loc4_.taskId].@order)
               });
            }
            this.list[_loc4_.taskId] = _loc4_;
         }
         _loc3_ = _loc2_["canAccept"];
         for each(_loc6_ in _loc3_)
         {
            _loc4_ = new TaskInfo();
            _loc4_.taskId = _loc6_.taskId;
            _loc4_.taskState = TaskState.t_canAccept;
            _loc4_.completeNum = _loc6_.completeNum;
            this.list[_loc4_.taskId] = _loc4_;
            if(XmlManager.taskConf[_loc4_.taskId].@mainType == TaskMainType.line_Main)
            {
               _loc5_.push({
                  "id":_loc4_.taskId,
                  "order":int(XmlManager.taskConf[_loc4_.taskId].@order)
               });
            }
         }
         _loc3_ = _loc2_["complete"];
         for each(_loc6_ in _loc3_)
         {
            _loc4_ = new TaskInfo();
            _loc4_.taskId = _loc6_.taskId;
            _loc4_.taskState = TaskState.t_Complete;
            _loc4_.completeNum = _loc6_.completeNum;
            this.list[_loc4_.taskId] = _loc4_;
            if(XmlManager.taskConf[_loc4_.taskId].@mainType == TaskMainType.line_Main)
            {
               _loc5_.push({
                  "id":_loc4_.taskId,
                  "order":int(XmlManager.taskConf[_loc4_.taskId].@order)
               });
            }
         }
         if(_loc5_.length)
         {
            _loc5_.sortOn("order",Array.NUMERIC);
            _loc9_ = int(_loc5_.pop().id);
            _loc10_ = this.list[_loc9_];
            _loc11_ = int(XmlManager.taskConf[_loc9_].@nextTaskId);
            _loc12_ = this.list[_loc11_];
            if(Boolean(_loc11_) && Boolean(!_loc12_) && _loc10_.taskState == TaskState.t_Complete)
            {
               _loc4_ = new TaskInfo();
               _loc4_.taskId = _loc11_;
               _loc4_.taskState = TaskState.t_NoAccept;
               this.list[_loc4_.taskId] = _loc4_;
            }
         }
         AppFacade.instance.sendNotification(NoticeConst.SC_TASKLIST);
      }
      
      override public function getOpenSwitchEnums() : Array
      {
         return [];
      }
   }
}

