package game.modules.task
{
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.task.TaskInfo;
   import game.data.task.TaskLinkData;
   import game.data.task.enum.TaskState;
   import game.manager.LocalShowWinManager;
   import game.manager.XmlManager;
   import game.modules.PackPassWordLock.view.PackPassWordLockDataManager;
   import game.modules.task.enum.BtnCmdType;
   import game.modules.task.enum.DialogType;
   import game.modules.task.model.CmdData;
   import game.modules.task.model.NPCData;
   import game.modules.task.model.TalkData;
   import game.modules.task.model.TaskTools;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import util.Globalization;
   
   public class TaskMediator extends PirateMediator
   {
      
      public static const split_next:String = ":::";
      
      public static const NAME:String = "TaskMediator";
      
      public function TaskMediator(param1:String = null, param2:Object = null)
      {
         super(NAME,null);
      }
      
      private function findTaskListForNpc(param1:uint) : Array
      {
         var _loc3_:XML = null;
         var _loc4_:TaskLinkData = null;
         var _loc5_:TaskInfo = null;
         var _loc2_:Array = [];
         for each(_loc5_ in MainData.getInstance().taskData.list)
         {
            if(_loc5_.taskState != TaskState.t_Complete)
            {
               _loc3_ = this.getTaskXml(_loc5_.taskId);
               _loc4_ = new TaskLinkData();
               _loc4_.taskid = _loc5_.taskId;
               _loc4_.taskstate = _loc5_.taskState;
               _loc4_.taskMainType = _loc3_.@mainType;
               switch(_loc5_.taskState)
               {
                  case TaskState.t_canAccept:
                     if(uint(_loc3_.@acceptNpcId) == param1)
                     {
                        _loc4_.taskstate = TaskState.t_canAccept;
                        _loc2_.push(_loc4_);
                     }
                     break;
                  case TaskState.t_Execute:
                     if(uint(_loc3_.@acceptNpcId) == param1)
                     {
                        _loc4_.taskstate = TaskState.t_Execute;
                        _loc2_.push(_loc4_);
                     }
                     break;
                  case TaskState.t_Finish:
                     if(uint(_loc3_.@comNpcId) == param1)
                     {
                        _loc4_.taskstate = TaskState.t_Finish;
                        _loc2_.push(_loc4_);
                     }
                     break;
                  case TaskState.t_NoAccept:
                     if(uint(_loc3_.@acceptNpcId) == param1)
                     {
                        _loc4_.taskstate = TaskState.t_NoAccept;
                        _loc2_.push(_loc4_);
                     }
               }
            }
         }
         _loc2_.sortOn(["taskstate","taskMainType"],[Array.NUMERIC,Array.NUMERIC]);
         return _loc2_;
      }
      
      protected function startTalk(param1:int) : void
      {
         this.controlTalk(param1,1);
      }
      
      protected function handlerClickNpc(param1:uint) : void
      {
         var talkxml:XML = null;
         var dialogxml:XML = null;
         var cmds:Array = null;
         var xmlData:XML = null;
         var i:int = 0;
         var m:ModuleParams = null;
         var obj:TalkData = null;
         var tData:TaskLinkData = null;
         var cmdData:CmdData = null;
         var npcid:uint = param1;
         var dataArr:Array = this.findTaskListForNpc(npcid);
         var talkid:int = int(XmlManager.npcConf[npcid].@talkid);
         if(talkid == 0 || talkid == -1)
         {
            return;
         }
         talkxml = XmlManager.talkConf[talkid];
         if(!talkxml)
         {
            TalkDataManager.ins.load(talkid,1,npcid);
            return;
         }
         TalkDataManager.ins.isStop = true;
         dialogxml = talkxml.dialog.(@id == 1)[0] as XML;
         cmds = dialogxml ? this.getTalkCmdList(dialogxml) : [];
         i = 0;
         while(i < dataArr.length)
         {
            tData = dataArr[i] as TaskLinkData;
            xmlData = this.getTaskXml(tData.taskid);
            cmdData = null;
            switch(tData.taskstate)
            {
               case TaskState.t_canAccept:
                  cmdData = new CmdData();
                  cmdData.htmlText = "<font color=\'#" + TaskTools.getTaskNameColor(tData.taskid) + "\'>[Lv." + xmlData.@rLevel + "]" + xmlData.@taskName + "</font>  " + "<font color=\'#ffb932\'>[" + Globalization.kejieshou + "]</font>";
                  break;
               case TaskState.t_Finish:
                  cmdData = new CmdData();
                  cmdData.htmlText = "<font color=\'#" + TaskTools.getTaskNameColor(tData.taskid) + "\'>[Lv." + xmlData.@rLevel + "]" + xmlData.@taskName + "</font>  " + "<font color=\'#00ff00\'>[" + Globalization.kewancheng + "]</font>";
                  break;
               case TaskState.t_Execute:
                  cmdData = new CmdData();
                  cmdData.htmlText = "<font color=\'#" + TaskTools.getTaskNameColor(tData.taskid) + "\'>[Lv." + xmlData.@rLevel + "]" + xmlData.@taskName + "</font>  " + "<font color=\'#fff5ce\'>[" + Globalization.yijieshou + "]</font>";
                  break;
               case TaskState.t_NoAccept:
                  cmdData = new CmdData();
                  cmdData.htmlText = "<font color=\'#" + TaskTools.getTaskNameColor(tData.taskid) + "\'>[Lv." + xmlData.@rLevel + "]" + xmlData.@taskName + "</font>  " + "<font color=\'\'>[" + Globalization.bukejie + "]</font>";
            }
            if(cmdData)
            {
               cmds.push(cmdData);
               cmdData.cmdType = BtnCmdType.m_nTaskCmd;
               cmdData.data = tData;
            }
            i++;
         }
         m = new ModuleParams(ModuleName.module_NPCDialog,ModuleParams.act_Open,null,false);
         obj = new TalkData();
         obj.msg = dialogxml.@msg.toString();
         obj.npcid = npcid;
         obj.cmds = cmds;
         obj.talkid = talkid;
         obj.dialogid = 1;
         m.data = obj;
         NPCData.lastNpcId = npcid;
         this.sendNotification(NoticeConst.HANDLE_MODULE,m);
      }
      
      private function getTaskXml(param1:int) : XML
      {
         return XmlManager.taskConf[param1] as XML;
      }
      
      private function getTalkCmdList(param1:XML) : Array
      {
         var _loc3_:CmdData = null;
         var _loc4_:XML = null;
         var _loc2_:Array = [];
         for each(_loc4_ in param1.option)
         {
            switch(int(_loc4_.@type))
            {
               case BtnCmdType.m_nTaskNext:
               case BtnCmdType.m_nNext:
                  _loc3_ = new CmdData();
                  _loc3_.cmdType = _loc4_.@type;
                  _loc3_.text = _loc4_.@text;
                  _loc3_.color = _loc4_.@color != "" ? uint(_loc4_.@color) : 16759090;
                  _loc3_.data = param1.parent().@id + split_next + _loc4_.@data;
                  _loc2_.push(_loc3_);
                  break;
               default:
                  _loc3_ = new CmdData();
                  _loc3_.cmdType = _loc4_.@type;
                  _loc3_.text = _loc4_.@text;
                  _loc3_.data = _loc4_.@data;
                  _loc3_.color = _loc4_.@color != "" ? uint(_loc4_.@color) : 16759090;
                  _loc2_.push(_loc3_);
            }
         }
         return _loc2_;
      }
      
      protected function handlerClickCmd(param1:CmdData) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         var _loc4_:Array = null;
         switch(param1.cmdType)
         {
            case BtnCmdType.m_nClose:
               this.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(param1.moduleName,ModuleParams.act_Close));
               break;
            case BtnCmdType.m_nLocalDialog:
               _loc2_ = param1.data.toString().split(LocalShowWinManager.splitStr);
               _loc3_ = int(_loc2_[0]);
               if(_loc3_ == 16 || _loc3_ == 2)
               {
                  if(!PackPassWordLockDataManager.getInstance().popUpLockWindow())
                  {
                     this.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(param1.moduleName,ModuleParams.act_Close));
                     this.showLocalDialog(param1.data);
                  }
               }
               else
               {
                  this.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(param1.moduleName,ModuleParams.act_Close));
                  this.showLocalDialog(param1.data);
               }
               break;
            case BtnCmdType.m_nTaskNext:
            case BtnCmdType.m_nNext:
               _loc4_ = String(param1.data).split(split_next);
               this.controlTalk(_loc4_[0],_loc4_[1]);
               break;
            case BtnCmdType.m_nTaskCmd:
               this.showTaskInfo(param1.data as TaskLinkData);
               break;
            case BtnCmdType.m_nAccept:
               this.sendNotification(NoticeConst.CS_ACCEPTTASK,NPCData.lastClickTaskId);
               this.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(param1.moduleName,ModuleParams.act_Close));
               break;
            case BtnCmdType.m_nFinish:
               this.sendNotification(NoticeConst.CS_FINISHTASK,NPCData.lastClickTaskId);
               this.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(param1.moduleName,ModuleParams.act_Close));
         }
      }
      
      private function showLocalDialog(param1:Object) : void
      {
         LocalShowWinManager.show(param1);
      }
      
      private function showTaskInfo(param1:TaskLinkData) : void
      {
         var _loc2_:XML = this.getTaskXml(param1.taskid);
         NPCData.lastClickTaskId = param1.taskid;
         switch(param1.taskstate)
         {
            case TaskState.t_canAccept:
               this.controlTalk(_loc2_.@acceptTalkId,1);
               break;
            case TaskState.t_Finish:
               this.controlTalk(_loc2_.@finishTalkId,1);
               break;
            case TaskState.t_Execute:
               this.controlTalk(_loc2_.@executeTalkId,1);
               break;
            case TaskState.t_NoAccept:
               this.controlTalk(_loc2_.@noAcceptTalkId,1);
         }
      }
      
      public function controlTalk(param1:int, param2:int) : void
      {
         var dialogxml:XML;
         var talkxml:XML = null;
         var m:ModuleParams = null;
         var cmds:Array = null;
         var obj:TalkData = null;
         var talkid:int = param1;
         var stepid:int = param2;
         talkxml = XmlManager.talkConf[talkid];
         if(!talkxml)
         {
            TalkDataManager.ins.load(talkid,stepid);
            return;
         }
         dialogxml = talkxml.dialog.(@id == stepid)[0] as XML;
         if(!dialogxml)
         {
            return;
         }
         TalkDataManager.ins.isStop = true;
         if(dialogxml.@type == DialogType.m_nNormal)
         {
            cmds = this.getTalkCmdList(dialogxml);
            m = new ModuleParams(ModuleName.module_NPCDialog,ModuleParams.act_Open);
            m.isCenter = false;
            obj = new TalkData();
            obj.msg = dialogxml.@msg.toString();
            obj.npcid = NPCData.lastNpcId;
            obj.talkid = talkid;
            obj.dialogid = stepid;
            obj.cmds = cmds;
            m.data = obj;
         }
         else if(dialogxml.@type == DialogType.m_nStory)
         {
            m = new ModuleParams(ModuleName.module_StoryWin,ModuleParams.act_Open);
            m.data = dialogxml;
            m.isModel = true;
            m.isCenter = false;
         }
         this.sendNotification(NoticeConst.HANDLE_MODULE,m);
      }
   }
}

