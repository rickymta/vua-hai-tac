package game.modules.task.model
{
   import flash.text.StyleSheet;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.task.TaskInfo;
   import game.data.task.enum.TaskState;
   import game.data.task.enum.TaskTargetType;
   import game.manager.GlobalDataManager;
   import game.manager.XmlManager;
   import game.modules.task.autoway.MapLine;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import util.Globalization;
   
   public class TaskTools
   {
      
      private static var colorDic:Object;
      
      private static var linksStyle:StyleSheet;
      
      public static const tipsS:String = "$$$";
      
      public function TaskTools()
      {
         super();
      }
      
      public static function getLinkStyle() : StyleSheet
      {
         if(!linksStyle)
         {
            linksStyle = new StyleSheet();
            linksStyle.parseCSS("a {color: #44ff55;text-decoration:underline;} a:active {color: #FF663C}");
         }
         return linksStyle;
      }
      
      private static function getTaskXml(param1:int) : XML
      {
         return XmlManager.taskConf[param1] as XML;
      }
      
      public static function getRewardBeiLi(param1:int) : int
      {
         var _loc2_:XML = getTaskXml(param1);
         var _loc3_:int = int(getTaskXml(param1).@reward_beili);
         if(reward_isRandom(_loc2_))
         {
            _loc3_ *= MainData.getInstance().groupData.roleModle.level;
         }
         return _loc3_;
      }
      
      public static function reward_isRandom(param1:XML) : Boolean
      {
         return param1.@reward_fangshi == "2";
      }
      
      public static function getRewardHuoban(param1:int) : int
      {
         return int(getTaskXml(param1).@reward_yingxiong);
      }
      
      public static function getRewardYueLi(param1:int) : int
      {
         var _loc2_:int = int(getTaskXml(param1).@reward_yueli);
         if(reward_isRandom(getTaskXml(param1)))
         {
            _loc2_ *= MainData.getInstance().groupData.roleModle.level;
         }
         return _loc2_;
      }
      
      public static function getRewardWeiWang(param1:int) : int
      {
         var _loc2_:int = int(getTaskXml(param1).@reward_weiwang);
         if(reward_isRandom(getTaskXml(param1)))
         {
            _loc2_ *= MainData.getInstance().groupData.roleModle.level;
         }
         return _loc2_;
      }
      
      public static function getRewardChengHao(param1:int) : int
      {
         return int(getTaskXml(param1).@reward_chengwei);
      }
      
      public static function getRewardShiwu(param1:int) : int
      {
         var _loc2_:int = int(getTaskXml(param1).@reward_shiwu);
         if(reward_isRandom(getTaskXml(param1)))
         {
            _loc2_ *= MainData.getInstance().groupData.roleModle.level;
         }
         return _loc2_;
      }
      
      public static function getRewardJingYan(param1:int) : int
      {
         var _loc2_:int = int(getTaskXml(param1).@reward_jingyan);
         if(reward_isRandom(getTaskXml(param1)))
         {
            _loc2_ *= MainData.getInstance().groupData.roleModle.level;
         }
         return _loc2_;
      }
      
      public static function getRewardWupinList(param1:int) : Array
      {
         var _loc5_:String = null;
         var _loc6_:Slot = null;
         var _loc7_:SlotTemplete = null;
         var _loc8_:Array = null;
         var _loc2_:Array = [];
         var _loc3_:Array = getTaskXml(param1).@reward_wupin.split("|");
         if(_loc3_.length < 3)
         {
            _loc3_.length = 3;
         }
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc5_ = _loc3_[_loc4_];
            _loc6_ = new Slot();
            if(_loc5_)
            {
               _loc7_ = new SlotTemplete();
               _loc8_ = _loc5_.split("#");
               _loc7_.tempID = _loc8_[0];
               _loc7_.num = _loc8_[1] ? int(_loc8_[1]) : 1;
               _loc6_.setItem(_loc7_,false,false,false,false);
            }
            _loc6_.isShowGlowEffect = false;
            _loc2_.push(_loc6_);
            _loc4_++;
         }
         return _loc2_;
      }
      
      public static function getTaskNameColor(param1:int) : String
      {
         if(XmlManager.taskConf[param1].@mainType == TaskMainType.line_Main)
         {
            return "ffd700";
         }
         return "00a8ff";
      }
      
      public static function getStateNameHtml(param1:int) : String
      {
         var _loc2_:String = "";
         switch(param1)
         {
            case TaskState.t_canAccept:
               _loc2_ = "<font color=\'\'>[" + Globalization.kejieshou + "]</font>";
               break;
            case TaskState.t_Complete:
               break;
            case TaskState.t_Execute:
               _loc2_ = "<font color=\'\'>[" + Globalization.yijieshou + "]</font>";
               break;
            case TaskState.t_Finish:
               _loc2_ = "<font color=\'\'>[" + Globalization.kewancheng + "]</font>";
               break;
            case TaskState.t_Lost:
               break;
            case TaskState.t_NoAccept:
               _loc2_ = "<font color=\'\'>[" + Globalization.bukejie + "]</font>";
         }
         return _loc2_;
      }
      
      public static function convertNumber(param1:String) : String
      {
         return param1;
      }
      
      public static function getSpaceByLen(param1:Number) : String
      {
         if(param1 < 1)
         {
            return "";
         }
         param1 = (param1 / 5.5 + 0.5 >> 0) + 1;
         return new Array(param1).join(" ");
      }
      
      public static function transStr(param1:String) : String
      {
         var _loc3_:String = null;
         var _loc4_:String = null;
         var _loc5_:Array = null;
         param1 = param1.replace(/\[C\]0x/g,"<font color=\'#");
         param1 = param1.replace(/\[\/C\]/g,"\'/>");
         param1 = param1.replace(/\[BR\]/g,"<br/>");
         param1 = param1.replace("[HERO]",GlobalDataManager.instance.heroInfo.name);
         var _loc2_:Array = param1.match(/\{.+?\}/g);
         for each(_loc3_ in _loc2_)
         {
            _loc4_ = _loc3_.replace(/\{|\}/g,"");
            _loc5_ = _loc4_.split("●");
            _loc4_ = "<a href=\'event:" + _loc5_[0] + "\'>" + _loc5_[1] + "</a>";
            param1 = param1.replace(_loc3_,_loc4_);
         }
         return param1;
      }
      
      public static function inTown() : Boolean
      {
         if(GameScene.getCurrentScene() == GameScene.TOWN || GameScene.getCurrentScene() == GameScene.CLUB || GameScene.getCurrentScene() == GameScene.WORLDBOSS)
         {
            return true;
         }
         return false;
      }
      
      public static function isHangUp() : Boolean
      {
         if(PopUpCenter.containsWin(ModuleName.COPY_HOOKON_ATTACK))
         {
            if(MapLine.instance.isRun)
            {
               AppFacade.instance.sendNotification(NoticeConst.AUTOWAY_CLEAR);
            }
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.fubenguajitishi});
            return true;
         }
         if(TeamTools.isMopup())
         {
            return true;
         }
         return false;
      }
      
      public static function copyArmyTask(param1:int) : Array
      {
         var task:TaskInfo = null;
         var config:XML = null;
         var armyID:int = 0;
         var armyXml:XML = null;
         var taskCopyID:int = 0;
         var copyID:int = param1;
         var data:Array = [];
         for each(task in MainData.getInstance().taskData.list)
         {
            if(task.taskState == TaskState.t_Execute)
            {
               config = XmlManager.taskConf[task.taskId];
               if(int(config.@mainType) == 5 && int(config.@taskType) == 1)
               {
                  armyID = int(config.@key);
                  armyXml = XmlManager.armyConf.army.(@id == armyID)[0];
                  if(armyXml)
                  {
                     taskCopyID = int(armyXml.@copyID);
                     if(copyID == taskCopyID)
                     {
                        data[data.length] = {
                           "armyId":armyID,
                           "surplusCount":int(config.@count) - curCountArr(task)[0]
                        };
                     }
                  }
               }
            }
         }
         return data;
      }
      
      public static function curCountArr(param1:TaskInfo) : Array
      {
         var _loc2_:XML = XmlManager.taskConf[param1.taskId] as XML;
         var _loc3_:Array = [];
         switch(int(_loc2_.@taskType))
         {
            case TaskTargetType.m_kill:
               _loc3_ = getcurCountArr(String(_loc2_.@key),"value",param1.moreData);
               break;
            case TaskTargetType.m_killForGoods:
               _loc3_ = getcurCountArr(String(_loc2_.@value1),"value",param1.moreData);
               break;
            case TaskTargetType.m_killForce:
               _loc3_ = getcurCountArr(String(_loc2_.@key),"value",param1.moreData);
               break;
            case TaskTargetType.m_opearte:
               _loc3_ = getcurCountArr(String(_loc2_.@key),"value",param1.moreData);
               break;
            case TaskTargetType.m_building:
               _loc3_ = getcurCountArr(String(_loc2_.@key),"value",param1.moreData);
               break;
            case TaskTargetType.m_attr:
               _loc3_ = getcurCountArr(String(_loc2_.@key),"value",param1.moreData);
         }
         return _loc3_;
      }
      
      private static function getcurCountArr(param1:String, param2:String, param3:Object) : Array
      {
         var _loc7_:String = null;
         var _loc4_:Array = [];
         var _loc5_:Array = param1.split("|");
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_.length)
         {
            _loc7_ = TaskTools.convertNumber(_loc5_[_loc6_]);
            if(param3[_loc7_])
            {
               _loc4_.push(param3[_loc7_][param2]);
            }
            _loc6_++;
         }
         return _loc4_;
      }
   }
}

