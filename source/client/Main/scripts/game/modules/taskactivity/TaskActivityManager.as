package game.modules.taskactivity
{
   import game.data.taskactivity.TaskActivity;
   import game.data.taskactivity.TaskActivityInfo;
   import game.manager.XmlManager;
   import util.time.TimeManager;
   
   public class TaskActivityManager
   {
      
      private static var _instance:TaskActivityManager;
      
      private var _currentActivity:TaskActivity;
      
      private var _taskList:Array;
      
      private var _activityList:Array;
      
      public var curTaskDay:int;
      
      public var curTaskTimes:int;
      
      public var finished:Array;
      
      public var showEffect:Boolean = false;
      
      public function TaskActivityManager(param1:Singleton)
      {
         super();
      }
      
      public static function getInstance() : TaskActivityManager
      {
         return _instance = _instance || new TaskActivityManager(new Singleton());
      }
      
      public function canShow() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:Date = null;
         this.showEffect = true;
         for(_loc1_ in this.finished)
         {
            if(this.finished[_loc1_] == 0)
            {
               this.showEffect = true;
               return;
            }
         }
         _loc2_ = new Date(TimeManager.getInstance().getTime());
         if(_loc2_.date - this.currentActivity.startTime.date > this.curTaskDay)
         {
            this.showEffect = true;
            return;
         }
         this.showEffect = false;
      }
      
      public function get currentActivity() : TaskActivity
      {
         var _loc3_:TaskActivity = null;
         this._currentActivity = null;
         var _loc1_:int = int(this._activityList.length);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            _loc3_ = this._activityList[_loc2_];
            if(_loc3_.isActive())
            {
               this._currentActivity = _loc3_;
            }
            _loc2_++;
         }
         return this._currentActivity;
      }
      
      public function get taskList() : Array
      {
         return this._taskList;
      }
      
      public function getTaskByTaskID(param1:int) : TaskActivityInfo
      {
         var _loc2_:int = int(this.taskList.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if((this.taskList[_loc3_] as TaskActivityInfo).id == param1)
            {
               return this.taskList[_loc3_] as TaskActivityInfo;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function initXML() : void
      {
         var _loc7_:TaskActivity = null;
         var _loc8_:TaskActivityInfo = null;
         this._activityList = [];
         var _loc1_:XMLList = XmlManager.task_activityXML.children();
         var _loc2_:int = _loc1_.length();
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc7_ = new TaskActivity(_loc1_[_loc3_] as XML);
            this._activityList.push(_loc7_);
            _loc3_++;
         }
         this._taskList = [];
         var _loc4_:XMLList = XmlManager.task_activity_infoXML.children();
         var _loc5_:int = _loc4_.length();
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_)
         {
            _loc8_ = new TaskActivityInfo(_loc4_[_loc6_] as XML);
            this._taskList.push(_loc8_);
            _loc6_++;
         }
      }
   }
}

class Singleton
{
   
   public function Singleton()
   {
      super();
   }
}
