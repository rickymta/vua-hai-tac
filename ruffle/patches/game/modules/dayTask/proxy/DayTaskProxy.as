package game.modules.dayTask.proxy
{
   import flash.geom.Point;
   import flash.text.TextFormat;
   import game.data.*;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.data.task.DayTaskInfo;
   import game.data.task.enum.TaskState;
   import game.items.ItemQualityInfo;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.Core;
   import mmo.ui.control.PopUpCenter;
   import mmo.utils.AutoLoadMovieClip;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class DayTaskProxy extends Proxy
   {
      
      public static var NAME:String = "task_DayTaskProxy";
      
      public function DayTaskProxy(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_DAYTASK_ACCEPT,this.returnAcceptTask);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_DAYTASK_COMPLETE,this.returnCompleteTask);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_DAYTASK_GETINFO + "uuu",this.returnGetInfo);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_DAYTASK_GOLDREFRSHTASK,this.returnGoldRefrshTask);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_DAYTASK_ITEMREFRSHTASK,this.returnItemRefrshTask);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_DAYTASK_ABANDON,this.returnAbortTask);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_DAYTASK_GETINTEGRALREWARD,this.returnGetReward);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_DAYTASK_UPGRADE,this.returnUpLevel);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_DAYTASK_UPADTETASK,this.updateTask);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_DAYTASK_GOLDCOMPLETE,this.goldComplete);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_DAYTASK_FREEREFRESHTASK,this.freeRefreshTask);
      }
      
      private function goldComplete(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = param1.data;
         if(_loc2_["ret"] != "ok")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":"Nộp nhiệm vụ thất bại"});
            return;
         }
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - param1.callbackParames[1];
         this.returnCompleteTask(param1);
         sendNotification(NoticeConst.DAYTASK_STATECHANGE);
      }
      
      private function updateTask(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:Array = null;
         var _loc4_:DayTaskInfo = null;
         for each(_loc2_ in param1.data)
         {
            _loc3_ = MainData.getInstance().dayTaskData.getTaskForId(_loc2_.taskId);
            for each(_loc4_ in _loc3_)
            {
               if(_loc4_.taskid == _loc2_.taskId && _loc4_.taskState != TaskState.t_canAccept)
               {
                  _loc4_.taskState = _loc2_.status;
                  _loc4_.count = _loc2_.count;
                  break;
               }
            }
         }
         sendNotification(NoticeConst.SC_DAYTASK_UPDATETASK);
         sendNotification(NoticeConst.DAYTASK_STATECHANGE);
      }
      
      private function returnGetInfo(param1:SocketDataEvent) : void
      {
         MainData.getInstance().dayTaskData.update(param1.data);
         sendNotification(NoticeConst.SC_DAYTASK_UPADTEINFO);
      }
      
      private function returnGetReward(param1:SocketDataEvent) : void
      {
         var _loc2_:Point = null;
         var _loc3_:Object = null;
         var _loc4_:String = null;
         var _loc5_:String = null;
         var _loc6_:Object = null;
         var _loc7_:Object = null;
         var _loc8_:Object = null;
         var _loc9_:game.items.framework.items.Item = null;
         var _loc10_:TextFormat = null;
         switch(param1.data.ret)
         {
            case "ok":
               if(param1.data.reward)
               {
                  _loc2_ = new Point(Core.stgW >> 1,Core.stgH >> 1);
                  _loc3_ = param1.data.reward;
                  _loc4_ = "";
                  for(_loc5_ in _loc3_)
                  {
                     switch(_loc5_)
                     {
                        case "grid":
                           _loc7_ = _loc3_["grid"];
                           for(_loc8_ in _loc7_)
                           {
                              _loc9_ = ItemFactory.creatItem(_loc7_[_loc8_]);
                              _loc10_ = new TextFormat("Verdana",12,ItemQualityInfo.getQualityColor(_loc9_.quality));
                              _loc4_ += "\n" + StringUtil.substitute("<font color=\'#00ff00\'>" + Globalization.getString("Gl.42") + "</font><font color=\'#" + ItemQualityInfo.getQualityColor(_loc9_.quality).toString(16) + "\'>{0}</font>",_loc9_.name);
                              if(MainData.getInstance().bagData.available)
                              {
                                 MainData.getInstance().bagData.setGridItem(int(_loc8_),_loc9_);
                              }
                           }
                           break;
                        case "gold":
                           if(int(_loc3_["gold"]) != 0)
                           {
                              MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num + int(_loc3_["gold"]);
                              _loc4_ += "\n" + StringUtil.substitute("<font color=\'#00ff00\'>" + Globalization.getString("Gl.42") + "</font><font color=\'#fffd44\'>{0}" + Globalization.getString("Gl.43") + "</font>",int(_loc3_["gold"]));
                           }
                           break;
                        case "belly":
                           if(int(_loc3_["belly"]) != 0)
                           {
                              MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + int(_loc3_["belly"]);
                              _loc4_ += "\n" + StringUtil.substitute("<font color=\'#00ff00\'>" + Globalization.getString("Gl.42") + "</font><font>{0}" + Globalization.getString("Gl.44") + "</font>",int(_loc3_["belly"]));
                           }
                     }
                  }
                  if(_loc4_ != "")
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":_loc4_,
                        "offsetY":-50
                     });
                  }
                  MainData.getInstance().dayTaskData.integral_reward = [];
                  for each(_loc6_ in param1.data["integral_reward"])
                  {
                     MainData.getInstance().dayTaskData.integral_reward.push(int(_loc6_));
                  }
               }
               sendNotification(NoticeConst.SC_DAYTASK_GETREWARD);
               return;
            case "integral":
               sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.40")});
               return;
            default:
               sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.41")});
               return;
         }
      }
      
      private function returnUpLevel(param1:SocketDataEvent) : void
      {
         MainData.getInstance().dayTaskData.update(param1.data);
         sendNotification(NoticeConst.SC_DAYTASK_UPLEVEL);
         if(MainData.getInstance().dayTaskData.levelid == 6)
         {
            sendNotification(NoticeConst.ADD_DAY_TASK_LIGHT);
         }
      }
      
      private function returnAbortTask(param1:SocketDataEvent) : void
      {
         var _loc4_:DayTaskInfo = null;
         if(param1.data != "ok")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.45")});
            return;
         }
         var _loc2_:int = int(param1.callbackParames[0]);
         var _loc3_:int = int(param1.callbackParames[1]);
         for each(_loc4_ in MainData.getInstance().dayTaskData.taskList)
         {
            _loc4_.taskState = TaskState.t_canAccept;
         }
         sendNotification(NoticeConst.SC_DAYTASK_ABORT);
         sendNotification(NoticeConst.DAYTASK_STATECHANGE);
      }
      
      private function returnAcceptTask(param1:SocketDataEvent) : void
      {
         var _loc4_:DayTaskInfo = null;
         var _loc5_:int = 0;
         var _loc6_:DayTaskInfo = null;
         var _loc2_:Object = param1.data;
         if(_loc2_["ret"] != "ok")
         {
            if(_loc2_["ret"] == "not_exist")
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.46")});
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.47")});
            }
            return;
         }
         var _loc3_:Object = _loc2_["res"];
         for each(_loc4_ in MainData.getInstance().dayTaskData.taskList)
         {
            if(_loc4_.taskState != TaskState.t_canAccept)
            {
               _loc4_.taskState = TaskState.t_canAccept;
            }
         }
         _loc5_ = int(param1.callbackParames[0]);
         _loc6_ = MainData.getInstance().dayTaskData.getTaskForKey(_loc3_.taskId,_loc5_);
         _loc6_.taskState = _loc3_.status;
         _loc6_.count = _loc3_.count;
         sendNotification(NoticeConst.SC_DAYTASK_ACCEPT);
         sendNotification(NoticeConst.DAYTASK_STATECHANGE);
      }
      
      private function returnCompleteTask(param1:SocketDataEvent) : void
      {
         var _loc11_:Object = null;
         var _loc12_:DayTaskInfo = null;
         var _loc13_:Array = null;
         var _loc14_:int = 0;
         var _loc15_:Boolean = false;
         var _loc16_:int = 0;
         var _loc17_:int = 0;
         var _loc18_:Object = null;
         var _loc19_:int = 0;
         var _loc20_:AutoLoadMovieClip = null;
         var _loc2_:Object = param1.data;
         if(_loc2_["ret"] != "ok")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.48")});
            return;
         }
         var _loc3_:Object = _loc2_["res"];
         var _loc4_:int = int(param1.callbackParames[0]);
         var _loc5_:DayTaskInfo = MainData.getInstance().dayTaskData.getTaskForKey(_loc3_.taskId,_loc4_);
         _loc5_.taskState = TaskState.t_Complete;
         var _loc6_:int = int(XmlManager.dayTaskConf[_loc5_.taskid].@experience);
         MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num + _loc6_;
         var _loc7_:Point = new Point(Core.stgW >> 1,Core.stgH >> 1);
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":StringUtil.substitute("<font color=\'#00ff00\'>" + Globalization.getString("Gl.42") + "</font>{0}" + Globalization.getString("Gl.49"),_loc6_),
            "point":_loc7_
         });
         var _loc8_:int = int(XmlManager.dayTaskConf[_loc5_.taskid].@integral);
         if(_loc8_)
         {
            MainData.getInstance().dayTaskData.integral = MainData.getInstance().dayTaskData.integral + _loc8_;
            sendNotification(NoticeConst.DAYTASK_UDPATEINTEGRAL);
         }
         MainData.getInstance().dayTaskData.complete_num = MainData.getInstance().dayTaskData.complete_num + 1;
         var _loc9_:Array = [];
         var _loc10_:int = int(XmlManager.dayTaskConf[_loc5_.taskid].@type);
         for each(_loc11_ in MainData.getInstance().dayTaskData.targetList)
         {
            if(_loc10_ == _loc11_.taskType && DayTaskInfo(_loc11_).taskState != TaskState.t_Complete)
            {
               _loc9_.push(_loc11_.taskType);
               DayTaskInfo(_loc11_).taskState = TaskState.t_Complete;
               break;
            }
         }
         _loc13_ = [];
         for each(_loc11_ in _loc3_["target_type"])
         {
            _loc12_ = new DayTaskInfo();
            _loc12_.taskType = _loc11_["type"];
            _loc19_ = int(_loc11_["complete"]);
            _loc12_.taskState = _loc19_ ? TaskState.t_Complete : TaskState.t_Execute;
            _loc13_.push(_loc12_);
         }
         _loc14_ = 0;
         _loc15_ = false;
         _loc16_ = MainData.getInstance().groupData.roleModle.level;
         _loc17_ = 0;
         if(_loc16_ >= 109 && _loc16_ <= 168)
         {
            _loc17_ = 45;
         }
         else if(_loc16_ >= 169 && _loc16_ <= 176)
         {
            _loc17_ = 44;
         }
         else if(_loc16_ >= 185 && _loc16_ <= 193)
         {
            _loc17_ = 42;
         }
         else if(_loc16_ >= 194 && _loc16_ <= 199)
         {
            _loc17_ = 43;
         }
         else if(_loc16_ >= 200)
         {
            _loc17_ = 40;
         }
         if(_loc13_.length)
         {
            switch(MainData.getInstance().dayTaskData.targetList.length)
            {
               case 3:
                  MainData.getInstance().dayTaskData.integral = MainData.getInstance().dayTaskData.integral + 30;
                  _loc14_ = _loc17_ * _loc16_ * 30;
                  _loc15_ = true;
                  break;
               case 2:
                  MainData.getInstance().dayTaskData.integral = MainData.getInstance().dayTaskData.integral + 20;
                  _loc14_ = _loc17_ * _loc16_ * 20;
                  _loc15_ = true;
                  break;
               case 1:
                  MainData.getInstance().dayTaskData.integral = MainData.getInstance().dayTaskData.integral + 10;
                  _loc14_ = _loc17_ * _loc16_ * 10;
                  _loc15_ = true;
            }
            MainData.getInstance().dayTaskData.targetList = _loc13_;
         }
         MainData.getInstance().dayTaskData.taskList = {};
         for each(_loc11_ in _loc2_.res.canAccept)
         {
            _loc12_ = new DayTaskInfo();
            _loc12_.taskid = _loc11_["taskId"];
            _loc12_.taskState = TaskState.t_canAccept;
            _loc12_.count = _loc11_.count;
            _loc12_.pos = _loc11_.pos;
            MainData.getInstance().dayTaskData.taskList[_loc12_.key] = _loc12_;
         }
         _loc18_ = {"taskid":_loc3_.taskId};
         if(_loc13_.length)
         {
            _loc18_.type = 2;
            _loc20_ = new AutoLoadMovieClip();
            _loc20_.setData("MC_TARGETFINISH",UrlManager.getMcUrl("MC_TARGETFINISH"));
            sendNotification(NoticeConst.SHOWTIPS_MC,_loc20_);
         }
         else if(_loc9_.length)
         {
            _loc18_.type = 1;
         }
         else
         {
            _loc18_.type = 0;
         }
         if(_loc15_ && MainData.getInstance().dayTaskData.levelid >= 6)
         {
            sendNotification(NoticeConst.DAY_TASK_ADD_ROLE_EXP,_loc14_);
         }
         sendNotification(NoticeConst.SC_DAYTASK_COMPLETE,_loc18_);
         sendNotification(NoticeConst.DAYTASK_STATECHANGE);
      }
      
      private function freeRefreshTask(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = param1.data;
         if(_loc2_["ret"] != "ok")
         {
            return;
         }
         --MainData.getInstance().dayTaskData.freeCount;
         if(MainData.getInstance().dayTaskData.freeCount < 0)
         {
            MainData.getInstance().dayTaskData.freeCount = 0;
         }
         this.refreshT(_loc2_);
      }
      
      private function refreshT(param1:Object) : void
      {
         var _loc2_:DayTaskInfo = null;
         var _loc4_:Object = null;
         MainData.getInstance().dayTaskData.taskList = {};
         var _loc3_:Boolean = false;
         for each(_loc4_ in param1.res.canAccept)
         {
            _loc2_ = new DayTaskInfo();
            _loc2_.taskid = _loc4_.taskId;
            _loc2_.taskState = TaskState.t_canAccept;
            _loc2_.count = _loc4_.count;
            _loc2_.pos = _loc4_.pos;
            MainData.getInstance().dayTaskData.taskList[_loc2_.key] = _loc2_;
         }
         sendNotification(NoticeConst.SC_DAYTASK_REFRESHFORGOLD);
         sendNotification(NoticeConst.DAYTASK_STATECHANGE);
      }
      
      private function returnItemRefrshTask(param1:SocketDataEvent) : void
      {
         var _loc4_:* = undefined;
         var _loc5_:game.items.framework.items.Item = null;
         var _loc2_:Object = param1.data;
         if(_loc2_["ret"] != "ok")
         {
            return;
         }
         var _loc3_:Object = _loc2_.baginfo;
         for(_loc4_ in _loc3_)
         {
            _loc5_ = ItemFactory.creatItem(_loc3_[_loc4_]);
            MainData.getInstance().bagData.setGridItem(_loc4_,_loc5_);
         }
         this.refreshT(_loc2_);
      }
      
      private function returnGoldRefrshTask(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = param1.data;
         if(_loc2_["ret"] != "ok")
         {
            return;
         }
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - 5;
         this.refreshT(_loc2_);
      }
      
      public function acceptTask(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_DAYTASK_ACCEPT,new SocketCallback(NetConst.RE_DAYTASK_ACCEPT,[param2]),param1,param2);
      }
      
      public function freeTask(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_DAYTASK_ABANDON,new SocketCallback(NetConst.RE_DAYTASK_ABANDON,[param1,param2]),param1);
      }
      
      public function finishTask(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_DAYTASK_COMPLETE,new SocketCallback(NetConst.RE_DAYTASK_COMPLETE,[param2]),param1);
      }
      
      public function refreshTask() : void
      {
         if(MainData.getInstance().dayTaskData.freeCount > 0)
         {
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_DAYTASK_FREEREFRESHTASK,new SocketCallback(NetConst.RE_DAYTASK_FREEREFRESHTASK));
         }
         else if(MainData.getInstance().bagData.getNumItemByItemTemplate(120036) > 0)
         {
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_DAYTASK_ITEMREFRSHTASK,new SocketCallback(NetConst.RE_DAYTASK_ITEMREFRSHTASK));
         }
         else
         {
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_DAYTASK_GOLDREFRSHTASK,new SocketCallback(NetConst.RE_DAYTASK_GOLDREFRSHTASK));
         }
      }
      
      public function getReward(param1:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_DAYTASK_GETINTEGRALREWARD,new SocketCallback(NetConst.RE_DAYTASK_GETINTEGRALREWARD,[param1]));
      }
      
      public function getInfo() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_DAYTASK_GETINFO,new SocketCallback(NetConst.RE_DAYTASK_GETINFO + "uuu"));
      }
      
      public function nowFinish(param1:int, param2:int) : void
      {
         var xml:XML = null;
         var gold:int = 0;
         var taskid:int = param1;
         var pos:int = param2;
         var okfun:Function = function():*
         {
            if(gold > MainData.getInstance().userData.gold_num)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.51")});
               return;
            }
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_DAYTASK_GOLDCOMPLETE,new SocketCallback(NetConst.RE_DAYTASK_GOLDCOMPLETE,[pos,gold]),taskid);
         };
         xml = XmlManager.vipConfing.elements().(@level == MainData.getInstance().userData.vip)[0];
         gold = int(xml.@dayTaskGold);
         if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.Node_DailyTask_FinishNOW))
         {
            okfun();
            return;
         }
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("Gl.50"),gold),okfun,null,0,true);
      }
      
      public function upLevel() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_DAYTASK_UPGRADE,new SocketCallback(NetConst.RE_DAYTASK_UPGRADE));
      }
   }
}

