package game.modules.guide.manager
{
   import game.data.MainData;
   import game.modules.guide.guideconst.GuideConst;
   import game.modules.guide.step.Step;
   import game.modules.guide.view.GuideArrow;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.rooms.RoomsLib;
   import mmo.Core;
   import mx.resources.ResourceManager;
   import util.Globalization;
   
   public class GuideManager
   {
      
      private static var _instance:GuideManager;
      
      private var guideList:Array = [];
      
      public var paneList:Array = [];
      
      private var _taskID:int;
      
      private var _taskState:int;
      
      private var _isNew:Boolean;
      
      private var guideConst:GuideConst = new GuideConst(this);
      
      public function GuideManager(param1:PrivateClass)
      {
         super();
      }
      
      public static function getInstance() : GuideManager
      {
         return _instance = _instance || new GuideManager(new PrivateClass());
      }
      
      public function setGuideList(param1:Array) : void
      {
         this.guideList = param1;
      }
      
      public function isGuide(param1:int) : Boolean
      {
         if(this.guideList[param1] == undefined || this.guideList[param1] == null)
         {
            return false;
         }
         if(param1 == Step.CHOOSECOPY)
         {
            this.guideList[param1] = null;
            return true;
         }
         if(this.guideList[param1].length > 0)
         {
            return true;
         }
         return false;
      }
      
      public function getRunningGuide(param1:int, param2:Object) : void
      {
         switch(param1)
         {
            case Step.COPY:
               AppFacade.instance.sendNotification(NoticeConst.GUIDE_HIDE_BUTTON_NOTICE);
               AppFacade.instance.sendNotification(NoticeConst.TASKTRACKING_HIDEGUIDE);
               break;
            case Step.PUB:
               this.paneList[Step.PUB] = param2;
               if(this.guideList[Step.PUB] != undefined && this.guideList[Step.PUB][0] == 1)
               {
                  AppFacade.instance.sendNotification(NoticeConst.TASKTRACKING_HIDEGUIDE);
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_HIDE_BUTTON_NOTICE);
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.RIGHT,param2,ResourceManager.getInstance().getString("Globalization","GuideTips0"),[167,130]]);
               }
               else if(this.guideList[param1] != undefined && this.guideList[Step.PUB][0] == 3)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_HIDE_BUTTON_NOTICE);
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.RIGHT,param2,ResourceManager.getInstance().getString("Globalization","GuideTips1"),[90,50]]);
               }
               break;
            case Step.FRIEND:
               this.paneList[Step.FRIEND] = param2;
               if(this.guideList[Step.FRIEND] != undefined && this.guideList[Step.FRIEND][0] == 1)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_HIDE_BUTTON_NOTICE);
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.RIGHT,param2,ResourceManager.getInstance().getString("Globalization","GuideTips2"),[590,110]]);
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.LEFT,param2,ResourceManager.getInstance().getString("Globalization","GuideTips3"),[560,170]]);
               }
               else if(this.guideList[Step.FRIEND] != undefined && this.guideList[Step.FRIEND][0] == 3)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_HIDE_BUTTON_NOTICE);
                  this.guideList[Step.TRANSFER] = [1,2];
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.RIGHT,param2,ResourceManager.getInstance().getString("Globalization","GuideTips4"),[576,435]]);
               }
               else if(this.guideList[Step.FRIEND] != undefined && this.guideList[Step.FRIEND][0] == 5)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_HIDE_BUTTON_NOTICE);
                  this.guideList[Step.SKILL] = [1,2,3];
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.RIGHT,param2,ResourceManager.getInstance().getString("Globalization","GuideTips5"),[651,435]]);
               }
               break;
            case Step.STRENGTHEN:
               this.paneList[Step.STRENGTHEN] = param2;
               if(this.guideList[Step.STRENGTHEN] != undefined && this.guideList[Step.STRENGTHEN][0] == 1)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_HIDE_BUTTON_NOTICE);
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_GIRLTIPS,1);
               }
               break;
            case Step.FORMATION:
               this.paneList[Step.FORMATION] = param2;
               if(this.guideList[Step.FORMATION] != undefined && this.guideList[Step.FORMATION][0] == 1)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_HIDE_BUTTON_NOTICE);
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.UP,param2,ResourceManager.getInstance().getString("Globalization","GuideTips6"),[116,122]]);
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.LEFT,param2,ResourceManager.getInstance().getString("Globalization","GuideTips7"),[440,193]]);
               }
               else if(this.guideList[Step.FORMATION] != undefined && this.guideList[Step.FORMATION][0] == 4)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_HIDE_BUTTON_NOTICE);
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.RIGHT,param2,ResourceManager.getInstance().getString("Globalization","GuideTips8"),[480,403]]);
               }
               break;
            case Step.SHIP:
               this.paneList[Step.SHIP] = param2;
               if(this.guideList[Step.SHIP] != undefined && this.guideList[Step.SHIP][0] == 1)
               {
                  if(MainData.getInstance().shipData.getRoomByRoomID(RoomsLib.CAPTAIN_ROOM))
                  {
                     this.nextStep(Step.SHIP);
                  }
                  else
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.RIGHT,param2,ResourceManager.getInstance().getString("Globalization","GuideTips9"),[120,-54]]);
                  }
               }
               else if(this.guideList[Step.SHIP] != undefined && this.guideList[Step.SHIP][0] == 3)
               {
                  if(MainData.getInstance().shipData.getRoomByRoomID(RoomsLib.TRAIN_ROOM))
                  {
                     this.nextStep(Step.SHIP);
                  }
                  else
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.RIGHT,param2,ResourceManager.getInstance().getString("Globalization","GuideTips10"),[248,34]]);
                  }
               }
               else if(this.guideList[Step.SHIP] != undefined && this.guideList[Step.SHIP][0] == 5)
               {
                  if(MainData.getInstance().shipData.getRoomByRoomID(RoomsLib.STUDY_ROOM))
                  {
                     this.nextStep(Step.SHIP);
                  }
                  else
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.RIGHT,param2,ResourceManager.getInstance().getString("Globalization","GuideTips11"),[66,58]]);
                  }
               }
               else if(this.guideList[Step.SHIP] != undefined && this.guideList[Step.SHIP][0] == 7)
               {
                  if(MainData.getInstance().shipData.getRoomByRoomID(RoomsLib.HOSPITAL_ROOM))
                  {
                     this.nextStep(Step.SHIP);
                  }
                  else
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.RIGHT,param2,ResourceManager.getInstance().getString("Globalization","GuideTips12"),[66,159]]);
                  }
               }
               else if(this.guideList[Step.SHIP] != undefined && this.guideList[Step.SHIP][0] == 9)
               {
                  if(MainData.getInstance().shipData.getRoomByRoomID(RoomsLib.PET_ROOM))
                  {
                     this.nextStep(Step.SHIP);
                  }
                  else
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.RIGHT,param2,ResourceManager.getInstance().getString("Globalization","GuideTips13"),[-123,159]]);
                  }
               }
               break;
            case Step.CAPTAIN:
               this.paneList[Step.CAPTAIN] = param2;
               if(this.guideList[Step.CAPTAIN] != undefined && this.guideList[Step.CAPTAIN][0] == 1)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.RIGHT,param2,ResourceManager.getInstance().getString("Globalization","GuideTips14"),[287,156]]);
               }
               break;
            case Step.SHIP_BACKGROUND:
               this.paneList[Step.SHIP_BACKGROUND] = param2;
               if(this.guideList[Step.SHIP_BACKGROUND] != undefined && this.guideList[Step.SHIP_BACKGROUND][0] == 1)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.RIGHT,this.paneList[Step.SHIP_BACKGROUND],ResourceManager.getInstance().getString("Globalization","GuideTips15"),[Core.stgW - 260,40]]);
               }
               break;
            case Step.SAIL:
               this.paneList[Step.SAIL] = param2;
               if(this.guideList[Step.SAIL] != undefined && this.guideList[Step.SAIL][0] == 1)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.RIGHT,param2,ResourceManager.getInstance().getString("Globalization","GuideTips16"),[406,119]]);
               }
               break;
            case Step.PORT:
               this.paneList[Step.PORT] = param2;
               if(this.guideList[Step.PORT] != undefined && this.guideList[Step.PORT][0] == 1)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_GIRLTIPS,2);
               }
               break;
            case Step.COMPANY:
               if(this.guideList[Step.COMPANY] != undefined && this.guideList[Step.COMPANY][0] == 1)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_HIDE_BUTTON_NOTICE);
                  this.guideList[Step.COMPANY] = null;
               }
               break;
            case Step.TRAINROOM:
               this.paneList[Step.TRAINROOM] = param2;
               if(this.guideList[Step.TRAINROOM] != undefined && this.guideList[Step.TRAINROOM][0] == 1)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.RIGHT,param2,ResourceManager.getInstance().getString("Globalization","GuideTips17"),[290,185]]);
                  this.guideList[Step.TRAINROOM] = null;
                  this.guideList[Step.HEROTRAIN] = [1,2,3];
               }
               break;
            case Step.HEROTRAIN:
               this.paneList[Step.HEROTRAIN] = param2;
               if(this.guideList[Step.HEROTRAIN] != undefined && this.guideList[Step.HEROTRAIN][0] == 1)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.UP,param2,ResourceManager.getInstance().getString("Globalization","GuideTips18"),[98,125]]);
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.LEFT,param2,ResourceManager.getInstance().getString("Globalization","GuideTips19"),[425,110]]);
                  this.guideList[Step.CHOOSETRAINTIME] = [1,2];
               }
               break;
            case Step.CHOOSETRAINTIME:
               this.paneList[Step.CHOOSETRAINTIME] = param2;
               if(this.guideList[Step.CHOOSETRAINTIME] != undefined && this.guideList[Step.CHOOSETRAINTIME][0] == 1)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.RIGHT,param2,ResourceManager.getInstance().getString("Globalization","GuideTips20"),[param2.mc.btn_ok.x,param2.mc.btn_ok.y + 50]]);
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this.paneList[Step.HEROTRAIN]);
               }
               break;
            case Step.ARENA:
               this.paneList[Step.ARENA] = param2;
               if(this.guideList[Step.ARENA] != undefined && this.guideList[Step.ARENA][0] == 1)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.DOWN,param2,ResourceManager.getInstance().getString("Globalization","GuideTips21"),[Core.stgW - 513,175]]);
               }
               break;
            case Step.RESOURCES:
               this.paneList[Step.RESOURCES] = param2;
               if(this.guideList[Step.RESOURCES] != undefined && this.guideList[Step.RESOURCES][0] == 1)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_GIRLTIPS,4);
               }
               break;
            case Step.CHOOSEGROUP:
               AppFacade.instance.sendNotification(NoticeConst.GUIDE_GIRLTIPS,5);
               break;
            case Step.STUDY:
               this.paneList[Step.STUDY] = param2;
               if(this.guideList[Step.STUDY] != undefined && this.guideList[Step.STUDY][0] == 1)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.UP,param2,ResourceManager.getInstance().getString("Globalization","GuideTips22"),[154,137]]);
               }
               break;
            case Step.TRANSFER:
               this.paneList[Step.TRANSFER] = param2;
               if(this.guideList[Step.TRANSFER] != undefined && this.guideList[Step.TRANSFER][0] == 1)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.RIGHT,param2,ResourceManager.getInstance().getString("Globalization","GuideTips23"),[116,347]]);
               }
               break;
            case Step.SKILL:
               this.paneList[Step.SKILL] = param2;
               if(this.guideList[Step.SKILL] != undefined && this.guideList[Step.SKILL][0] == 1)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.LEFT,param2,ResourceManager.getInstance().getString("Globalization","GuideTips24"),[163,193]]);
               }
               break;
            case Step.PETROOM:
               this.paneList[Step.PETROOM] = param2;
               if(this.guideList[Step.PETROOM] != undefined && this.guideList[Step.PETROOM][0] == 1)
               {
               }
               break;
            case Step.PETTRAIN:
               this.paneList[Step.PETTRAIN] = param2;
               if(this.guideList[Step.PETTRAIN] != undefined && this.guideList[Step.PETTRAIN][0] == 1)
               {
                  this.guideList[Step.PETROOM] = null;
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_GIRLTIPS,10);
               }
               if(this.guideList[Step.PETTRAIN] != undefined && this.guideList[Step.PETTRAIN][0] == 9)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.DOWN,param2,Globalization.getString("guide.9"),[600,250]]);
               }
               break;
            case Step.EXPLORE:
               this.paneList[Step.EXPLORE] = param2;
               if(this.guideList[Step.EXPLORE] != undefined && this.guideList[Step.EXPLORE][0] == 1)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.RIGHT,param2,ResourceManager.getInstance().getString("Globalization","GuideTips56"),[375,530]]);
               }
               break;
            case Step.PETINFO:
               this.paneList[Step.PETINFO] = param2;
         }
      }
      
      public function updateGuide(param1:int, param2:int, param3:Boolean = false) : void
      {
         if(this._taskID == param1 && this._taskState == param2)
         {
            return;
         }
         this._taskID = param1;
         this._taskState = param2;
         this._isNew = param3;
         this.guideConst.doTaskGuide(param1,param2,param3);
      }
      
      public function openNpcDialog(param1:int) : void
      {
         this.guideConst.doNpcGuide(this._taskID,this._taskState,param1);
      }
      
      private function toSkillGuide(param1:int, param2:int = 0) : void
      {
         if(this.guideList[Step.SKILL] != undefined && this.guideList[Step.SKILL][0] == 1 && param2 == 1)
         {
            AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this.paneList[Step.SKILL]);
            AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.RIGHT,this.paneList[Step.SKILL],ResourceManager.getInstance().getString("Globalization","GuideTips26"),[34,368]]);
            (this.guideList[param1] as Array).shift();
         }
         else if(this.guideList[Step.SKILL] != undefined && this.guideList[Step.SKILL][0] == 2)
         {
            AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this.paneList[Step.SKILL]);
            AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.RIGHT,this.paneList[Step.SKILL],ResourceManager.getInstance().getString("Globalization","GuideTips27"),[493,13]]);
            (this.guideList[param1] as Array).shift();
         }
         else if(this.guideList[Step.SKILL] != undefined && this.guideList[Step.SKILL][0] == 3)
         {
            AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this.paneList[Step.SKILL]);
            AppFacade.instance.sendNotification(NoticeConst.TASKTRACKING_SHOWGUIDE);
            (this.guideList[param1] as Array).shift();
         }
      }
      
      private function toPubGuide(param1:int, param2:int = 0) : void
      {
         if(this.guideList[param1] != undefined && this.guideList[Step.PUB][0] == 1 && param2 == 1)
         {
            AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this.paneList[Step.PUB]);
            AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.RIGHT,this.paneList[Step.PUB],ResourceManager.getInstance().getString("Globalization","GuideTips28"),[455,420]]);
            (this.guideList[param1] as Array).shift();
         }
         else if(this.guideList[param1] != undefined && this.guideList[Step.PUB][0] == 2 && param2 == 2)
         {
            AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this.paneList[Step.PUB]);
            AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.RIGHT,this.paneList[Step.PUB],ResourceManager.getInstance().getString("Globalization","GuideTips29"),[708,16]]);
            (this.guideList[param1] as Array).shift();
         }
         else if(this.guideList[param1] != undefined && this.guideList[Step.PUB][0] == 3 && param2 == 3)
         {
            AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this.paneList[Step.PUB]);
            AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.UP,this.paneList[Step.PUB],ResourceManager.getInstance().getString("Globalization","GuideTips30"),[216,177]]);
            (this.guideList[param1] as Array).shift();
         }
         else if(this.guideList[param1] != undefined && this.guideList[Step.PUB][0] == 4 && param2 == 4)
         {
            AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this.paneList[Step.PUB]);
            AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.RIGHT,this.paneList[Step.PUB],ResourceManager.getInstance().getString("Globalization","GuideTips31"),[455,420]]);
            (this.guideList[param1] as Array).shift();
         }
         else if(this.guideList[Step.PUB] != undefined && this.guideList[Step.PUB][0] == 5 && param2 == 5)
         {
            AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this.paneList[Step.PUB]);
            AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.LEFT,this.paneList[Step.PUB],ResourceManager.getInstance().getString("Globalization","GuideTips32"),[83,41]]);
            (this.guideList[param1] as Array).shift();
         }
         else if(this.guideList[Step.PUB] != undefined && this.guideList[Step.PUB][0] == 6 && param2 == 6)
         {
            AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this.paneList[Step.PUB]);
            AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.RIGHT,this.paneList[Step.PUB],ResourceManager.getInstance().getString("Globalization","GuideTips33"),[167,130]]);
            (this.guideList[param1] as Array).shift();
         }
         else if(this.guideList[Step.PUB] != undefined && this.guideList[Step.PUB][0] == 7 && param2 == 1)
         {
            AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this.paneList[Step.PUB]);
            AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.RIGHT,this.paneList[Step.PUB],ResourceManager.getInstance().getString("Globalization","GuideTips34"),[455,420]]);
            (this.guideList[param1] as Array).shift();
         }
         else if(this.guideList[Step.PUB] != undefined && this.guideList[Step.PUB][0] == 8 && param2 == 2)
         {
            AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this.paneList[Step.PUB]);
            AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.RIGHT,this.paneList[Step.PUB],ResourceManager.getInstance().getString("Globalization","GuideTips35"),[708,16]]);
            (this.guideList[param1] as Array).shift();
         }
         else if(this.guideList[Step.PUB] != undefined && this.guideList[Step.PUB][0] == 8 && param2 == 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this.paneList[Step.PUB]);
            AppFacade.instance.sendNotification(NoticeConst.TASKTRACKING_SHOWGUIDE);
            (this.guideList[param1] as Array).shift();
         }
         else if(this.guideList[Step.PUB] != undefined && this.guideList[Step.PUB][0] == 9 && param2 == 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this.paneList[Step.PUB]);
            AppFacade.instance.sendNotification(NoticeConst.TASKTRACKING_SHOWGUIDE);
            (this.guideList[param1] as Array).shift();
         }
      }
      
      public function nextStep(param1:int, param2:int = 0) : void
      {
         if(param1 == Step.PUB)
         {
            this.toPubGuide(param1,param2);
            return;
         }
         if(param1 == Step.SKILL)
         {
            this.toSkillGuide(param1,param2);
            return;
         }
         if(this.guideList[param1] != undefined && this.guideList[param1] != null)
         {
            (this.guideList[param1] as Array).shift();
            if((this.guideList[param1] as Array).length == 0)
            {
               this.guideList[param1] = null;
            }
         }
         switch(param1)
         {
            case Step.STRENGTHEN:
               AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this.paneList[Step.STRENGTHEN]);
               if(this.guideList[param1] != undefined && this.guideList[Step.STRENGTHEN][0] == 2)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.UP,this.paneList[Step.STRENGTHEN],ResourceManager.getInstance().getString("Globalization","GuideTips36"),[202,163]]);
               }
               else if(this.guideList[param1] != undefined && this.guideList[Step.STRENGTHEN][0] == 3)
               {
                  if(MainData.getInstance().strengthenData.is_max_probability == 0)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.RIGHT,this.paneList[Step.STRENGTHEN],ResourceManager.getInstance().getString("Globalization","GuideTips37"),[490,410]]);
                  }
                  else
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.RIGHT,this.paneList[Step.STRENGTHEN],ResourceManager.getInstance().getString("Globalization","GuideTips38"),[490,435]]);
                  }
               }
               else if(this.guideList[param1] != undefined && this.guideList[Step.STRENGTHEN][0] == 4)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.RIGHT,this.paneList[Step.STRENGTHEN],ResourceManager.getInstance().getString("Globalization","GuideTips39"),[611,10]]);
               }
               else if(this.guideList[param1] != undefined && this.guideList[Step.STRENGTHEN][0] == 5)
               {
                  AppFacade.instance.sendNotification(NoticeConst.TASKTRACKING_SHOWGUIDE);
               }
               break;
            case Step.FORMATION:
               AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this.paneList[Step.FORMATION]);
               if(this.guideList[param1] != undefined && this.guideList[Step.FORMATION][0] == 2)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.RIGHT,this.paneList[Step.FORMATION],ResourceManager.getInstance().getString("Globalization","GuideTips40"),[588,16]]);
               }
               else if(this.guideList[param1] != undefined && this.guideList[Step.FORMATION][0] == 3)
               {
                  AppFacade.instance.sendNotification(NoticeConst.TASKTRACKING_SHOWGUIDE);
               }
               break;
            case Step.SHIP:
               AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this.paneList[Step.SHIP]);
               if(this.guideList[param1] != undefined && this.guideList[Step.SHIP][0] == 2)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.RIGHT,this.paneList[Step.SHIP],ResourceManager.getInstance().getString("Globalization","GuideTips41"),[170,-60]]);
                  this.guideList[Step.CAPTAIN] = [1];
               }
               else if(this.guideList[param1] != undefined && this.guideList[Step.SHIP][0] == 4)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.RIGHT,this.paneList[Step.SHIP],ResourceManager.getInstance().getString("Globalization","GuideTips42"),[270,40]]);
                  this.guideList[Step.TRAINROOM] = [1];
               }
               else if(!(this.guideList[param1] != undefined && this.guideList[Step.SHIP][0] == 6))
               {
                  if(!(this.guideList[param1] != undefined && this.guideList[Step.SHIP][0] == 8))
                  {
                     if(this.guideList[param1] != undefined && this.guideList[Step.SHIP][0] == 11)
                     {
                     }
                  }
               }
               break;
            case Step.SAIL:
               if(this.guideList[param1] != undefined && this.guideList[Step.SAIL][0] == 2)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this.paneList[Step.SAIL]);
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.RIGHT,this.paneList[Step.SAIL],ResourceManager.getInstance().getString("Globalization","GuideTips44"),[546,13]]);
               }
               if(this.guideList[param1] != undefined && this.guideList[Step.SAIL][0] == 3)
               {
                  AppFacade.instance.sendNotification(NoticeConst.TASKTRACKING_SHOWGUIDE);
               }
               break;
            case Step.CAPTAIN:
               AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this.paneList[Step.CAPTAIN]);
               this.guideList[Step.CAPTAIN] = null;
               break;
            case Step.CHOOSETRAINTIME:
               if(this.guideList[param1] != undefined && this.guideList[Step.CHOOSETRAINTIME][0] == 2)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this.paneList[Step.CHOOSETRAINTIME]);
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.RIGHT,this.paneList[Step.HEROTRAIN],ResourceManager.getInstance().getString("Globalization","GuideTips45"),[649,16]]);
               }
               break;
            case Step.ARENA:
               if(this.guideList[param1] != undefined && this.guideList[Step.ARENA][0] == 2)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this.paneList[Step.ARENA]);
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.RIGHT,this.paneList[Step.ARENA],ResourceManager.getInstance().getString("Globalization","GuideTips46"),[Core.stgW - 74,34]]);
               }
               break;
            case Step.FRIEND:
               if(this.guideList[param1] != undefined && this.guideList[Step.FRIEND][0] == 2)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this.paneList[Step.FRIEND]);
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.RIGHT,this.paneList[Step.FRIEND],ResourceManager.getInstance().getString("Globalization","GuideTips47"),[716,15]]);
               }
               else if(this.guideList[param1] != undefined && this.guideList[Step.FRIEND][0] == 7)
               {
                  AppFacade.instance.sendNotification(NoticeConst.TASKTRACKING_SHOWGUIDE);
               }
               else if(this.guideList[param1] != undefined && this.guideList[Step.FRIEND][0] == 4)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this.paneList[Step.FRIEND]);
                  this.guideList[Step.FRIEND] = [5,6];
               }
               else if(this.guideList[param1] != undefined && this.guideList[Step.FRIEND][0] == 6)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this.paneList[Step.FRIEND]);
               }
               else if(this.guideList[Step.PETTRAIN] != undefined && this.guideList[Step.PETTRAIN][0] == 7)
               {
                  AppFacade.instance.sendNotification(NoticeConst.TASKTRACKING_SHOWGUIDE);
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this.paneList[Step.PETTRAIN]);
               }
               break;
            case Step.SHIP_BACKGROUND:
               if(this.guideList[Step.SHIP_BACKGROUND] != undefined && this.guideList[Step.SHIP_BACKGROUND][0] == 5)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.RIGHT,this.paneList[Step.SHIP_BACKGROUND],ResourceManager.getInstance().getString("Globalization","GuideTips48"),[Core.stgW - 200,40]]);
               }
               else if(this.guideList[Step.SHIP_BACKGROUND] != undefined && this.guideList[Step.SHIP_BACKGROUND][0] == 6)
               {
                  AppFacade.instance.sendNotification(NoticeConst.TASKTRACKING_SHOWGUIDE);
               }
               else if(this.guideList[Step.SHIP_BACKGROUND] != undefined && this.guideList[Step.SHIP_BACKGROUND][0] == 2)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this.paneList[Step.SHIP_BACKGROUND]);
               }
               break;
            case Step.HEROTRAIN:
               if(this.guideList[Step.HEROTRAIN] != undefined && this.guideList[Step.HEROTRAIN][0] == 3)
               {
                  AppFacade.instance.sendNotification(NoticeConst.TASKTRACKING_SHOWGUIDE);
               }
               break;
            case Step.STUDY:
               AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this.paneList[Step.STUDY]);
               if(this.guideList[Step.STUDY] != undefined && this.guideList[Step.STUDY][0] == 2)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.RIGHT,this.paneList[Step.STUDY],ResourceManager.getInstance().getString("Globalization","GuideTips49"),[607,15]]);
               }
               else if(this.guideList[Step.STUDY] != undefined && this.guideList[Step.STUDY][0] == 3)
               {
                  AppFacade.instance.sendNotification(NoticeConst.TASKTRACKING_SHOWGUIDE);
               }
               break;
            case Step.PORT:
               if(this.guideList[Step.PORT] != undefined && this.guideList[Step.PORT][0] == 2)
               {
                  AppFacade.instance.sendNotification(NoticeConst.TASKTRACKING_SHOWGUIDE);
               }
            case Step.TRANSFER:
               if(this.guideList[Step.TRANSFER] != undefined && this.guideList[Step.TRANSFER][0] == 2)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this.paneList[Step.TRANSFER]);
                  this.getRunningGuide(Step.FRIEND,this.paneList[Step.FRIEND]);
               }
               break;
            case Step.PETROOM:
               if(this.guideList[Step.PETROOM] != undefined && this.guideList[Step.PETROOM][0] == 2)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this.paneList[Step.PETROOM]);
               }
               break;
            case Step.PETTRAIN:
               AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this.paneList[Step.PETTRAIN]);
               if(this.guideList[Step.PETTRAIN] != undefined && this.guideList[Step.PETTRAIN][0] == 2)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.DOWN,this.paneList[Step.PETINFO],ResourceManager.getInstance().getString("Globalization","GuideTips50"),[53,380]]);
               }
               else if(this.guideList[Step.PETTRAIN] != undefined && this.guideList[Step.PETTRAIN][0] == 3)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_GIRLTIPS,11);
               }
               else if(this.guideList[Step.PETTRAIN] != undefined && this.guideList[Step.PETTRAIN][0] == 4)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.DOWN,this.paneList[Step.PETTRAIN],ResourceManager.getInstance().getString("Globalization","guidexunlian"),[Core.stgW / 2 - 140,Core.stgH - 90]]);
               }
               else if(this.guideList[Step.PETTRAIN] != undefined && this.guideList[Step.PETTRAIN][0] == 5)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_GIRLTIPS,12);
               }
               else if(this.guideList[Step.PETTRAIN] != undefined && this.guideList[Step.PETTRAIN][0] == 6)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.DOWN,this.paneList[Step.PETTRAIN],ResourceManager.getInstance().getString("Globalization","GuideTips53"),[Core.stgW / 2 - 199,Core.stgH - 90]]);
               }
               else if(this.guideList[Step.PETTRAIN] != undefined && this.guideList[Step.PETTRAIN][0] == 7)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.RIGHT,this.paneList[Step.PETTRAIN],ResourceManager.getInstance().getString("Globalization","GuideTips55"),[Core.stgW - 70,40]]);
               }
               else if(this.guideList[Step.PETTRAIN] != undefined && this.guideList[Step.PETTRAIN][0] == 8)
               {
                  AppFacade.instance.sendNotification(NoticeConst.TASKTRACKING_SHOWGUIDE);
               }
               break;
            case Step.RESOURCES:
               if(this.guideList[Step.RESOURCES] != undefined && this.guideList[Step.RESOURCES][0] == 2)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.RIGHT,this.paneList[Step.RESOURCES],ResourceManager.getInstance().getString("Globalization","GuideTips55"),[330,30]]);
               }
               break;
            case Step.EXPLORE:
               if(this.guideList[Step.EXPLORE] != undefined && this.guideList[Step.EXPLORE][0] == 2)
               {
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this.paneList[Step.EXPLORE]);
                  AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.UP,this.paneList[Step.EXPLORE],ResourceManager.getInstance().getString("Globalization","GuideTips46"),[Core.stgW - 35,70]]);
               }
               break;
            case Step.PETINFO:
               AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this.paneList[Step.PETINFO]);
         }
      }
      
      public function guideComplete(param1:int) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this.paneList[param1]);
      }
   }
}

class PrivateClass
{
   
   public function PrivateClass()
   {
      super();
   }
}
