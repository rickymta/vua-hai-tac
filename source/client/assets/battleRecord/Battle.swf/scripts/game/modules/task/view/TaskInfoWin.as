package game.modules.task.view
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.task.TaskInfo;
   import game.data.task.enum.TaskState;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.task.model.TaskMainType;
   import game.modules.task.view.com.TaskInfoPane;
   import game.modules.task.view.com.TaskTree;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.CheckBox;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.ButtonEvent;
   import mmo.ui.event.TreeEvent;
   import mmo.utils.AutoLoadBmp;
   import util.Globalization;
   
   public class TaskInfoWin extends PopUpWindow
   {
      
      private var mainTree:TaskTree;
      
      private var othTree:TaskTree;
      
      private var othTreePane:ScrollPane;
      
      private var mainTreePane:ScrollPane;
      
      private var othInfoPane:UISprite;
      
      private var mainInfoPane:UISprite;
      
      private var mainTaskInfoP:TaskInfoPane;
      
      private var othTaskInfoP:TaskInfoPane;
      
      private var chk:CheckBox;
      
      public var isChange:Boolean = true;
      
      private var abortBtn:Button;
      
      public var needselect:Boolean = true;
      
      public function TaskInfoWin()
      {
         super(590,400);
         this.isLive = true;
         this.setTitleImageData(AssetManager.getImgData("title_task"));
         AppFacade.instance.registerMediator(new TaskInfoWinMediator(null,this));
         this.initial();
      }
      
      override public function get posHeight() : Number
      {
         return 401;
      }
      
      override public function get posWidth() : Number
      {
         return 590;
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(TaskInfoWinMediator.NAME);
         super.dispose();
      }
      
      override public function show(param1:Object) : void
      {
         this.initdata();
         this.x = 234;
         this.y = 82;
      }
      
      private function autoSelect() : void
      {
         var _loc1_:TaskInfo = null;
         var _loc2_:TaskInfo = null;
         var _loc3_:XML = null;
         if(!MainData.getInstance().taskData.available)
         {
            return;
         }
         for each(_loc2_ in MainData.getInstance().taskData.list)
         {
            if(XmlManager.taskConf[_loc2_.taskId].@mainType == TaskMainType.line_Main && _loc2_.taskState != TaskState.t_Complete)
            {
               _loc1_ = _loc2_;
               break;
            }
         }
         if(_loc1_)
         {
            _loc3_ = XmlManager.taskConf[_loc1_.taskId] as XML;
            this.mainTree.closeAllGpNode();
            this.mainTree.openGp(_loc3_.@chapterId);
            this.mainTree.selectNodeByGp(_loc3_.@chapterId,_loc1_.taskId.toString());
         }
      }
      
      private function initial() : void
      {
         var _loc1_:UISprite = new UISprite();
         addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.addChild(_loc2_);
         _loc2_.width = 348 + 10;
         _loc2_.height = 303 + 10;
         var _loc3_:AutoLoadBmp = new AutoLoadBmp("bitmaps/task/taskInfoBg.png");
         _loc3_.x = 5;
         _loc3_.y = 5;
         _loc1_.addChild(_loc3_);
         var _loc4_:UISkin = UIManager.getUISkin("text_bg");
         addChild(_loc4_);
         _loc4_.setSize(210,297);
         var _loc5_:TabPane = new TabPane([Globalization.zhuxianrenwu,Globalization.zhixianrenwu],0,70);
         _loc5_.y = 58;
         _loc5_.x = 13;
         _loc5_.showbg(null,328);
         addChild(_loc5_);
         _loc5_.mouseEnabled = false;
         _loc4_.y = _loc5_.y + 7;
         this.abortBtn = new Button(Globalization.fangqi,TextFormatLib.format_0xFFB932_12px,60,UIManager.getMultiUISkin("btn_topMenu"));
         _loc5_.addToTab(this.abortBtn,1);
         this.abortBtn.setTextOffset(0,-2);
         this.abortBtn.x = 123;
         this.abortBtn.y = 310;
         this.mainTree = new TaskTree();
         this.mainTree.isMainTree = true;
         this.othTree = new TaskTree();
         this.othTreePane = new ScrollPane(210,292);
         _loc5_.addToTab(this.othTreePane,1);
         this.othTreePane.addToPane(this.othTree);
         this.othTreePane.y = 8;
         this.othTreePane.x = -5;
         this.mainTreePane = new ScrollPane(210,292);
         addChild(this.mainTreePane);
         _loc5_.addToTab(this.mainTreePane,0);
         this.mainTreePane.y = 8;
         this.mainTreePane.x = -5;
         this.mainTreePane.addToPane(this.mainTree);
         var _loc6_:int = 330;
         this.mainInfoPane = new UISprite();
         this.othInfoPane = new UISprite();
         this.othInfoPane.x = this.mainInfoPane.x = 210;
         this.othInfoPane.y = this.mainInfoPane.y = 6;
         _loc1_.x = this.mainInfoPane.x + _loc5_.x;
         _loc1_.y = this.mainInfoPane.y + _loc5_.y;
         this.mainTaskInfoP = new TaskInfoPane();
         this.mainInfoPane.addChild(this.mainTaskInfoP);
         _loc5_.addToTab(this.mainInfoPane,0);
         this.mainInfoPane.visible = false;
         this.othTaskInfoP = new TaskInfoPane();
         this.othInfoPane.addChild(this.othTaskInfoP);
         _loc5_.addToTab(this.othInfoPane,1);
         this.othTaskInfoP.y = this.mainTaskInfoP.y;
         this.othInfoPane.visible = false;
         this.chk = new CheckBox(Globalization.xianshirenwuzuizhong,TextFormatLib.format_0xFFB932_12px);
         addChild(this.chk);
         this.chk.y = 371;
         this.chk.x = 30;
         this.chk.isCheck = true;
         this.chk.addEventListener(ButtonEvent.Button_Update,this.showTrace);
         this.mainTree.addEventListener(TreeEvent.TreeItemNode_Click,this.treeNodeClick);
         this.mainTree.addEventListener(TreeEvent.TreeGpBtn_Click,this.mainTreeEvent);
         this.othTree.addEventListener(TreeEvent.TreeItemNode_Click,this.oth_treeNodeClick);
         this.othTree.addEventListener(TreeEvent.TreeGpBtn_Click,this.othTreeEvent);
         this.abortBtn.addEventListener(MouseEvent.CLICK,this.mouseClick);
         this.abortBtn.setToolTip(Globalization.getString("Gl.82"));
      }
      
      private function mouseClick(param1:MouseEvent) : void
      {
         var taskId:int;
         var taskState:int;
         var taskXml:XML;
         var event:MouseEvent = param1;
         if(!this.othTree.selectedNode || this.othTree.selectedNode.isParentNode)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.83")});
            return;
         }
         taskId = int(this.othTree.selectedNode.nodeId);
         taskState = MainData.getInstance().taskData.getTaskInfo(taskId).taskState;
         if(taskState != TaskState.t_Execute && taskState != TaskState.t_Finish)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.84")});
            return;
         }
         taskXml = XmlManager.taskConf[taskId];
         if(int(taskXml.@abandon) == 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.84")});
            return;
         }
         PopUpCenter.confirmWin(Globalization.quedingyaofangqigairenwuma + "?",function():void
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_ABORTTASK,othTree.selectedNode.nodeId);
         },null,0,true);
      }
      
      private function showTrace(param1:Event) : void
      {
         var _loc2_:ModuleParams = new ModuleParams(ModuleName.module_TaskTrack);
         _loc2_.action = this.chk.isCheck ? ModuleParams.act_Open : ModuleParams.act_Close;
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
      }
      
      private function mainTreeEvent(param1:Event) : void
      {
         this.mainInfoPane.updateUI();
      }
      
      private function othTreeEvent(param1:Event) : void
      {
         this.othInfoPane.updateUI();
      }
      
      private function treeNodeClick(param1:Event) : void
      {
         var _loc2_:int = int(this.mainTree.selectedNode.nodeId);
         if(_loc2_ == this.mainTaskInfoP.curTaskId)
         {
            return;
         }
         this.mainTaskInfoP.initdata(_loc2_);
         this.mainInfoPane.visible = true;
         this.mainInfoPane.updateUI();
      }
      
      private function oth_treeNodeClick(param1:Event) : void
      {
         var _loc2_:int = int(this.othTree.selectedNode.nodeId);
         if(_loc2_ == this.othTaskInfoP.curTaskId)
         {
            return;
         }
         this.othTaskInfoP.initdata(_loc2_);
         this.othInfoPane.visible = true;
         this.othInfoPane.updateUI();
      }
      
      public function addTask(param1:TaskInfo) : void
      {
         var _loc2_:XML = XmlManager.taskConf[param1.taskId] as XML;
         if(int(_loc2_.@mainType) == TaskMainType.line_Main)
         {
            this.mainTree.addTask(param1);
         }
         else
         {
            this.othTree.addTask(param1);
         }
      }
      
      public function updateTask(param1:int, param2:TaskInfo) : void
      {
         var _loc3_:XML = XmlManager.taskConf[param1] as XML;
         if(int(_loc3_.@mainType) == TaskMainType.line_Main)
         {
            this.mainTree.updateTask(MainData.getInstance().taskData.getTaskInfo(param1),param2);
            if(this.mainTaskInfoP.visible)
            {
               this.mainTaskInfoP.refresh(param1);
            }
         }
         else
         {
            this.othTree.updateTask(MainData.getInstance().taskData.getTaskInfo(param1));
            if(this.othTaskInfoP.visible)
            {
               this.othTaskInfoP.refresh(param1);
            }
         }
      }
      
      public function initdata() : void
      {
         var _loc1_:XML = null;
         if(!this.isChange)
         {
            this.autoSelect();
            return;
         }
         if(!MainData.getInstance().taskData.available)
         {
            return;
         }
         this.isChange = false;
         this.mainTree.initTask();
         this.othTree.initTask();
         if(this.mainTaskInfoP.curTaskId != -1 && Boolean(MainData.getInstance().taskData.getTaskInfo(this.mainTaskInfoP.curTaskId)))
         {
            _loc1_ = XmlManager.taskConf[this.mainTaskInfoP.curTaskId] as XML;
            this.mainTree.selectNodeByGp(_loc1_.@chapterId,this.mainTaskInfoP.curTaskId.toString());
            this.mainTaskInfoP.refresh(this.mainTaskInfoP.curTaskId);
         }
         else
         {
            this.mainInfoPane.visible = false;
         }
         if(this.othTaskInfoP.curTaskId != -1 && Boolean(MainData.getInstance().taskData.getTaskInfo(this.othTaskInfoP.curTaskId)))
         {
            _loc1_ = XmlManager.taskConf[this.othTaskInfoP.curTaskId] as XML;
            this.othTree.selectNodeByGp("1",this.othTaskInfoP.curTaskId.toString());
            this.othTaskInfoP.refresh(this.othTaskInfoP.curTaskId);
         }
         else
         {
            this.othInfoPane.visible = false;
         }
         this.autoSelect();
      }
      
      public function delTask(param1:int) : void
      {
         var _loc2_:XML = XmlManager.taskConf[param1] as XML;
         if(int(_loc2_.@mainType) == TaskMainType.line_Main)
         {
            if(this.mainTaskInfoP.curTaskId == param1)
            {
               this.mainInfoPane.visible = false;
               this.mainTaskInfoP.curTaskId = -1;
            }
            this.mainTree.delTask(param1);
         }
         else
         {
            if(this.othTaskInfoP.curTaskId == param1)
            {
               this.othInfoPane.visible = false;
               this.othTaskInfoP.curTaskId = -1;
            }
            this.othTree.delTask(param1);
         }
      }
   }
}

