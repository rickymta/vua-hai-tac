package game.modules.task.view.com
{
   import flash.events.TextEvent;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.data.task.TaskInfo;
   import game.data.task.enum.TaskState;
   import game.data.task.enum.TaskTargetType;
   import game.manager.XmlManager;
   import game.modules.task.model.TaskMainType;
   import game.modules.task.model.TaskTools;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class TrackTag extends UISprite
   {
      
      private var lblName:Label;
      
      private var lblTrack:TaskRichText;
      
      private var tips:TaskTipsPanel;
      
      public var taskInfo:TaskInfo;
      
      public var taskid:int;
      
      public var taskstate:int;
      
      public var taskMainType:int;
      
      public var rLevel:int;
      
      public var w:int = 150;
      
      public var wTrackW:int = this.w - 22;
      
      public function TrackTag()
      {
         super();
         this.lblName = new Label("",TextFormatLib.white_12px);
         addChild(this.lblName);
         this.lblName.mouseEnabled = false;
         this.lblName.mouseWheelEnabled = false;
         this.lblName.selectable = false;
         this.lblName.multiline = true;
         this.lblName.wordWrap = true;
         this.lblName.width = this.w;
         this.lblTrack = new TaskRichText(this.w,true,TextFormatLib.format_0xFFF5CE_12px_leading2);
         addChild(this.lblTrack);
         this.addEventListener(TextEvent.LINK,this.linkClick);
      }
      
      public function initData(param1:TaskInfo) : void
      {
         this.taskInfo = param1;
         var _loc2_:XML = XmlManager.taskConf[param1.taskId];
         this.taskMainType = _loc2_.@mainType;
         this.rLevel = _loc2_.@rLevel;
         this.taskid = param1.taskId;
         this.taskstate = param1.taskState;
         var _loc3_:String = param1.taskState == TaskState.t_Finish ? "00ff00" : TaskTools.getTaskNameColor(param1.taskId);
         var _loc4_:String = _loc2_.@mainType == TaskMainType.line_Main ? Globalization.getString("Gl.53") : Globalization.getString("Gl.54");
         var _loc5_:String = param1.taskState == TaskState.t_Finish ? "(" + Globalization.getString("Gl.55") + ")" : "";
         this.lblName.htmlText = "<font color=\'#" + _loc3_ + "\'>[" + _loc4_ + "]" + _loc2_.@taskName + _loc5_ + "</font>";
         this.lblTrack.y = this.lblName.height;
         this.lblTrack.x = 22;
         if(Boolean(this.tips) && Boolean(this.tips.parent))
         {
            removeChild(this.tips);
         }
         if(param1.taskState == TaskState.t_canAccept)
         {
            this.lblTrack.text = _loc2_.@track_accept;
         }
         else if(param1.taskState == TaskState.t_NoAccept)
         {
            this.lblTrack.text = _loc2_.@track_NoAccept;
         }
         else if(param1.taskState == TaskState.t_Execute)
         {
            this.lblTrack.text = _loc2_.@track_execute;
            if(_loc2_.@taskType != TaskTargetType.m_findHuman)
            {
               if(!this.tips)
               {
                  this.tips = new TaskTipsPanel();
               }
               this.tips.initData(_loc2_.@tips,param1,this.wTrackW);
               addChild(this.tips);
               this.tips.x = this.lblTrack.x;
               this.tips.y = this.lblTrack.y + this.lblTrack.height;
            }
         }
         else if(param1.taskState == TaskState.t_Finish)
         {
            this.lblTrack.text = _loc2_.@track_finish;
         }
      }
      
      private function linkClick(param1:TextEvent) : void
      {
         var _loc2_:ModuleParams = null;
         if(this.taskid == 56106 && this.taskstate == TaskState.t_Execute)
         {
            if(!PopUpCenter.containsWin(ModuleName.module_Formation))
            {
               _loc2_ = new ModuleParams(ModuleName.module_Formation);
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
            }
         }
         else if(this.taskid == 76106 && this.taskstate == TaskState.t_Execute)
         {
            if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step43))
            {
               GameScene.enterScene(GameScene.ALLBLUE);
            }
         }
         else if(this.taskid == 72106 && this.taskstate == TaskState.t_Execute)
         {
            if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step54))
            {
               GameScene.enterScene(GameScene.MANLY_MODULE);
            }
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.TASK_LINKCLICK,[param1.text,this.taskid]);
         }
      }
   }
}

