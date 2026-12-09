package game.modules.task.view.com
{
   import game.data.MainData;
   import game.data.task.TaskInfo;
   import game.data.task.enum.TaskState;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.task.model.TaskMainType;
   import mmo.ui.control.ClassFactory;
   import mmo.ui.control.tree.Tree;
   import util.Globalization;
   
   public class TaskTree extends Tree
   {
      
      public var isMainTree:Boolean;
      
      public function TaskTree()
      {
         super(new ClassFactory(TaskTreeGpNode),new ClassFactory(TaskTreeNode),22,191);
         this.canSelectGpBtn = true;
         this.focusGpBtn = false;
         this.hGap = 6;
         this.setSelectedSkin(UIManager.getUISkin("areaBack"));
         this.setFocusSkin(UIManager.getUISkin("text_bg3"));
      }
      
      public function initTask() : void
      {
         var _loc1_:TaskInfo = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         clearAll();
         if(this.isMainTree)
         {
            this.sortFieldName = ["order"];
            _loc2_ = this.getMaxChapterId();
            _loc3_ = 1;
            while(_loc3_ <= _loc2_)
            {
               this.addGp(_loc3_.toString(),XmlManager.chapter[_loc3_].@name);
               _loc3_++;
            }
         }
         else
         {
            this.sortFieldName = ["rLevel"];
            this.addGp("1",Globalization.zhixianrenwu);
         }
         for each(_loc1_ in MainData.getInstance().taskData.list)
         {
            this.addTask(_loc1_);
         }
      }
      
      public function getMaxChapterId() : int
      {
         var _loc1_:XML = null;
         var _loc3_:TaskInfo = null;
         var _loc2_:int = 1;
         for each(_loc3_ in MainData.getInstance().taskData.list)
         {
            _loc1_ = XmlManager.taskConf[_loc3_.taskId];
            if(int(_loc1_.@mainType) == TaskMainType.line_Main)
            {
               if(_loc3_.taskState != TaskState.t_NoAccept)
               {
                  if(int(_loc1_.@chapterId) > _loc2_)
                  {
                     _loc2_ = int(_loc1_.@chapterId);
                  }
               }
            }
         }
         return _loc2_;
      }
      
      public function updateTask(param1:TaskInfo, param2:TaskInfo = null) : void
      {
         if(Boolean(param2) && param2.taskState == TaskState.t_NoAccept)
         {
            this.addTask(param1);
            return;
         }
         var _loc3_:XML = XmlManager.taskConf[param1.taskId] as XML;
         var _loc4_:String = this.isMainTree ? _loc3_.@chapterId.toString() : "1";
         this.updateNode(param1.taskId.toString(),param1,_loc4_);
      }
      
      public function addTask(param1:TaskInfo) : void
      {
         var _loc2_:XML = XmlManager.taskConf[param1.taskId] as XML;
         if(_loc2_.@mainType == TaskMainType.line_Main && this.isMainTree)
         {
            if(param1.taskState == TaskState.t_NoAccept)
            {
               return;
            }
            if(!this.chkGp(_loc2_.@chapterId))
            {
               this.addGp(_loc2_.@chapterId,XmlManager.chapter[_loc2_.@chapterId].@name);
            }
            this.addToGp(_loc2_.@chapterId,param1.taskId.toString(),param1);
         }
         else if(_loc2_.@mainType != TaskMainType.line_Main && !this.isMainTree)
         {
            this.addToGp("1",param1.taskId.toString(),param1);
         }
      }
      
      public function delTask(param1:int) : void
      {
         var _loc2_:XML = XmlManager.taskConf[param1] as XML;
         if(this.isMainTree)
         {
            this.delFromGp(_loc2_.@chapterId,param1.toString());
         }
         else
         {
            this.delFromGp("1",param1.toString());
         }
      }
   }
}

