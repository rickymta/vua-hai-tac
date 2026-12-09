package game.modules.dayTask.view
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.core.scene.GameScene;
   import game.data.*;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.data.task.DayTaskInfo;
   import game.data.task.enum.TaskState;
   import game.events.BaseEvent;
   import game.items.ItemQualityInfo;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.dayTask.view.com.DayTaskRewardPane;
   import game.modules.dayTask.view.com.QualityTaskIcon;
   import game.modules.task.view.com.TargetTaskIcon;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.SwitchButton;
   import mmo.ui.control.grainEffect.GrainMove;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mmo.ui.event.ButtonEvent;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class DayTaskMediator extends PirateMediator
   {
      
      public static const NAME:String = "TASK_DayTaskMediator";
      
      public static var showTips:Boolean = true;
      
      private var focusBmp:UISkin;
      
      private var selectedBmp:UISkin;
      
      private var curShowTaskid:int;
      
      private var curTaskPos:int;
      
      private var selectReward:Object;
      
      private var isOnce:Boolean = false;
      
      private var curSelectTask:QualityTaskIcon;
      
      private var curOpenModule:String;
      
      private var alertOpen:Boolean = false;
      
      private var addGrainExp:GrainMove;
      
      public function DayTaskMediator(param1:String = null, param2:Object = null)
      {
         var i:int;
         var icon:UISprite = null;
         var mediatorName:String = param1;
         var viewComponent:Object = param2;
         super(NAME,viewComponent);
         this.getView().showHander = this.show;
         this.getView().btnupdate.addEventListener(MouseEvent.CLICK,this.btnupdateClick);
         this.getView().btnupLevel.addEventListener(MouseEvent.CLICK,this.btnupLevelClick);
         this.getView().btnaccept.addEventListener(MouseEvent.CLICK,this.btnacceptClick);
         this.getView().btnfree.addEventListener(MouseEvent.CLICK,this.btnfreeClick);
         this.getView().btnfinish.addEventListener(MouseEvent.CLICK,this.btnfinishClick);
         this.getView().btngetreward.addEventListener(MouseEvent.CLICK,this.btngetrewardClick);
         this.getView().btnHelp.addEventListener(MouseEvent.CLICK,this.clickHelp);
         this.getView().btnNowFinish.addEventListener(MouseEvent.CLICK,this.btnNowFinishClick);
         this.getView().guildBtn.addEventListener(MouseEvent.CLICK,this.btnGuideClick);
         i = 0;
         while(i < this.getView().taskIconArray.length)
         {
            icon = this.getView().taskIconArray[i] as UISprite;
            icon.addEventListener(MouseEvent.CLICK,this.mouseClickTask);
            icon.addEventListener(MouseEvent.ROLL_OUT,this.mouseOut);
            icon.addEventListener(MouseEvent.ROLL_OVER,this.mouseOver);
            i++;
         }
         this.focusBmp = UIManager.getUISkin("focus_general");
         this.focusBmp.setSize(48,48);
         this.selectedBmp = UIManager.getUISkin("selected_general");
         this.selectedBmp.setSize(56,56);
         this.selectedBmp.x = -4;
         this.selectedBmp.y = -4;
         this.getView().rewardPane.addEventListener(DayTaskRewardPane.selectItemEvent,this.dayTaskRewardPaneSelect);
         this.reset();
         checkDataAvialable(function():void
         {
            isOnce = true;
            refreshAll();
            autoSelectedTask();
         });
      }
      
      private function updateIncMc() : void
      {
         var _loc1_:MovieClip = this.getView().targetbg["mc_Integral"] as MovieClip;
         var _loc2_:int = int(MainData.getInstance().dayTaskData.targetList.length);
         _loc1_.gotoAndStop(_loc2_);
         this.getView().targetbg.visible = true;
      }
      
      private function checkShowVip(param1:Boolean) : void
      {
         var vipLevel:int = 0;
         var xml:XML = null;
         var gold:int = 0;
         var isBtnOk:Boolean = param1;
         vipLevel = MainData.getInstance().userData.vip;
         xml = XmlManager.vipConfing.elements().(@level == vipLevel)[0];
         gold = int(xml.@dayTaskGold);
         if(Boolean(gold) && isBtnOk)
         {
            this.getView().btnNowFinish.visible = true;
            this.getView().guildBtn.x = 192;
            this.getView().guildBtn.y = 326;
         }
         else
         {
            this.getView().btnNowFinish.visible = false;
            this.getView().guildBtn.x = 270;
            this.getView().guildBtn.y = 326;
         }
      }
      
      private function clickHelp(param1:Event) : void
      {
         sendNotification(NoticeConst.GUIDE_OPENWINDOW,[OpenSwitchEnum.step28,false,true]);
      }
      
      private function autoSelectedTask() : void
      {
         var _loc1_:QualityTaskIcon = null;
         var _loc3_:DayTaskInfo = null;
         if(!this.isOnce)
         {
            return;
         }
         var _loc2_:int = 0;
         while(_loc2_ < this.getView().taskIconArray.length)
         {
            _loc1_ = this.getView().taskIconArray[_loc2_];
            _loc3_ = MainData.getInstance().dayTaskData.taskList[_loc1_.taskid + "_" + _loc2_];
            if(_loc3_.taskState != TaskState.t_canAccept)
            {
               _loc1_.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
               break;
            }
            _loc2_++;
         }
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().dayTaskData,MainData.getInstance().groupData];
      }
      
      private function reset() : void
      {
         this.getView().btnupdate.enabled = false;
         this.getView().targetIcon1.enable = false;
         this.getView().targetIcon1.setType(-1);
         this.getView().targetIcon2.enable = false;
         this.getView().targetIcon2.setType(-1);
         this.getView().targetIcon3.enable = false;
         this.getView().targetIcon3.setType(-1);
         this.showTask(-1,-1);
         this.getView().btnupLevel.enabled = false;
         this.getView().btngetreward.enabled = false;
         this.getView().btnaccept.visible = false;
         this.getView().btnfinish.visible = false;
         this.getView().btnfree.visible = false;
         this.getView().guildBtn.visible = false;
      }
      
      private function dayTaskRewardPaneSelect(param1:BaseEvent) : void
      {
         var _loc2_:Object = param1.data;
         if(Boolean(_loc2_) && _loc2_.obj.state == 0)
         {
            this.getView().btngetreward.enabled = true;
            this.selectReward = {"inx":_loc2_.inx};
         }
         else
         {
            this.getView().btngetreward.enabled = false;
            this.selectReward = null;
         }
      }
      
      private function mouseOver(param1:Event) : void
      {
         var _loc2_:QualityTaskIcon = param1.currentTarget as QualityTaskIcon;
         _loc2_.handler_focusIn(this.focusBmp);
      }
      
      private function mouseOut(param1:Event) : void
      {
         var _loc2_:QualityTaskIcon = param1.currentTarget as QualityTaskIcon;
         _loc2_.handler_focusOut();
      }
      
      private function mouseClickTask(param1:MouseEvent) : void
      {
         var _loc2_:QualityTaskIcon = param1.currentTarget as QualityTaskIcon;
         this.curSelectTask = _loc2_;
         this.showTask(_loc2_.taskid,_loc2_.pos);
         _loc2_.handler_selected(this.selectedBmp);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_DAYTASK_ACCEPT:
               this.acceptResult();
               break;
            case NoticeConst.SC_DAYTASK_ABORT:
               this.abortResult();
               break;
            case NoticeConst.SC_DAYTASK_COMPLETE:
               this.completeResult(_loc2_.type,_loc2_.taskid);
               break;
            case NoticeConst.SC_DAYTASK_UPLEVEL:
               this.upLevelResult();
               break;
            case NoticeConst.DAYTASK_UDPATEINTEGRAL:
               this.updateintegral();
               break;
            case NoticeConst.SC_DAYTASK_GETREWARD:
               this.getRewardResult();
               break;
            case NoticeConst.SC_DAYTASK_UPADTEINFO:
               this.refreshAll();
               break;
            case NoticeConst.SC_DAYTASK_REFRESHFORGOLD:
               this.updateFreeCount();
               this.refreshTaskList();
               QualityTaskIcon(this.getView().taskIconArray[0]).dispatchEvent(new MouseEvent(MouseEvent.CLICK));
               break;
            case NoticeConst.SC_DAYTASK_UPDATETASK:
               this.refreshTaskList();
               this.showTask(this.curShowTaskid,this.curTaskPos);
               break;
            case NoticeConst.DAY_TASK_ADD_ROLE_EXP:
               MainData.getInstance().groupData.roleModle.addExp(int(_loc2_));
               this.playAddRoleExpMc();
               break;
            case NoticeConst.ADD_DAY_TASK_LIGHT:
               this.getView().addLightShy();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_DAYTASK_ACCEPT,NoticeConst.SC_DAYTASK_ABORT,NoticeConst.SC_DAYTASK_COMPLETE,NoticeConst.SC_DAYTASK_UPLEVEL,NoticeConst.DAYTASK_UDPATEINTEGRAL,NoticeConst.SC_DAYTASK_GETREWARD,NoticeConst.SC_DAYTASK_UPADTEINFO,NoticeConst.SC_DAYTASK_REFRESHFORGOLD,NoticeConst.SC_DAYTASK_UPDATETASK,NoticeConst.DAY_TASK_ADD_ROLE_EXP,NoticeConst.ADD_DAY_TASK_LIGHT];
      }
      
      public function updateintegral(param1:Boolean = false) : void
      {
         var maxValue:int = 0;
         var isAni:Boolean = param1;
         maxValue = int(XmlManager.integraltaskConf.elements().(@id == MainData.getInstance().dayTaskData.levelid)[0].@maxValue);
         this.getView().pro.updateValue(MainData.getInstance().dayTaskData.integral,maxValue,isAni);
      }
      
      private function abortResult() : void
      {
         this.refreshTaskList();
         this.showTask(this.curShowTaskid,this.curTaskPos);
      }
      
      private function acceptResult() : void
      {
         this.refreshTaskList();
         this.showTask(this.curShowTaskid,this.curTaskPos);
      }
      
      private function getRewardResult() : void
      {
         this.updateReward();
      }
      
      private function upLevelResult() : void
      {
         this.refreshAll();
      }
      
      private function completeResult(param1:int, param2:int) : void
      {
         this.refreshTaskList();
         QualityTaskIcon(this.getView().taskIconArray[0]).dispatchEvent(new MouseEvent(MouseEvent.CLICK));
         this.updateDayCount();
         this.updateReward();
         switch(param1)
         {
            case 0:
               break;
            case 1:
               this.updateTargetList();
               break;
            case 2:
               this.playCompleteGroup(param2);
         }
         this.updateIncMc();
      }
      
      private function playMc(param1:Function) : void
      {
         var finishMc:MovieClip = null;
         var startNp:Point = null;
         var endNp:Point = null;
         var ringGrain:GrainMove = null;
         var complete:Function = null;
         var fn:Function = param1;
         complete = function(param1:Event):void
         {
            ringGrain.removeEventListener(GrainMove.PLAY_COMPLETE,complete);
            fn();
         };
         finishMc = AssetManager.getMc("MC_DAYTASKTARGETCOMPLETE");
         this.getView().addChild(finishMc);
         finishMc.x = 98;
         finishMc.y = 127;
         startNp = this.getView().localToGlobal(new Point(98,127));
         endNp = this.getView().localToGlobal(new Point(406,331));
         ringGrain = new GrainMove(1);
         Core.frameAdv.delayedCall(finishMc.totalFrames,function():void
         {
            finishMc.parent && finishMc.parent.removeChild(finishMc);
            finishMc.stop();
            ringGrain.addEventListener(GrainMove.PLAY_COMPLETE,complete);
            ringGrain.setGrain(startNp,endNp);
         });
      }
      
      private function playAddRoleExpMc() : void
      {
         var startNp:Point;
         var ringGrainLMoveComplete:Function = null;
         ringGrainLMoveComplete = function(param1:Event):void
         {
            if(addGrainExp != null)
            {
               addGrainExp.removeEventListener(GrainMove.PLAY_COMPLETE,ringGrainLMoveComplete);
               addGrainExp = null;
            }
         };
         this.addGrainExp = new GrainMove(0);
         this.addGrainExp.addEventListener(GrainMove.PLAY_COMPLETE,ringGrainLMoveComplete);
         startNp = this.getView().localToGlobal(new Point(this.getView().targetbg.x,this.getView().targetbg.y));
         this.addGrainExp.setGrain(startNp,new Point(Core.stgW - 300,Core.stgH - 12),12,10,2,0,0,30);
      }
      
      private function playCompleteGroup(param1:int) : void
      {
         var taskid:int = param1;
         this.playMc(function():void
         {
            var _loc4_:TargetTaskIcon = null;
            var _loc1_:int = int(XmlManager.dayTaskConf[taskid].@type);
            var _loc2_:Array = [getView().targetIcon1,getView().targetIcon2,getView().targetIcon3];
            var _loc3_:int = 0;
            while(_loc3_ < _loc2_.length)
            {
               _loc4_ = _loc2_[_loc3_];
               if(_loc4_.taskType == _loc1_ && !_loc4_.enable)
               {
                  _loc4_.enable = true;
                  _loc4_.setType(_loc1_);
               }
               _loc3_++;
            }
            updateintegral(true);
            updateTargetList();
         });
      }
      
      public function refreshAll() : void
      {
         this.refreshTaskList();
         QualityTaskIcon(this.getView().taskIconArray[0]).dispatchEvent(new MouseEvent(MouseEvent.CLICK));
         this.updateDayCount();
         this.updateTargetList();
         this.updateReward();
         this.updateupLevel();
         this.updateintegral(false);
         this.updateIncMc();
         this.updateFreeCount();
      }
      
      public function updateupLevel() : void
      {
         var curLevel:int = 0;
         var xmlList:XMLList = null;
         var data:XML = null;
         var nextLevel:int = 0;
         var i:int = 0;
         var xml:XML = null;
         curLevel = int(XmlManager.integraltaskConf.elements().(@id == MainData.getInstance().dayTaskData.levelid)[0].@level);
         xmlList = XmlManager.integraltaskConf.integraltask;
         nextLevel = -1;
         i = 0;
         while(i < xmlList.length())
         {
            xml = xmlList[i] as XML;
            if(int(xml.@level) > curLevel)
            {
               nextLevel = int(xml.@level);
               break;
            }
            i++;
         }
         if(nextLevel == -1 || nextLevel > MainData.getInstance().groupData.roleModle.level)
         {
            this.getView().btnupLevel.enabled = false;
            this.getView().setUpLVBTNEffect(false);
         }
         else
         {
            this.getView().btnupLevel.enabled = true;
            this.getView().setUpLVBTNEffect();
         }
         if(nextLevel == -1)
         {
            this.getView().upLevelSprite.setToolTip(Globalization.getString("Gl.57"));
         }
         else if(nextLevel > MainData.getInstance().groupData.roleModle.level)
         {
            this.getView().upLevelSprite.setToolTip(StringUtil.substitute(Globalization.getString("Gl.58"),nextLevel));
         }
         else
         {
            this.getView().upLevelSprite.setToolTip(Globalization.getString("Gl.186"));
         }
      }
      
      public function updateReward() : void
      {
         this.selectReward = null;
         this.getView().btngetreward.enabled = false;
         this.getView().rewardPane.showForLevel(MainData.getInstance().dayTaskData.levelid);
      }
      
      public function updateTargetList() : void
      {
         var _loc1_:DayTaskInfo = null;
         var _loc4_:TargetTaskIcon = null;
         this.getView().targetIcon1.setType(-1);
         this.getView().targetIcon2.setType(-1);
         this.getView().targetIcon3.setType(-1);
         this.getView().targetIcon1.enable = false;
         this.getView().targetIcon2.enable = false;
         this.getView().targetIcon3.enable = false;
         var _loc2_:Array = [this.getView().targetIcon1,this.getView().targetIcon2,this.getView().targetIcon3];
         var _loc3_:int = 0;
         while(_loc3_ < MainData.getInstance().dayTaskData.targetList.length)
         {
            _loc1_ = MainData.getInstance().dayTaskData.targetList[_loc3_] as DayTaskInfo;
            _loc4_ = _loc2_[_loc3_];
            _loc4_.setType(_loc1_.taskType);
            _loc4_.enable = _loc1_.taskState == TaskState.t_Complete;
            _loc3_++;
         }
      }
      
      private function addQualityEffect() : void
      {
         var _loc2_:DayTaskInfo = null;
         var _loc4_:int = 0;
         var _loc5_:QualityTaskIcon = null;
         var _loc10_:DayTaskInfo = null;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc1_:Array = [];
         var _loc3_:Array = [this.getView().targetIcon1,this.getView().targetIcon2,this.getView().targetIcon3];
         _loc4_ = 0;
         while(_loc4_ < MainData.getInstance().dayTaskData.targetList.length)
         {
            _loc2_ = MainData.getInstance().dayTaskData.targetList[_loc4_] as DayTaskInfo;
            if(_loc2_.taskState == TaskState.t_Execute)
            {
               _loc1_.push(_loc2_.taskType);
            }
            _loc4_++;
         }
         _loc4_ = 0;
         while(_loc4_ < this.getView().taskIconArray.length)
         {
            _loc5_ = this.getView().taskIconArray[_loc4_];
            _loc5_.lightEffectMC.visible = false;
            _loc5_.lightEffectMC.stop();
            _loc10_ = MainData.getInstance().dayTaskData.taskList[_loc5_.taskid + "_" + _loc4_];
            if(_loc10_.taskState == TaskState.t_canAccept)
            {
               _loc11_ = int(XmlManager.dayTaskConf[_loc10_.taskid].@type);
               if(_loc1_.indexOf(_loc11_) != -1)
               {
                  _loc12_ = int(XmlManager.dayTaskConf[_loc10_.taskid].@quality);
                  if(_loc12_ == 4)
                  {
                     this.alertOpen = true;
                     _loc5_.lightEffectMC.visible = true;
                     _loc5_.lightEffectMC.play();
                  }
                  else
                  {
                     _loc5_.lightEffectMC.visible = false;
                     _loc5_.lightEffectMC.stop();
                  }
               }
            }
            _loc4_++;
         }
         var _loc6_:int = MainData.getInstance().groupData.roleModle.level;
         var _loc7_:int = 0;
         if(_loc6_ >= 109 && _loc6_ <= 168)
         {
            _loc7_ = 45;
         }
         else if(_loc6_ >= 169 && _loc6_ <= 176)
         {
            _loc7_ = 44;
         }
         else if(_loc6_ >= 185 && _loc6_ <= 193)
         {
            _loc7_ = 42;
         }
         else if(_loc6_ >= 194 && _loc6_ <= 199)
         {
            _loc7_ = 43;
         }
         else if(_loc6_ >= 200)
         {
            _loc7_ = 40;
         }
         var _loc8_:int = int(MainData.getInstance().dayTaskData.targetList.length);
         var _loc9_:int = _loc8_ * MainData.getInstance().groupData.roleModle.level * _loc7_ * 10;
         this.getView().changeAddExpLb(_loc9_);
      }
      
      public function updateDayCount() : void
      {
         if(MainData.getInstance().dayTaskData.complete_num == 10)
         {
            this.getView().btnupdate.enabled = false;
         }
         else
         {
            this.getView().btnupdate.enabled = true;
         }
         this.getView().lbldaycount.text = 10 - MainData.getInstance().dayTaskData.complete_num + "/10";
      }
      
      public function updateFreeCount() : void
      {
         var num:int = 0;
         var itemName:String = null;
         this.getView().lblrefreshCount.text = MainData.getInstance().dayTaskData.freeCount.toString();
         num = MainData.getInstance().bagData.getNumItemByItemTemplate(120036);
         itemName = XmlManager.itemsConf.children().item.(@id == 120036).attribute("name");
         this.getView().refreshItemLb.text = StringUtil.substitute(Globalization.getString("dayTaskItemRefresh.1"),itemName,num);
      }
      
      public function refreshTaskList() : void
      {
         var _loc1_:QualityTaskIcon = null;
         var _loc2_:int = 0;
         var _loc3_:DayTaskInfo = null;
         this.alertOpen = false;
         for each(_loc1_ in this.getView().taskIconArray)
         {
            _loc1_.show(-1,-1);
         }
         _loc2_ = 0;
         while(_loc2_ < 5)
         {
            _loc3_ = MainData.getInstance().dayTaskData.getTaskForPos(_loc2_);
            if(_loc3_)
            {
               _loc1_ = this.getView().taskIconArray[_loc2_] as QualityTaskIcon;
               _loc1_.show(_loc3_.taskid,_loc2_);
               _loc1_.updateState(_loc3_.taskState);
            }
            _loc2_++;
         }
         this.addQualityEffect();
      }
      
      public function showTask(param1:int, param2:int) : void
      {
         this.curTaskPos = param2;
         this.curShowTaskid = param1;
         if(param1 == -1 || param1 == 0)
         {
            this.getView().lblName.text = "";
            this.getView().lbldesc.text = "";
            this.getView().lblcount.text = "";
            this.getView().lblexp.setTxt("0");
            this.getView().btnaccept.visible = false;
            this.getView().btnfree.visible = false;
            this.getView().btnfinish.visible = false;
            this.getView().lblintegral.visible = false;
            this.checkShowVip(false);
            return;
         }
         var _loc3_:XML = XmlManager.dayTaskConf[param1] as XML;
         var _loc4_:DayTaskInfo = MainData.getInstance().dayTaskData.getTaskForKey(param1,param2);
         this.getView().lblName.text = _loc3_.@taskname;
         this.getView().lblName.textColor = ItemQualityInfo.getQualityColor(_loc3_.@quality);
         this.getView().lbldesc.text = _loc3_.@desc;
         this.getView().lblcount.text = _loc4_.count + "/" + _loc3_.@count;
         var _loc5_:int = int(_loc3_.@experience);
         this.getView().lblexp.setTxt(_loc5_.toString());
         this.getView().lblcount.textColor = _loc4_.taskState == TaskState.t_Finish ? 65280 : 16774606;
         var _loc6_:int = int(_loc3_.@integral);
         if(_loc6_)
         {
            this.getView().lblintegral.visible = true;
            this.getView().lblintegral.setTxt(_loc6_.toString());
         }
         else
         {
            this.getView().lblintegral.visible = false;
         }
         if(MainData.getInstance().dayTaskData.complete_num == 10)
         {
            this.getView().btnaccept.visible = false;
            this.getView().btnfree.visible = false;
            this.getView().btnfinish.visible = false;
            this.checkShowVip(false);
            return;
         }
         switch(_loc4_.taskState)
         {
            case TaskState.t_canAccept:
               this.getView().btnaccept.visible = true;
               this.getView().btnfree.visible = false;
               this.getView().btnfinish.visible = false;
               this.getView().guildBtn.visible = false;
               this.checkShowVip(false);
               break;
            case TaskState.t_Execute:
               this.getView().btnaccept.visible = false;
               this.getView().btnfree.visible = true;
               this.getView().btnfinish.visible = false;
               this.getView().guildBtn.visible = true;
               this.checkShowVip(true);
               this.setGuide();
               break;
            case TaskState.t_Complete:
               this.getView().btnaccept.visible = false;
               this.getView().btnfree.visible = false;
               this.getView().btnfinish.visible = false;
               this.getView().guildBtn.visible = false;
               this.checkShowVip(false);
               break;
            case TaskState.t_Finish:
               this.getView().btnaccept.visible = false;
               this.getView().btnfree.visible = false;
               this.getView().btnfinish.visible = true;
               this.getView().guildBtn.visible = false;
               this.checkShowVip(false);
         }
      }
      
      private function btnupdateClick(param1:Event) : void
      {
         var _loc2_:ConfirmSwitchShowWindow = null;
         var _loc3_:int = 5;
         if(MainData.getInstance().dayTaskData.freeCount > 0)
         {
            this.refreshAlertWin();
         }
         else if(MainData.getInstance().bagData.getNumItemByItemTemplate(120036) > 0)
         {
            this.refreshAlertWin();
         }
         else if(MainData.getInstance().userData.gold_num < _loc3_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Gl.25"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
         else if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.Node_DailyTask_Fresh))
         {
            this.refreshAlertWin();
         }
         else
         {
            _loc2_ = PopUpCenter.getWinByName((getViewComponent() as UISprite).name + "confirmSwitchShowWindow" + NoticeConst.CS_DAYTASK_REFRESHTASKFORGOLD) as ConfirmSwitchShowWindow;
            if(_loc2_)
            {
               _loc2_.cbAlertAgain.isCheck = MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.Node_DailyTask_Fresh);
            }
            this._confirmPOP(Globalization.getString("Gl.59"),NoticeConst.CS_DAYTASK_REFRESHTASKFORGOLD,CloseNoticeFuncNode.Node_DailyTask_Fresh,NoticeConst.CS_DAYTASK_REFRESHTASKFORGOLD);
         }
      }
      
      private function refreshAlertWin() : void
      {
         if(this.alertOpen)
         {
            PopUpCenter.confirmWin(Globalization.getString("dayRefreshTip.1"),this.sendRefresh,null,0,true);
         }
         else
         {
            this.sendRefresh();
         }
      }
      
      private function sendRefresh() : void
      {
         sendNotification(NoticeConst.CS_DAYTASK_REFRESHTASKFORGOLD);
      }
      
      private function _confirmPOP(param1:String, param2:String, param3:int, param4:String = "") : void
      {
         var pop:ConfirmSwitchShowWindow = null;
         var dt:Array = null;
         var _check:Function = null;
         var _confirmCallback:Function = null;
         var popTXT:String = param1;
         var note:String = param2;
         var node:int = param3;
         var onlyName:String = param4;
         _check = function():void
         {
            dt = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(node,(pop.cbAlertAgain as SwitchButton).isCheck);
            sendNotification(NoticeConst.CS_SET_COSTNOTICE,dt);
         };
         _confirmCallback = function():void
         {
            refreshAlertWin();
         };
         pop = PopUpCenter.confirmSwitchShowWin(getViewComponent() as UISprite,onlyName,popTXT + "\r\n",_confirmCallback,null,0,true);
         (pop.cbAlertAgain as SwitchButton).addEventListener(ButtonEvent.Button_Update,_check);
      }
      
      private function btnupLevelClick(param1:Event) : void
      {
         var event:Event = param1;
         PopUpCenter.confirmWin(Globalization.getString("Gl.60"),function():void
         {
            sendNotification(NoticeConst.CS_DAYTASK_UPLEVEL);
         },null,0,true);
      }
      
      private function setGuide() : void
      {
         var _loc1_:String = XmlManager.dayTaskConf[this.curSelectTask.taskid].@type;
         this.getView().guildBtn.visible = false;
         switch(_loc1_)
         {
            case "0":
               if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step6))
               {
                  return;
               }
               this.getView().guildBtn.setHtmlText(Globalization.getString("dayTasks.1"));
               this.curOpenModule = ModuleName.module_CaptainWin;
               this.getView().guildBtn.visible = true;
               break;
            case "10":
               if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step35))
               {
                  return;
               }
               this.getView().guildBtn.setHtmlText(Globalization.getString("dayTasks.2"));
               this.curOpenModule = ModuleName.BLACKSMITH;
               this.getView().guildBtn.visible = true;
               break;
            case "9":
               if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step9))
               {
                  return;
               }
               this.getView().guildBtn.setHtmlText(Globalization.getString("dayTasks.3"));
               this.curOpenModule = ModuleName.module_TrainModule;
               this.getView().guildBtn.visible = true;
               break;
            case "8":
               if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step36))
               {
                  return;
               }
               this.getView().guildBtn.setHtmlText(Globalization.getString("dayTasks.4"));
               this.curOpenModule = ModuleName.module_Kitchen;
               this.getView().guildBtn.visible = true;
               break;
            case "3":
               if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step24))
               {
                  return;
               }
               this.getView().guildBtn.setHtmlText(Globalization.getString("dayTasks.5"));
               this.curOpenModule = ModuleName.MODULE_EXPLORE;
               this.getView().guildBtn.visible = true;
               break;
            case "2":
               if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step19))
               {
                  return;
               }
               this.getView().guildBtn.setHtmlText(Globalization.getString("dayTasks.6"));
               this.curOpenModule = ModuleName.module_Game_Arena;
               this.getView().guildBtn.visible = true;
               break;
            case "1":
               if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step2))
               {
                  return;
               }
               this.getView().guildBtn.setHtmlText(Globalization.getString("dayTasks.7"));
               this.curOpenModule = ModuleName.module_Strengthen;
               this.getView().guildBtn.visible = true;
               break;
            default:
               this.getView().guildBtn.visible = false;
         }
      }
      
      private function btnacceptClick(param1:Event) : void
      {
         this.sendNotification(NoticeConst.CS_DAYTASK_ACCEPT,[this.curShowTaskid,this.curTaskPos]);
      }
      
      private function btnfreeClick(param1:Event) : void
      {
         this.sendNotification(NoticeConst.CS_DAYTASK_FREE,[this.curShowTaskid,this.curTaskPos]);
      }
      
      private function btnfinishClick(param1:Event) : void
      {
         this.sendNotification(NoticeConst.CS_DAYTASK_FINISH,[this.curShowTaskid,this.curTaskPos]);
      }
      
      private function btnNowFinishClick(param1:Event) : void
      {
         this.sendNotification(NoticeConst.CS_DAYTASK_NOWFINISH,[this.curShowTaskid,this.curTaskPos]);
      }
      
      private function btnGuideClick(param1:MouseEvent) : void
      {
         if(this.curOpenModule == ModuleName.MODULE_EXPLORE)
         {
            if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step24))
            {
               PopUpCenter.closeAllWindow();
               GameScene.enterScene(GameScene.MODULE_EXPLORE,1004);
            }
            else
            {
               PopUpCenter.alertWin(Globalization.getString("npc.3"),null,null,true);
            }
         }
         else if(this.curOpenModule == ModuleName.module_Game_Arena)
         {
            if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step19))
            {
               GameScene.enterScene(GameScene.GAMEARENA);
            }
         }
         else if(this.curOpenModule == ModuleName.module_CaptainWin)
         {
            sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_CaptainWin,ModuleParams.act_Open,0,true));
         }
         else
         {
            sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(this.curOpenModule,ModuleParams.act_Open));
         }
      }
      
      private function btngetrewardClick(param1:Event) : void
      {
         this.sendNotification(NoticeConst.CS_DAYTASK_GETREWARD,this.selectReward.inx);
      }
      
      private function show(param1:Object) : void
      {
         if(MainData.getInstance().dayTaskData.available && MainData.getInstance().groupData.available)
         {
            this.updateupLevel();
         }
         this.autoSelectedTask();
         this.getView().updateNum();
         this.addQualityEffect();
      }
      
      public function getView() : DayTaskWindow
      {
         return this.viewComponent as DayTaskWindow;
      }
   }
}

