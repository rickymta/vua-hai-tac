package game.modules.task.proxys
{
   import flash.geom.Point;
   import flash.utils.getTimer;
   import game.data.MainData;
   import game.data.bag.GridItem;
   import game.data.task.TaskInfo;
   import game.data.task.TaskLinkData;
   import game.data.task.enum.TaskState;
   import game.data.task.enum.TaskUpdateType;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.modules.task.model.NPCData;
   import game.modules.task.model.TaskMainType;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.Core;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class TaskProxy extends Proxy
   {
      
      public static const NAME:String = "Task_TaskProxy";
      
      private var finishTaskId:int;
      
      public function TaskProxy()
      {
         super(NAME);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_NPC_GETINFO,this.clickNPC);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TASK_ACCEPT,this.reTaskAccept);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TASK_COMPLETE,this.reTaskComplete);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TASK_ABANDON,this.reTaskAbandon);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_TASK_UPDATETASK,this.reTaskUpdate);
      }
      
      private function returnOpType(param1:int) : int
      {
         if(!MainData.getInstance().taskData.list[param1])
         {
            return TaskUpdateType.add;
         }
         return TaskUpdateType.update;
      }
      
      private function handlerTaskUpdate(param1:Object, param2:int = 0) : void
      {
         var _loc3_:Object = null;
         var _loc4_:TaskInfo = null;
         var _loc6_:Object = null;
         var _loc7_:Object = null;
         var _loc8_:Object = null;
         var _loc9_:TaskInfo = null;
         var _loc5_:Array = [];
         _loc3_ = param1["complete"];
         if(_loc3_)
         {
            for each(_loc6_ in _loc3_)
            {
               _loc4_ = new TaskInfo();
               _loc4_.taskId = _loc6_.taskId;
               _loc4_.taskState = TaskState.t_Complete;
               _loc4_.completeNum = _loc6_.completeNum;
               _loc5_.push(this.returnOpType(_loc4_.taskId));
               _loc5_.push(_loc4_);
            }
         }
         _loc3_ = param1["accept"];
         if(_loc3_)
         {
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
               _loc5_.push(this.returnOpType(_loc4_.taskId));
               _loc5_.push(_loc4_);
            }
         }
         _loc3_ = param1["canAccept"];
         if(_loc3_)
         {
            for each(_loc6_ in _loc3_)
            {
               _loc4_ = new TaskInfo();
               _loc4_.taskId = _loc6_.taskId;
               _loc4_.taskState = TaskState.t_canAccept;
               _loc4_.completeNum = _loc6_.completeNum;
               _loc5_.push(this.returnOpType(_loc4_.taskId));
               _loc5_.push(_loc4_);
            }
         }
         _loc3_ = param1["noAccept"];
         if(_loc3_)
         {
            for each(_loc6_ in _loc3_)
            {
               _loc4_ = new TaskInfo();
               _loc4_.taskId = _loc6_.taskId;
               _loc4_.taskState = TaskState.t_NoAccept;
               _loc5_.push(this.returnOpType(_loc4_.taskId));
               _loc5_.push(_loc4_);
            }
         }
         if(Boolean(param2) && !_loc5_.length)
         {
            _loc5_.push(TaskUpdateType.del);
            _loc9_ = new TaskInfo();
            _loc9_.taskId = param2;
            _loc5_.push(_loc9_);
         }
         if(_loc5_.length > 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.SC_TASKREFRESH,_loc5_);
         }
      }
      
      private function reTaskUpdate(param1:SocketDataEvent) : void
      {
         this.handlerTaskUpdate(param1.data);
      }
      
      private function reTaskAccept(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok" || param1.data.ret != "ok")
         {
            trace("接任务失败",param1.data.ret);
            return;
         }
         var _loc2_:Object = {"accept":[param1.data.res]};
         this.handlerTaskUpdate(_loc2_);
         sendNotification(NoticeConst.TASK_SHOWACCEPT);
      }
      
      private function reTaskComplete(param1:SocketDataEvent) : void
      {
         var _loc4_:int = 0;
         var _loc5_:Boolean = false;
         var _loc6_:Object = null;
         var _loc7_:Object = null;
         var _loc2_:int = this.finishTaskId;
         this.finishTaskId = 0;
         if(param1.error != "ok" || param1.data.ret != "ok")
         {
            trace("交任务失败");
            return;
         }
         var _loc3_:Object = param1.data.res;
         if(_loc2_)
         {
            _loc4_ = int(XmlManager.taskConf[_loc2_].@nextTaskId);
            if(_loc4_)
            {
               _loc5_ = false;
               if(_loc3_["task"]["canAccept"])
               {
                  for each(_loc6_ in _loc3_["task"]["canAccept"])
                  {
                     if(_loc6_.taskId == _loc4_)
                     {
                        _loc5_ = true;
                        break;
                     }
                  }
                  for each(_loc6_ in _loc3_["task"]["accept"])
                  {
                     if(_loc6_.taskId == _loc4_)
                     {
                        _loc5_ = true;
                        break;
                     }
                  }
               }
               if(!_loc5_)
               {
                  _loc7_ = {};
                  _loc7_.taskId = _loc4_;
                  _loc3_["task"]["noAccept"] = {};
                  _loc3_["task"]["noAccept"][_loc4_] = _loc7_;
               }
            }
         }
         this.handlerReward(_loc3_);
         this.handlerTaskUpdate(_loc3_["task"]);
         if(Boolean(_loc2_) && Boolean(int(XmlManager.taskConf[_loc2_].@isAutoNPC)))
         {
            sendNotification(NoticeConst.SC_CLICKNPC,NPCData.lastNpcId);
         }
         sendNotification(NoticeConst.TASK_SHOWCOMPLETE);
         if(Boolean(_loc2_) && Boolean(int(XmlManager.taskConf[_loc2_].@effectid)))
         {
            sendNotification(NoticeConst.TASK_CHAPTERSHOW,UrlManager.getChapterEffectUrl(int(XmlManager.taskConf[_loc2_].@effectid)));
         }
      }
      
      private function reTaskAbandon(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok" || param1.data.ret != "ok")
         {
            trace("放弃任务失败");
            return;
         }
         this.handlerReward(param1.data.res);
         this.handlerTaskUpdate(param1.data.res["task"],param1.callbackParames[0]);
      }
      
      private function clickNPC(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            trace("点击npc返回失败");
            return;
         }
         var _loc2_:TaskLinkData = new TaskLinkData();
         _loc2_.taskid = 1;
         _loc2_.taskstate = TaskState.t_Finish;
         var _loc3_:Array = [];
         this.facade.sendNotification(NoticeConst.SC_CLICKNPC,[NPCData.lastNpcId,_loc3_]);
      }
      
      public function sendFinishTask(param1:uint) : void
      {
         if(XmlManager.taskConf[param1].@mainType == TaskMainType.line_Main)
         {
            this.finishTaskId = param1;
         }
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TASK_COMPLETE,new SocketCallback(NetConst.RE_TASK_COMPLETE,[param1]),param1);
      }
      
      public function sendAccpetTask(param1:uint) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TASK_ACCEPT,new SocketCallback(NetConst.RE_TASK_ACCEPT),param1);
      }
      
      public function sendAbandonTask(param1:uint) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TASK_ABANDON,new SocketCallback(NetConst.RE_TASK_ABANDON,[param1]),param1);
      }
      
      public function sendClickNpc(param1:uint) : void
      {
         NPCData.lastNpcId = param1;
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_NPC_GETINFO,new SocketCallback(NetConst.RE_NPC_GETINFO),param1);
      }
      
      private function handlerReward(param1:Object) : void
      {
         var _loc6_:Object = null;
         var _loc7_:Object = null;
         var _loc8_:Vector.<GridItem> = null;
         var _loc9_:Object = null;
         var _loc14_:Object = null;
         var _loc15_:Object = null;
         var _loc16_:Object = null;
         var _loc17_:Object = null;
         var _loc18_:game.items.framework.items.Item = null;
         var _loc2_:Number = getTimer();
         var _loc3_:Object = param1["title"];
         if(_loc3_)
         {
            for each(_loc14_ in _loc3_)
            {
            }
         }
         var _loc4_:Object = param1["heroes"];
         if(MainData.getInstance().groupData.available && Boolean(_loc4_))
         {
            for each(var _loc21_ in _loc4_)
            {
               _loc15_ = _loc21_;
               _loc21_;
               MainData.getInstance().groupData.addExpTo(_loc15_["hid"],_loc15_["exp"],_loc15_["level"]);
            }
         }
         var _loc5_:Object = param1["RewardHeroes"];
         if(MainData.getInstance().tavernData.available && Boolean(_loc5_))
         {
            for each(_loc21_ in _loc5_)
            {
               _loc16_ = _loc21_;
               _loc21_;
               MainData.getInstance().tavernData.addHeroID2RecruitList(int(_loc16_));
            }
         }
         var _loc19_:int = 0;
         var _loc20_:* = _loc5_;
         for each(_loc21_ in _loc20_)
         {
            _loc6_ = _loc21_;
            _loc21_;
            sendNotification(NoticeConst.SHOW_CANRECURITHERO,_loc6_);
         }
         _loc7_ = param1["item"];
         _loc8_ = new Vector.<GridItem>();
         for(_loc21_ in _loc7_)
         {
            _loc9_ = _loc21_;
            _loc21_;
            _loc17_ = _loc7_[_loc9_];
            _loc18_ = ItemFactory.creatItem(_loc17_);
            _loc8_.push(new GridItem(int(_loc9_),_loc18_));
         }
         if(Boolean(_loc8_.length) && MainData.getInstance().bagData.available)
         {
            MainData.getInstance().bagData.setGridItems(_loc8_);
         }
         var _loc10_:Point = new Point();
         _loc10_.x = Core.stgW / 2 - (Core.baseStgW / 2 - 248) + 126 >> 0;
         _loc10_.y = Core.stgH - 520 + 94;
         var _loc11_:Array = [];
         var _loc12_:int = 0;
         while(_loc12_ < _loc8_.length)
         {
            _loc11_.push({
               "item":_loc8_[_loc12_].item,
               "point":_loc10_.clone()
            });
            _loc12_++;
         }
         if(_loc11_.length)
         {
            sendNotification(NoticeConst.ITEM_EFFECT,{"itemInfo":_loc11_});
         }
         var _loc13_:Object = param1["user"];
         if(!_loc13_)
         {
            return;
         }
         if(int(_loc13_["belly_num"]))
         {
            MainData.getInstance().userData.belly_num = Number(_loc13_["belly_num"]);
         }
         if(int(_loc13_["experience_num"]))
         {
            MainData.getInstance().userData.experience_num = Number(_loc13_["experience_num"]);
         }
         if(int(_loc13_["prestige_num"]))
         {
            MainData.getInstance().userData.prestige_num = Number(_loc13_["prestige_num"]);
         }
         if(int(_loc13_["food_num"]))
         {
            MainData.getInstance().userData.food_num = Number(_loc13_["food_num"]);
         }
         if(int(_loc13_["exp_num"]))
         {
            MainData.getInstance().groupData.roleModle.exp = Number(_loc13_["exp_num"]);
         }
         trace(getTimer() - _loc2_);
      }
   }
}

