package taskActivity.view.item
{
   import flash.events.MouseEvent;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.data.taskactivity.TaskActivity;
   import game.data.taskactivity.TaskActivityInfo;
   import game.manager.UIManager;
   import game.modules.SailBoatCabinTabLib;
   import game.modules.task.model.TaskTools;
   import game.modules.task.model.TeamTools;
   import game.modules.taskactivity.TaskActivityManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.SwitchButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mmo.ui.event.ButtonEvent;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class TaskItem extends UISprite
   {
      
      private var nameTxt:Label;
      
      private var rewardTxt:Label;
      
      private var receiveBtn:Button;
      
      private var gotoBtn:Button;
      
      private var goldFinishBtn:Button;
      
      private var task:TaskActivityInfo;
      
      private var dayTxt:Label;
      
      private var dayTxt2:Label;
      
      private var progressTxt:Label;
      
      private var currentTask:UISkin;
      
      private var completeSK:UISkin;
      
      private var nextOpenTxt:Label;
      
      private var maskUI:MaskUI;
      
      private var date:int;
      
      public function TaskItem()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("taskActivity_bg1");
         _loc1_.x = 0;
         _loc1_.y = 0;
         _loc1_.width = 190;
         _loc1_.height = 130;
         this.addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("taskActivity_bg2");
         _loc2_.x = 0;
         _loc2_.y = 0;
         _loc2_.width = 190;
         _loc2_.height = 130;
         this.addChild(_loc2_);
         this.dayTxt = new Label("",TextFormatLib.format_0x58ff58_12px_bold);
         this.dayTxt.x = 12;
         this.dayTxt.y = 5;
         this.addChild(this.dayTxt);
         this.dayTxt2 = new Label("",TextFormatLib.format_0xffb932_12px);
         this.dayTxt2.x = 12;
         this.dayTxt2.y = 22;
         this.addChild(this.dayTxt2);
         this.nameTxt = new Label("",TextFormatLib.format_0xffb932_12px);
         this.nameTxt.x = 12;
         this.nameTxt.y = 39;
         this.addChild(this.nameTxt);
         this.progressTxt = new Label("",TextFormatLib.format_0xffb932_12px);
         this.progressTxt.x = 12;
         this.progressTxt.y = 56;
         this.addChild(this.progressTxt);
         this.rewardTxt = new Label("",TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         this.rewardTxt.x = 12;
         this.rewardTxt.y = 73;
         this.addChild(this.rewardTxt);
         this.receiveBtn = new Button(Globalization.getString("taskactivity.7"),TextFormatLib.format_0xffb932_12px,66,UIManager.getMultiUISkin("button_big"));
         this.receiveBtn.x = 64;
         this.receiveBtn.y = 96;
         this.receiveBtn.addEventListener(MouseEvent.CLICK,this.onReceiceHandler);
         this.addChild(this.receiveBtn);
         this.gotoBtn = new Button(Globalization.getString("taskactivity.8"),TextFormatLib.format_0xffb932_12px,66,UIManager.getMultiUISkin("button_big"));
         this.gotoBtn.x = 22;
         this.gotoBtn.y = 96;
         this.gotoBtn.addEventListener(MouseEvent.CLICK,this.onGotoHandler);
         this.addChild(this.gotoBtn);
         this.goldFinishBtn = new Button(Globalization.getString("taskactivity.9"),TextFormatLib.format_0xffb932_12px,66,UIManager.getMultiUISkin("button_big"));
         this.goldFinishBtn.x = 105;
         this.goldFinishBtn.y = 96;
         this.goldFinishBtn.addEventListener(MouseEvent.CLICK,this.onGoldFinishHandler);
         this.addChild(this.goldFinishBtn);
         this.currentTask = UIManager.getUISkin("taskActivity_currentTask");
         this.currentTask.x = 103;
         this.currentTask.y = -9;
         this.currentTask.visible = false;
         this.addChild(this.currentTask);
         this.completeSK = UIManager.getUISkin("taskActivity_complete");
         this.completeSK.x = 38;
         this.completeSK.y = 5;
         this.completeSK.visible = false;
         this.addChild(this.completeSK);
         this.nextOpenTxt = new Label(Globalization.getString("taskactivity.10"),TextFormatLib.format_0x58ff58_12px,[FilterLib.glow_0x272727]);
         this.nextOpenTxt.x = 64;
         this.nextOpenTxt.y = 5;
         this.nextOpenTxt.visible = false;
         this.addChild(this.nextOpenTxt);
         this.maskUI = new MaskUI();
         this.maskUI.visible = false;
         this.addChild(this.maskUI);
      }
      
      private function onReceiceHandler(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.TASKACTIVITY_REWARD,[this.date,this.task.id]);
      }
      
      private function isOpen(param1:int) : Boolean
      {
         var _loc2_:Boolean = Boolean(MainData.getInstance().openSwitchData.isAlreadyOpen(param1));
         if(!_loc2_)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.184")});
         }
         return _loc2_;
      }
      
      private function onGotoHandler(param1:MouseEvent) : void
      {
         var _loc2_:ModuleParams = null;
         var _loc3_:ModuleParams = null;
         var _loc4_:ModuleParams = null;
         switch(this.task.direct_arrive)
         {
            case ActiveType.type2:
               if(!this.isOpen(OpenSwitchEnum.step6))
               {
                  return;
               }
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_CaptainWin,ModuleParams.act_Open,0,true));
               break;
            case ActiveType.type3:
               if(!this.isOpen(OpenSwitchEnum.step36))
               {
                  return;
               }
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_Kitchen));
               break;
            case ActiveType.type4:
               if(!this.isOpen(OpenSwitchEnum.step8))
               {
                  return;
               }
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_FriendModule,ModuleParams.act_Open,null,true));
               break;
            case ActiveType.type5:
               if(!this.isOpen(OpenSwitchEnum.step28))
               {
                  return;
               }
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_dayTaskWin));
               break;
            case ActiveType.type6:
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_UserPanel,ModuleParams.act_Open,SailBoatCabinTabLib.TAB_SAILING,true));
               break;
            case ActiveType.type7:
               if(!this.isOpen(OpenSwitchEnum.step23))
               {
                  return;
               }
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_CaptainWin,ModuleParams.act_Open,SailBoatCabinTabLib.TAB_VASSAL,true));
               break;
            case ActiveType.type8:
               if(!this.isOpen(OpenSwitchEnum.step2))
               {
                  return;
               }
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_Strengthen,ModuleParams.act_Open,null,true));
               break;
            case ActiveType.type9:
               if(TaskTools.isHangUp())
               {
                  return;
               }
               _loc2_ = new ModuleParams(ModuleName.COPY_EliteChooseCopyWindow);
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
               break;
            case ActiveType.type10:
               if(!this.isOpen(OpenSwitchEnum.step24))
               {
                  return;
               }
               GameScene.enterScene(GameScene.MODULE_EXPLORE,"1004");
               break;
            case ActiveType.type11:
               if(!this.isOpen(OpenSwitchEnum.step19))
               {
                  return;
               }
               GameScene.enterScene(GameScene.GAMEARENA);
               break;
            case ActiveType.type14:
               if(!this.isOpen(OpenSwitchEnum.step22))
               {
                  return;
               }
               if(!MainData.getInstance().userData.guild_id)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.86")});
                  return;
               }
               _loc3_ = new ModuleParams(ModuleName.module_Union);
               _loc3_.isCenter = true;
               _loc3_.data = 7;
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc3_);
               break;
            case ActiveType.type15:
               if(!this.isOpen(OpenSwitchEnum.step23))
               {
                  return;
               }
               AppFacade.instance.sendNotification(NoticeConst.ENTER_WORLDRES_SELF);
               break;
            case ActiveType.type12:
            case ActiveType.type17:
               if(!this.isOpen(OpenSwitchEnum.step27))
               {
                  return;
               }
               GameScene.enterScene(GameScene.TREASURE);
               break;
            case ActiveType.type16:
               if(!this.isOpen(OpenSwitchEnum.step13))
               {
                  return;
               }
               _loc4_ = new ModuleParams(ModuleName.module_talks);
               _loc4_.isCenter = true;
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc4_);
               break;
            case ActiveType.type18:
               if(!this.isOpen(OpenSwitchEnum.step26))
               {
                  return;
               }
               GameScene.enterScene(GameScene.MAKEEQUIPMENT);
               break;
            case ActiveType.type19:
               if(!this.isOpen(OpenSwitchEnum.step9))
               {
                  return;
               }
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_TrainModule,ModuleParams.act_Open,null,true));
               break;
            case ActiveType.type20:
               if(MainData.getInstance().groupData.roleModle.level < 35)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.184")});
                  return;
               }
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_role_heroesPannel,ModuleParams.act_Open,2));
               break;
            case ActiveType.type22:
               if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step40))
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.184")});
                  return;
               }
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.MODULE_ASTROLABE,ModuleParams.act_Open,1));
               break;
            case ActiveType.type23:
               if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step42))
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.184")});
                  return;
               }
               if(PopUpCenter.containsWin(ModuleName.COPY_HOOKON_ATTACK))
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.fubenguajitishi});
                  return;
               }
               if(TeamTools.isMopup())
               {
                  return;
               }
               GameScene.enterScene(GameScene.MODULE_SOUL);
               break;
            case ActiveType.type24:
               if(PopUpCenter.containsWin(ModuleName.COPY_HOOKON_ATTACK))
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("copyOnHook.1"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               if(TeamTools.isMopup())
               {
                  return;
               }
               if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step44))
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.184")});
                  return;
               }
               GameScene.enterScene(GameScene.TOWER_FIGHT_STAGE);
               break;
            case ActiveType.type25:
               if(MainData.getInstance().groupData.roleModle.level < 80)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":StringUtil.substitute(Globalization.getString("active.err25"),80)});
                  return;
               }
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.MODULE_ACTIVITY,ModuleParams.act_Open,"liveness"));
               break;
            case ActiveType.type26:
               if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step49))
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.184")});
                  return;
               }
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.MODULE_GEM_INTEGRAL,ModuleParams.act_Open));
               break;
            case ActiveType.type27:
               if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step48))
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.184")});
                  return;
               }
               GameScene.enterScene(GameScene.MODULE_CRYSTAL);
               break;
            case ActiveType.type28:
               if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step41))
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.184")});
                  return;
               }
               GameScene.enterScene(GameScene.ALLBLUE);
               break;
            case ActiveType.type29:
               if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step53))
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.184")});
                  return;
               }
               GameScene.enterScene(GameScene.MYSTERY_SAILING_MODULE);
               break;
            case ActiveType.type30:
               if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step54))
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.184")});
                  return;
               }
               if(PopUpCenter.containsWin(ModuleName.COPY_HOOKON_ATTACK))
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.fubenguajitishi,
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               if(TeamTools.isMopup())
               {
                  return;
               }
               GameScene.enterScene(GameScene.MANLY_MODULE);
               break;
            case ActiveType.type31:
               if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step21))
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.184")});
                  return;
               }
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.MODULE_ACTIVITY,ModuleParams.act_Open,"serverChallenge"));
               break;
            case ActiveType.type32:
               if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step21))
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.184")});
                  return;
               }
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.MODULE_ACTIVITY,ModuleParams.act_Open,"boat"));
               break;
            case ActiveType.type33:
               if(MainData.getInstance().userData.guild_id == 0)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.86")});
                  return;
               }
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_Union,ModuleParams.act_Open,{"indexID":5},true));
               break;
            case ActiveType.type34:
               if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step61))
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.184")});
                  return;
               }
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.ELEMENT_LEVELUP_MODULE,ModuleParams.act_Open,1));
         }
      }
      
      private function onGoldFinishHandler(param1:MouseEvent) : void
      {
         var _confirmPOP:Function;
         var event:MouseEvent = param1;
         if(this.task.gold_cost <= MainData.getInstance().userData.gold_num)
         {
            if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.NODE_TASKACTIVITY_GOLDFINISH))
            {
               AppFacade.instance.sendNotification(NoticeConst.TASKACTIVITY_FINISHBYGOLD,[this.date,this.task.gold_cost]);
            }
            else
            {
               _confirmPOP = function(param1:String, param2:String, param3:int, param4:String = ""):void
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
                     AppFacade.instance.sendNotification(NoticeConst.CS_SET_COSTNOTICE,dt);
                  };
                  _confirmCallback = function():void
                  {
                     AppFacade.instance.sendNotification(NoticeConst.TASKACTIVITY_FINISHBYGOLD,[date,task.gold_cost]);
                  };
                  pop = PopUpCenter.confirmSwitchShowWin(Core.popContainer,onlyName,popTXT + "\r\n",_confirmCallback,null,0,true);
                  (pop.cbAlertAgain as SwitchButton).addEventListener(ButtonEvent.Button_Update,_check);
               };
               _confirmPOP(StringUtil.substitute(Globalization.getString("taskactivity.1"),this.task.gold_cost),NoticeConst.TASKACTIVITY_FINISHBYGOLD,CloseNoticeFuncNode.NODE_TASKACTIVITY_GOLDFINISH);
            }
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("taskactivity.2"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      public function set enabled(param1:Boolean) : void
      {
         this.receiveBtn.enabled = param1;
         this.gotoBtn.enabled = param1;
         this.goldFinishBtn.enabled = param1;
      }
      
      public function setData(param1:TaskActivityInfo, param2:int, param3:int, param4:int) : void
      {
         var _loc7_:Date = null;
         var _loc8_:Date = null;
         this.task = param1;
         this.date = param2;
         var _loc5_:TaskActivity = TaskActivityManager.getInstance().currentActivity;
         var _loc6_:Date = new Date(_loc5_.startTime.time);
         _loc6_.date += param2 - 1;
         _loc6_.hours = 4;
         this.dayTxt.htmlText = StringUtil.substitute(Globalization.getString("taskactivity.3"),this.date);
         this.dayTxt2.htmlText = StringUtil.substitute(Globalization.getString("taskactivity.4"),_loc6_.month + 1,_loc6_.date);
         this.nameTxt.htmlText = StringUtil.substitute(Globalization.getString("taskactivity.5"),StringUtil.substitute(this.task.getTips(),param4));
         this.rewardTxt.htmlText = StringUtil.substitute(Globalization.getString("taskactivity.6"),this.task.getReward());
         this.currentTask.visible = false;
         this.completeSK.visible = false;
         this.maskUI.visible = false;
         this.nextOpenTxt.visible = false;
         switch(param3)
         {
            case 0:
               this.receiveBtn.text = Globalization.getString("taskactivity.7");
               this.gotoBtn.visible = false;
               this.goldFinishBtn.visible = false;
               this.receiveBtn.visible = true;
               this.receiveBtn.enabled = true;
               this.completeSK.visible = true;
               this.progressTxt.htmlText = StringUtil.substitute(Globalization.getString("taskactivity.11"),Globalization.getString("taskactivity.12"));
               break;
            case 1:
               this.receiveBtn.text = Globalization.getString("taskactivity.13");
               this.gotoBtn.visible = false;
               this.goldFinishBtn.visible = false;
               this.receiveBtn.enabled = false;
               this.receiveBtn.visible = true;
               this.completeSK.visible = true;
               this.progressTxt.htmlText = StringUtil.substitute(Globalization.getString("taskactivity.11"),Globalization.getString("taskactivity.12"));
               break;
            default:
               _loc7_ = new Date(_loc5_.startTime.time);
               _loc7_.date += param2 + 2;
               _loc8_ = new Date(TimeManager.getInstance().getTime());
               if(_loc8_.time > _loc6_.time)
               {
                  if(param2 != TaskActivityManager.getInstance().curTaskDay)
                  {
                     this.nextOpenTxt.visible = true;
                  }
               }
               if(_loc8_.time < _loc6_.time && _loc8_.time + 86400000 > _loc6_.time && _loc8_.time + 86400000 * 2 < _loc7_.time)
               {
                  this.maskUI.visible = true;
                  this.maskUI.setDate("o",false);
               }
               if(_loc6_.time > _loc8_.time + 86400000)
               {
                  this.maskUI.visible = true;
                  this.maskUI.setDate(StringUtil.substitute("{0}m{1}d",_loc6_.month + 1,_loc6_.date),true);
               }
               if(param2 < TaskActivityManager.getInstance().curTaskDay)
               {
                  this.progressTxt.htmlText = StringUtil.substitute(Globalization.getString("taskactivity.11"),StringUtil.substitute("{0}/{1}",TaskActivityManager.getInstance().curTaskTimes,param4));
               }
               else if(param2 == TaskActivityManager.getInstance().curTaskDay)
               {
                  this.currentTask.visible = true;
                  this.progressTxt.htmlText = StringUtil.substitute(Globalization.getString("taskactivity.11"),StringUtil.substitute("{0}/{1}",TaskActivityManager.getInstance().curTaskTimes,param4));
               }
               else
               {
                  this.progressTxt.htmlText = StringUtil.substitute(Globalization.getString("taskactivity.11"),StringUtil.substitute("{0}/{1}",0,param4));
               }
               this.receiveBtn.text = Globalization.getString("taskactivity.7");
               this.gotoBtn.visible = true;
               this.goldFinishBtn.visible = true;
               this.receiveBtn.visible = false;
         }
         if(this.task.direct_arrive != 0 && Boolean(this.gotoBtn.visible))
         {
            this.gotoBtn.visible = true;
            this.goldFinishBtn.x = 105;
         }
         else
         {
            this.gotoBtn.visible = false;
            this.goldFinishBtn.x = 64;
         }
      }
   }
}

