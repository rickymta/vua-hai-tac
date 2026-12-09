package game.modules.guide.guideconst
{
   import game.data.openSwitch.OpenSwitchEnum;
   import game.data.task.enum.TaskState;
   import game.manager.XmlManager;
   import game.modules.guide.manager.GuideManager;
   import game.modules.guide.step.Step;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   
   public class GuideConst
   {
      
      private var _guideManager:GuideManager;
      
      private var _guideList:Array;
      
      public function GuideConst(param1:GuideManager)
      {
         super();
         this._guideManager = param1;
         this._guideList = [];
      }
      
      public function doModuleGuide(param1:int, param2:int, param3:Object) : void
      {
         switch(param1)
         {
            case Step.TASK:
         }
      }
      
      public function doNpcGuide(param1:int, param2:int, param3:int = 0) : void
      {
         switch(param1)
         {
            case 15:
               if((param2 == TaskState.t_Execute || param2 == TaskState.t_Finish) && param3 == 8)
               {
                  this._guideList[Step.TOWN] = null;
                  this._guideManager.setGuideList(this._guideList);
                  AppFacade.instance.sendNotification(NoticeConst.TOWN_HIDEGUIDE);
               }
               if(param2 == TaskState.t_Finish && param3 == int(XmlManager.taskConf[param1].@comNpcId) || param2 == TaskState.t_canAccept && param3 == int(XmlManager.taskConf[param1].@acceptNpcId))
               {
                  AppFacade.instance.sendNotification(NoticeConst.TASKTRACKING_HIDEGUIDE);
               }
               break;
            case 1037:
               if(param2 == TaskState.t_Execute && param3 == 107)
               {
                  AppFacade.instance.sendNotification(NoticeConst.TASKTRACKING_HIDEGUIDE);
               }
               if(param2 == TaskState.t_Finish && param3 == int(XmlManager.taskConf[param1].@comNpcId) || param2 == TaskState.t_canAccept && param3 == int(XmlManager.taskConf[param1].@acceptNpcId))
               {
                  AppFacade.instance.sendNotification(NoticeConst.TASKTRACKING_HIDEGUIDE);
               }
               break;
            case 22:
               if(param2 == TaskState.t_Execute && param3 == 12)
               {
                  AppFacade.instance.sendNotification(NoticeConst.TASKTRACKING_HIDEGUIDE);
               }
               else if(param2 == TaskState.t_Finish && param3 == int(XmlManager.taskConf[param1].@comNpcId) || param2 == TaskState.t_canAccept && param3 == int(XmlManager.taskConf[param1].@acceptNpcId))
               {
                  AppFacade.instance.sendNotification(NoticeConst.TASKTRACKING_HIDEGUIDE);
               }
               break;
            case 1024:
               if(param2 == TaskState.t_Finish || param2 == TaskState.t_Execute && param3 == 208)
               {
                  AppFacade.instance.sendNotification(NoticeConst.TASKTRACKING_HIDEGUIDE);
               }
               if(param2 == TaskState.t_Finish && param3 == int(XmlManager.taskConf[param1].@comNpcId) || param2 == TaskState.t_canAccept && param3 == int(XmlManager.taskConf[param1].@acceptNpcId))
               {
                  AppFacade.instance.sendNotification(NoticeConst.TASKTRACKING_HIDEGUIDE);
               }
               break;
            default:
               if(param2 == TaskState.t_Finish && param3 == int(XmlManager.taskConf[param1].@comNpcId) || param2 == TaskState.t_canAccept && param3 == int(XmlManager.taskConf[param1].@acceptNpcId))
               {
                  AppFacade.instance.sendNotification(NoticeConst.TASKTRACKING_HIDEGUIDE);
               }
         }
      }
      
      public function doTaskGuide(param1:int, param2:int, param3:Boolean = false) : void
      {
         switch(param1)
         {
            case 15:
               if(param2 == TaskState.t_Execute || param2 == TaskState.t_Finish)
               {
                  this._guideList[Step.TOWN] = [1];
                  this._guideManager.setGuideList(this._guideList);
                  AppFacade.instance.sendNotification(NoticeConst.TOWN_SHOWGUIDE);
               }
               break;
            case 16:
               if(param2 == TaskState.t_Execute || param2 == TaskState.t_Finish)
               {
                  AppFacade.instance.sendNotification(NoticeConst.TASKTRACKING_SHOWGUIDE);
               }
               break;
            case 26:
               if(param2 == TaskState.t_Execute || param2 == TaskState.t_Finish)
               {
                  AppFacade.instance.sendNotification(NoticeConst.TASKTRACKING_SHOWGUIDE);
               }
               break;
            case 17:
               if(param2 == TaskState.t_Execute || param2 == TaskState.t_Finish)
               {
                  AppFacade.instance.sendNotification(NoticeConst.TASKTRACKING_SHOWGUIDE);
               }
               else if(param2 == TaskState.t_Complete)
               {
                  this._guideList[Step.FRIEND] = [1,2,7];
                  this._guideManager.setGuideList(this._guideList);
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_OPENWINDOW,[OpenSwitchEnum.step1,true]);
               }
               break;
            case 19:
               AppFacade.instance.sendNotification(NoticeConst.GUIDE_HIDE_BUTTON_NOTICE);
               if(param2 == TaskState.t_Execute || param2 == TaskState.t_Finish)
               {
                  this._guideList[Step.FRIEND] = null;
                  this._guideManager.setGuideList(this._guideList);
                  AppFacade.instance.sendNotification(NoticeConst.TASKTRACKING_SHOWGUIDE);
               }
               else if(param2 == TaskState.t_Complete)
               {
                  this._guideList[Step.STRENGTHEN] = [1,2,3,4,5];
                  this._guideManager.setGuideList(this._guideList);
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_OPENWINDOW,[OpenSwitchEnum.step2,true]);
               }
               break;
            case 21:
               if(param2 == TaskState.t_Execute || param2 == TaskState.t_Finish)
               {
                  this._guideList[Step.STRENGTHEN] = null;
                  this._guideManager.setGuideList(this._guideList);
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_HIDE_BUTTON_NOTICE);
                  AppFacade.instance.sendNotification(NoticeConst.TASKTRACKING_SHOWGUIDE);
               }
               break;
            case 25:
               if(param2 == TaskState.t_Execute || param2 == TaskState.t_Finish)
               {
                  AppFacade.instance.sendNotification(NoticeConst.TASKTRACKING_SHOWGUIDE);
               }
               if(param2 == TaskState.t_Complete)
               {
               }
               break;
            case 22:
               if(param2 == TaskState.t_Execute)
               {
                  if(!param3)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_NEW_HERO,1);
                  }
                  this._guideList[Step.PUB] = [1,2,8];
                  this._guideManager.setGuideList(this._guideList);
               }
               break;
            case 1004:
               if(param2 == TaskState.t_Execute)
               {
                  AppFacade.instance.sendNotification(NoticeConst.TASKTRACKING_HIDEGUIDE);
                  if(!param3)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_OPENWINDOW,[OpenSwitchEnum.step4,true]);
                  }
                  this._guideList[Step.FORMATION] = [1,2,3];
                  this._guideManager.setGuideList(this._guideList);
               }
               break;
            case 31:
               if(param2 == TaskState.t_Finish)
               {
                  AppFacade.instance.sendNotification(NoticeConst.TASKTRACKING_SHOWGUIDE);
               }
               break;
            case 23:
               if(param2 == TaskState.t_Execute)
               {
                  AppFacade.instance.sendNotification(NoticeConst.TASKTRACKING_SHOWGUIDE);
               }
               if(param2 == TaskState.t_Finish)
               {
                  AppFacade.instance.sendNotification(NoticeConst.TASKTRACKING_SHOWGUIDE);
               }
               break;
            case 24:
               if(param2 == TaskState.t_Execute)
               {
                  AppFacade.instance.sendNotification(NoticeConst.TASKTRACKING_SHOWGUIDE);
               }
               if(param2 == TaskState.t_Finish)
               {
                  AppFacade.instance.sendNotification(NoticeConst.TASKTRACKING_SHOWGUIDE);
               }
               break;
            case 32:
               if(param2 == TaskState.t_Finish)
               {
                  AppFacade.instance.sendNotification(NoticeConst.TASKTRACKING_SHOWGUIDE);
                  this._guideList[Step.WORLDMAP] = [1];
                  this._guideManager.setGuideList(this._guideList);
               }
               break;
            case 11001:
               if(param2 == TaskState.t_Execute)
               {
                  this._guideList[Step.WORLDMAP] = null;
                  this._guideList[Step.SHIP] = [1,2];
                  this._guideManager.setGuideList(this._guideList);
                  if(!param3)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_OPENWINDOW,[OpenSwitchEnum.step6,true]);
                  }
               }
               else if(param2 == TaskState.t_Finish)
               {
                  if(!param3)
                  {
                     this._guideList[Step.SHIP_BACKGROUND] = [4,5,6];
                     this._guideManager.setGuideList(this._guideList);
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_GIRLTIPS,8);
                  }
               }
               break;
            case 11003:
               if(param2 == TaskState.t_Finish)
               {
                  this._guideList[Step.PUB] = [1,2,8];
                  this._guideManager.setGuideList(this._guideList);
               }
               else if(param2 == TaskState.t_Complete)
               {
                  this._guideList[Step.PUB] = null;
                  this._guideManager.setGuideList(this._guideList);
               }
               break;
            case 11005:
               if(param2 == TaskState.t_Execute)
               {
                  this._guideList[Step.SHIP] = null;
                  this._guideList[Step.SAIL] = [1,2,3];
                  this._guideManager.setGuideList(this._guideList);
               }
               else if(param2 == TaskState.t_Complete)
               {
                  this._guideList[Step.SAIL] = null;
                  this._guideManager.setGuideList(this._guideList);
               }
               break;
            case 11006:
               if(param2 == TaskState.t_Execute)
               {
                  this._guideList[Step.SAIL] = null;
                  this._guideList[Step.PORT] = [1,2];
                  this._guideManager.setGuideList(this._guideList);
                  if(!param3)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_OPENWINDOW,[OpenSwitchEnum.step7,true]);
                  }
               }
               else if(param2 == TaskState.t_Complete)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_OPENWINDOW,[OpenSwitchEnum.step8,false]);
               }
               break;
            case 1047:
               if(param2 == TaskState.t_Execute)
               {
                  this._guideList[Step.SHIP] = [3,4];
                  this._guideManager.setGuideList(this._guideList);
                  if(!param3)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_OPENWINDOW,[OpenSwitchEnum.step9,false]);
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_SHOWARROW,OpenSwitchEnum.step6);
                  }
               }
               else if(param2 == TaskState.t_Complete)
               {
                  this._guideList[Step.SHIP] = null;
                  this._guideList[Step.CHOOSETRAINTIME] = null;
                  this._guideList[Step.HEROTRAIN] = null;
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_OPENWINDOW,[OpenSwitchEnum.step38,false]);
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_SHOWARROW,OpenSwitchEnum.step4);
                  this._guideList[Step.FORMATION] = [4];
                  this._guideManager.setGuideList(this._guideList);
               }
               break;
            case 1019:
               if(param2 == TaskState.t_Execute)
               {
                  if(!param3)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_OPENWINDOW,[OpenSwitchEnum.step19,true]);
                  }
                  this._guideList[Step.ARENA] = [1,2];
                  this._guideManager.setGuideList(this._guideList);
               }
               else if(param2 == TaskState.t_Finish)
               {
                  AppFacade.instance.sendNotification(NoticeConst.TASKTRACKING_SHOWGUIDE);
               }
               else if(param2 == TaskState.t_Complete)
               {
                  this._guideList[Step.ARENA] = null;
                  this._guideManager.setGuideList(this._guideList);
               }
               break;
            case 1037:
               if(param2 == TaskState.t_Execute)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_NEW_HERO,3);
                  this._guideList[Step.PUB] = [3,4,5,6,7,8,9];
                  this._guideManager.setGuideList(this._guideList);
               }
               else if(param2 == TaskState.t_Complete)
               {
                  this._guideList[Step.PUB] = null;
                  this._guideManager.setGuideList(this._guideList);
               }
               break;
            case 1014:
               if(param2 == TaskState.t_Complete)
               {
                  if(!param3)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_OPENWINDOW,[OpenSwitchEnum.step14,false]);
                  }
               }
               break;
            case 11011:
               if(param2 == TaskState.t_Execute)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_HIDE_BUTTON_NOTICE);
               }
               break;
            case 12004:
               if(param2 == TaskState.t_Execute)
               {
                  if(!param3)
                  {
                     this._guideList[Step.CHOOSECOPY] = [1];
                     this._guideManager.setGuideList(this._guideList);
                  }
               }
               break;
            case 12007:
               if(param2 == TaskState.t_Execute)
               {
                  this._guideList[Step.SHIP] = [5,6];
                  this._guideManager.setGuideList(this._guideList);
                  if(!param3)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_SHOWARROW,OpenSwitchEnum.step6);
                  }
               }
               else if(param2 == TaskState.t_Finish)
               {
                  if(!param3)
                  {
                     this._guideList[Step.SHIP] = null;
                     this._guideList[Step.STUDY] = [1,2,3];
                     this._guideManager.setGuideList(this._guideList);
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_OPENWINDOW,[OpenSwitchEnum.step12,true]);
                  }
               }
               else if(param2 == TaskState.t_Complete)
               {
                  this._guideList[Step.SHIP] = null;
                  this._guideList[Step.STUDY] = null;
                  this._guideManager.setGuideList(this._guideList);
               }
               break;
            case 1016:
               if(param2 == TaskState.t_Execute)
               {
                  this._guideList[Step.SHIP] = [9,10,11];
                  this._guideManager.setGuideList(this._guideList);
                  if(!param3)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_OPENWINDOW,[OpenSwitchEnum.step16,false,true]);
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_SHOWARROW,OpenSwitchEnum.step6);
                  }
               }
               else if(param2 == TaskState.t_Finish)
               {
                  if(!param3)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_USE_PETEGG,1);
                     this._guideList[Step.PETROOM] = [1,2];
                     this._guideList[Step.PETTRAIN] = [1,2,3,4,5,6,7,8];
                     this._guideManager.setGuideList(this._guideList);
                  }
               }
               else if(param2 == TaskState.t_Complete)
               {
                  this._guideList[Step.PETROOM] = null;
                  this._guideList[Step.PETTRAIN] = null;
                  this._guideManager.setGuideList(this._guideList);
               }
               break;
            case 1020:
               if(param2 == TaskState.t_Finish)
               {
                  if(!param3)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_OPENWINDOW,[OpenSwitchEnum.step20,false]);
                  }
               }
               break;
            case 1050:
               if(param2 == TaskState.t_Complete)
               {
                  if(!param3)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_OPENWINDOW,[OpenSwitchEnum.step22,false]);
                  }
               }
               break;
            case 12001:
               if(param2 == TaskState.t_Execute)
               {
                  this._guideList[Step.SHIP] = [7,8];
                  this._guideManager.setGuideList(this._guideList);
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_SHOWARROW,OpenSwitchEnum.step6);
                  if(!param3)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_OPENWINDOW,[OpenSwitchEnum.step10,false]);
                  }
               }
               else if(param2 == TaskState.t_Finish)
               {
                  if(!param3)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.TASKTRACKING_SHOWGUIDE);
                  }
               }
               else if(param2 == TaskState.t_Complete)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_OPENWINDOW,[OpenSwitchEnum.step11,false]);
               }
               break;
            case 13003:
               if(param2 == TaskState.t_Complete)
               {
                  if(!param3)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_OPENWINDOW,[OpenSwitchEnum.step13,false]);
                  }
               }
               break;
            case 1021:
               if(param2 == TaskState.t_Complete)
               {
                  if(!param3)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_OPENWINDOW,[OpenSwitchEnum.step21,false]);
                  }
               }
               break;
            case 1017:
               if(param2 == TaskState.t_Execute)
               {
                  this._guideList[Step.FRIEND] = [3,4];
                  this._guideManager.setGuideList(this._guideList);
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_SHOWARROW,OpenSwitchEnum.step1);
               }
               else if(param2 == TaskState.t_Complete)
               {
                  this._guideList[Step.FRIEND] = null;
                  this._guideManager.setGuideList(this._guideList);
               }
               break;
            case 1023:
               if(param2 == TaskState.t_Execute)
               {
                  if(!param3)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_OPENWINDOW,[OpenSwitchEnum.step23,true]);
                  }
                  this._guideList[Step.RESOURCES] = [1,2];
                  this._guideManager.setGuideList(this._guideList);
               }
               break;
            case 1024:
               if(param2 == TaskState.t_Execute)
               {
                  if(!param3)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.TASKTRACKING_SHOWGUIDE);
                     this._guideList[Step.TALK] = [1];
                     this._guideList[Step.EXPLORE] = [1,2];
                     this._guideManager.setGuideList(this._guideList);
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_OPENWINDOW,[OpenSwitchEnum.step24,false]);
                  }
               }
               else if(param2 == TaskState.t_Complete)
               {
                  if(!param3)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.TASKTRACKING_HIDEGUIDE);
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_OPENWINDOW,[OpenSwitchEnum.step25,false]);
                  }
               }
               else if(param2 == TaskState.t_Finish)
               {
                  if(!param3)
                  {
                     this._guideList[Step.TALK] = null;
                     this._guideList[Step.EXPLORE] = null;
                     this._guideManager.setGuideList(this._guideList);
                     AppFacade.instance.sendNotification(NoticeConst.TASKTRACKING_SHOWGUIDE);
                  }
               }
               break;
            case 15006:
               if(param2 == TaskState.t_Complete)
               {
                  if(!param3)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_OPENWINDOW,[OpenSwitchEnum.step26,false]);
                  }
               }
               break;
            case 16010:
               if(param2 == TaskState.t_Complete)
               {
                  if(!param3)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_OPENWINDOW,[OpenSwitchEnum.step27,false]);
                  }
               }
               break;
            case 17008:
               if(param2 == TaskState.t_Complete)
               {
                  if(!param3)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_OPENWINDOW,[OpenSwitchEnum.step28,false]);
                  }
               }
               break;
            case 17003:
               if(param2 == TaskState.t_Complete)
               {
                  if(!param3)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_OPENWINDOW,[OpenSwitchEnum.step29,false]);
                  }
               }
               break;
            case 1030:
               if(param2 == TaskState.t_Execute)
               {
                  if(!param3)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_SHOWARROW,OpenSwitchEnum.step6);
                  }
                  this._guideList[Step.SHIP_BACKGROUND] = [1,2];
                  this._guideManager.setGuideList(this._guideList);
               }
               break;
            case 1044:
               if(param2 == TaskState.t_Execute)
               {
                  if(!param3)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_OPENWINDOW,[OpenSwitchEnum.step36,false]);
                  }
                  this._guideList[Step.SHIP] = null;
                  this._guideManager.setGuideList(this._guideList);
               }
               break;
            case 18003:
               if(param2 == TaskState.t_Complete)
               {
                  if(!param3)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_OPENWINDOW,[OpenSwitchEnum.step31,false]);
                  }
               }
               break;
            case 19006:
               if(param2 == TaskState.t_Complete)
               {
                  if(!param3)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_GIRLTIPS,6);
                  }
               }
               break;
            case 14004:
               if(param2 == TaskState.t_Complete)
               {
                  if(!param3)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_OPENWINDOW,[OpenSwitchEnum.step40,false]);
                  }
               }
               break;
            case 43005:
               break;
            case 34001:
               if(param2 == TaskState.t_Complete)
               {
                  if(!param3)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.OPENSTEP_PLAY,{
                        "stepid":OpenSwitchEnum.step42,
                        "isArrow":false
                     });
                  }
               }
               break;
            case 23006:
               if(param2 == TaskState.t_Complete)
               {
                  if(!param3)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_OPENWINDOW,[OpenSwitchEnum.step43,false]);
                  }
               }
               if(param2 == TaskState.t_Finish)
               {
                  if(!param3)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_OPENWINDOW,[OpenSwitchEnum.step46,false]);
                  }
               }
               break;
            case 28001:
               if(param2 == TaskState.t_Execute)
               {
                  if(!param3)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_OPENWINDOW,[OpenSwitchEnum.step44,false]);
                  }
               }
               break;
            case 23001:
               if(param2 == TaskState.t_Execute)
               {
                  if(!param3)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_OPENWINDOW,[OpenSwitchEnum.step45,false]);
                  }
               }
               break;
            case 22008:
               if(param2 == TaskState.t_Complete)
               {
                  if(!param3)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_OPENWINDOW,[OpenSwitchEnum.step47,false]);
                  }
               }
               break;
            case 47005:
               if(param2 == TaskState.t_Complete)
               {
                  if(!param3)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_OPENWINDOW,[OpenSwitchEnum.step48,false]);
                  }
               }
               break;
            case 49002:
               if(param2 == TaskState.t_Execute)
               {
                  if(!param3)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_OPENWINDOW,[OpenSwitchEnum.step49,false]);
                  }
               }
               break;
            case 38001:
               if(param2 == TaskState.t_Complete)
               {
                  if(!param3)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_OPENWINDOW,[OpenSwitchEnum.step50,false]);
                  }
               }
               break;
            case 39006:
               if(param2 == TaskState.t_Complete)
               {
                  if(!param3)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_OPENWINDOW,[OpenSwitchEnum.step51,false]);
                  }
               }
               break;
            case 51001:
               if(param2 == TaskState.t_Complete)
               {
                  if(!param3)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_OPENWINDOW,[OpenSwitchEnum.step52,false]);
                  }
               }
               break;
            case 52001:
               if(param2 == TaskState.t_Complete)
               {
                  if(!param3)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_OPENWINDOW,[OpenSwitchEnum.step53,false]);
                  }
               }
               break;
            case 53005:
               if(param2 == TaskState.t_Complete)
               {
                  if(!param3)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_OPENWINDOW,[OpenSwitchEnum.step54,false]);
                  }
               }
               break;
            case 33001:
               if(param2 == TaskState.t_Complete)
               {
                  if(!param3)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_OPENWINDOW,[OpenSwitchEnum.step55,true]);
                     this._guideList[Step.PETTRAIN] = [9];
                     this._guideManager.setGuideList(this._guideList);
                  }
               }
               break;
            case 54005:
               if(param2 == TaskState.t_Complete)
               {
                  if(!param3)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_OPENWINDOW,[OpenSwitchEnum.step56,true]);
                  }
               }
               break;
            case 72005:
               if(param2 == TaskState.t_Complete)
               {
                  if(!param3)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_OPENWINDOW,[OpenSwitchEnum.step60,true]);
                  }
               }
               break;
            case 60001:
               if(param2 == TaskState.t_Complete)
               {
                  if(!param3)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_OPENWINDOW,[OpenSwitchEnum.step61,true]);
                  }
               }
               break;
            case 62001:
               if(param2 == TaskState.t_Complete)
               {
                  if(!param3)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_OPENWINDOW,[OpenSwitchEnum.step62,true]);
                  }
               }
               break;
            case 63001:
               if(param2 == TaskState.t_Complete)
               {
                  if(!param3)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_OPENWINDOW,[OpenSwitchEnum.step63,true]);
                  }
               }
         }
      }
   }
}

