package game.modules.task.view.com
{
   import flash.display.Sprite;
   import game.data.MainData;
   import game.data.task.TaskInfo;
   import game.data.task.enum.TaskState;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.enum.ScrollRenderMode;
   
   public class TrackingPane extends UISprite
   {
      
      private var tagArr:Array = [];
      
      public var isOn:Boolean = true;
      
      public var sPane:ScrollPane;
      
      private var pane:Sprite;
      
      public var isCanAccept:Boolean;
      
      private var maxCount:int = 5;
      
      private var taskDic:Object = {};
      
      public function TrackingPane()
      {
         super();
         this.sPane = new ScrollPane(177,170);
         addChild(this.sPane);
         this.pane = new Sprite();
         this.sPane.renderMode = ScrollRenderMode.renderView;
         this.pane.mouseEnabled = false;
         this.sPane.addToPane(this.pane);
      }
      
      public function get curNum() : int
      {
         return this.pane.numChildren;
      }
      
      public function initTask() : void
      {
         var _loc1_:TaskInfo = null;
         for each(_loc1_ in MainData.getInstance().taskData.list)
         {
            if(this.isCanAccept)
            {
               if(_loc1_.taskState == TaskState.t_canAccept || _loc1_.taskState == TaskState.t_NoAccept)
               {
                  this.makeTrackTag(_loc1_);
               }
            }
            else if(_loc1_.taskState != TaskState.t_canAccept && _loc1_.taskState != TaskState.t_Complete && _loc1_.taskState != TaskState.t_NoAccept)
            {
               this.makeTrackTag(_loc1_);
            }
         }
         this.refreshUI();
      }
      
      public function chkTask(param1:int) : Boolean
      {
         return this.taskDic[param1];
      }
      
      public function addTask(param1:int, param2:Boolean = true) : void
      {
         if(!this.chkTask(param1))
         {
            this.taskDic[param1] = true;
            this.makeTrackTag(MainData.getInstance().taskData.list[param1] as TaskInfo);
            param2 && this.refreshUI();
         }
      }
      
      private function makeTrackTag(param1:TaskInfo) : TrackTag
      {
         var _loc2_:TaskInfo = MainData.getInstance().taskData.list[param1.taskId];
         var _loc3_:TrackTag = new TrackTag();
         _loc3_.initData(_loc2_);
         this.pane.addChild(_loc3_);
         this.tagArr.push(_loc3_);
         this.taskDic[param1.taskId] = _loc3_;
         return _loc3_;
      }
      
      public function updateTask(param1:int, param2:Boolean = true) : void
      {
         if(!this.chkTask(param1))
         {
            return;
         }
         var _loc3_:TaskInfo = MainData.getInstance().taskData.list[param1];
         var _loc4_:TrackTag = this.taskDic[_loc3_.taskId];
         _loc4_.initData(_loc3_);
         param2 && this.refreshUI();
      }
      
      public function delTask(param1:int, param2:Boolean = true) : void
      {
         var _loc3_:TrackTag = null;
         if(this.chkTask(param1))
         {
            _loc3_ = this.taskDic[param1] as TrackTag;
            this.tagArr.splice(this.tagArr.indexOf(_loc3_),1);
            _loc3_.parent.removeChild(_loc3_);
            _loc3_.dispose();
            delete this.taskDic[param1];
            param2 && this.refreshUI();
         }
      }
      
      public function clearAll() : void
      {
         var _loc1_:TrackTag = null;
         for each(_loc1_ in this.tagArr)
         {
            this.pane.removeChild(_loc1_);
         }
         this.tagArr = [];
         this.taskDic = {};
      }
      
      private function refreshPos() : void
      {
         var _loc1_:int = 0;
         while(_loc1_ < this.tagArr.length)
         {
            if(_loc1_ != 0)
            {
               this.tagArr[_loc1_].y = this.tagArr[_loc1_ - 1].y + this.tagArr[_loc1_ - 1].height;
            }
            else
            {
               this.tagArr[_loc1_].y = 0;
            }
            _loc1_++;
         }
      }
      
      public function refreshUI() : void
      {
         this.tagArr.sortOn(["taskstate","taskMainType","taskid"],[Array.NUMERIC,Array.NUMERIC,Array.NUMERIC | Array.DESCENDING]);
         this.refreshPos();
         this.sPane.updateUI();
      }
   }
}

