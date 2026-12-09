package game.modules.world.utils
{
   import flash.utils.Dictionary;
   import game.data.MainData;
   import game.data.task.TaskInfo;
   import game.manager.XmlManager;
   import game.modules.world.model.PortType;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class WordMapUtil
   {
      
      public static var plunder_time:int;
      
      private static var resLimit:Array;
      
      private static var resLimitstrData:String = "0|1,50000|2";
      
      private static var dic:Dictionary = new Dictionary();
      
      public static var plunder_cd:Number = 0;
      
      public function WordMapUtil()
      {
         super();
      }
      
      private static function initResLimit() : void
      {
         var _loc1_:Array = null;
         var _loc2_:String = null;
         var _loc3_:Array = null;
         if(!resLimit)
         {
            resLimit = [];
            _loc1_ = resLimitstrData.split(",");
            for each(_loc2_ in _loc1_)
            {
               _loc3_ = _loc2_.split("|");
               resLimit.push(_loc3_);
            }
         }
      }
      
      public static function getMaxResDataForPrestige(param1:int) : Array
      {
         var _loc4_:Array = null;
         initResLimit();
         var _loc2_:Array = resLimit[resLimit.length - 1];
         var _loc3_:int = 0;
         while(_loc3_ < resLimit.length)
         {
            _loc4_ = resLimit[_loc3_];
            if(param1 < _loc4_[0])
            {
               _loc2_ = _loc4_;
               break;
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      public static function getIncomeGold(param1:String, param2:int) : int
      {
         var _loc3_:Number = Number(XmlManager.taojinXml.elements()[0].@goldAdditionValue);
         return getIncome(param1,param2) * (1 + _loc3_ / 10000);
      }
      
      public static function getIncome(param1:String, param2:int) : int
      {
         var _loc3_:XML = XmlManager.seaPortConf[param2];
         var _loc4_:int = int(_loc3_.@incomeMinLevel);
         var _loc5_:int = int(_loc3_.@incomeMaxLevel);
         var _loc6_:int = MainData.getInstance().groupData.roleModle.level;
         var _loc7_:int = Math.min(Math.max(_loc6_,_loc4_),_loc5_);
         var _loc8_:Number = 0.0025 * int(MainData.getInstance().guildData["resource_level"]);
         var _loc9_:int = int(String(param1).split(",")[0]);
         return _loc9_ * 4 * 60 * 60 * 0.0002 * _loc7_ * (1 + _loc8_);
      }
      
      public static function getTownItem(param1:int) : XML
      {
         return XmlManager.townConf[param1] as XML;
      }
      
      public static function getExitItem(param1:int) : XML
      {
         var id:int = param1;
         return XmlManager.exitConf.children().(@id == id)[0];
      }
      
      public static function getSeaPortItem(param1:int) : XML
      {
         return XmlManager.seaPortConf[param1] as XML;
      }
      
      public static function hasPlunder_count() : Boolean
      {
         var _loc1_:int = int(XmlManager.taojinXml.elements()[0].@dayPlunderCount);
         return plunder_time < _loc1_;
      }
      
      public static function checkOpenGoldTimeRange() : Boolean
      {
         var _loc1_:Number = TimeManager.getInstance().getTime();
         var _loc2_:XML = XmlManager.taojinXml.elements()[0];
         var _loc3_:String = _loc2_.@startTime;
         var _loc4_:String = _loc2_.@endTime;
         var _loc5_:Number = new Date(TimeManager.getInstance().getYear(),TimeManager.getInstance().getMonth(),TimeManager.getInstance().getDate(),_loc3_.substr(0,2),_loc3_.substr(2,2),_loc3_.substr(4,2),0).getTime();
         var _loc6_:Number = new Date(TimeManager.getInstance().getYear(),TimeManager.getInstance().getMonth(),TimeManager.getInstance().getDate(),_loc4_.substr(0,2),_loc4_.substr(2,2),_loc4_.substr(4,2),0).getTime();
         if(_loc5_ <= _loc1_ && _loc1_ <= _loc6_)
         {
            return true;
         }
         return false;
      }
      
      public static function getCanOpenGoldTime() : Number
      {
         var _loc1_:XML = XmlManager.taojinXml.elements()[0];
         var _loc2_:int = int(_loc1_.@openGoldTime);
         return Math.ceil(_loc2_ / 60);
      }
      
      public static function isCanOpenGold(param1:Number) : Boolean
      {
         var _loc2_:XML = XmlManager.taojinXml.elements()[0];
         return TimeManager.getInstance().getTime() / 1000 - param1 <= int(_loc2_.@openGoldTime);
      }
      
      public static function getTownForPort(param1:int) : XML
      {
         var _loc2_:XML = getSeaPortItem(param1);
         return getTownItem(_loc2_.@townId);
      }
      
      public static function getTownAllPort(param1:int) : Array
      {
         var _loc3_:XML = null;
         var _loc2_:Array = [];
         for each(_loc3_ in XmlManager.seaPortConf)
         {
            if(_loc3_.@townId == param1)
            {
               _loc2_.push(int(_loc3_.@portId));
            }
         }
         return _loc2_;
      }
      
      public static function getWordResItem(param1:int) : XML
      {
         return XmlManager.worldresConf[param1] as XML;
      }
      
      public static function isParentPort(param1:int) : Boolean
      {
         var _loc2_:XML = getSeaPortItem(param1);
         return _loc2_.@childPort != "";
      }
      
      public static function isChildPort(param1:int) : Object
      {
         var _loc4_:XML = null;
         var _loc5_:Array = null;
         var _loc2_:XML = getSeaPortItem(param1);
         var _loc3_:String = param1.toString();
         for each(_loc4_ in XmlManager.seaPortConf)
         {
            _loc5_ = _loc4_.@childPort.split(",");
            if(_loc5_.indexOf(_loc3_) != -1)
            {
               return int(_loc4_.@portId);
            }
         }
         return null;
      }
      
      public static function typeToCampName(param1:int) : String
      {
         var _loc2_:String = "";
         switch(param1)
         {
            case 1:
               _loc2_ = Globalization.xihai;
               break;
            case 2:
               _loc2_ = Globalization.nanhai;
               break;
            case 3:
               _loc2_ = Globalization.beihai;
               break;
            case 101:
               _loc2_ = Globalization.zhongli;
         }
         return _loc2_;
      }
      
      public static function campFlagId(param1:int) : int
      {
         var _loc2_:int = 0;
         switch(param1)
         {
            case 1:
               _loc2_ = 1;
               break;
            case 2:
               _loc2_ = 2;
               break;
            case 3:
               _loc2_ = 3;
         }
         return _loc2_;
      }
      
      public static function stateToStateName(param1:int) : String
      {
         return "个人状态";
      }
      
      public static function isRobPort(param1:int) : Boolean
      {
         return getSeaPortItem(param1).@type == PortType.Rob;
      }
      
      public static function isNeutralPort(param1:int) : Boolean
      {
         return getSeaPortItem(param1).@type == PortType.Neutral;
      }
      
      public static function isfinishForce(param1:int) : Boolean
      {
         return dic[param1];
      }
      
      public static function canMoveForTown(param1:int) : Boolean
      {
         var _loc4_:TaskInfo = null;
         var _loc2_:XML = getTownItem(param1);
         var _loc3_:Boolean = true;
         if(_loc2_.@moveTaskId != "")
         {
            _loc4_ = MainData.getInstance().taskData.getTaskInfo(int(_loc2_.@moveTaskId));
            if(!_loc4_)
            {
               return false;
            }
         }
         if(_loc2_.@moveLevel != "")
         {
            if(MainData.getInstance().groupData.roleModle.level < int(_loc2_.@moveLevel))
            {
               return false;
            }
         }
         return _loc3_;
      }
      
      public static function checkTownCanMove(param1:int) : Boolean
      {
         var _loc2_:XML = getTownItem(param1);
         var _loc3_:Boolean = true;
         if(_loc2_.@moveForceId != "")
         {
            if(!isfinishForce(_loc2_.@moveForceId))
            {
               return false;
            }
         }
         if(_loc2_.@moveLevel != "")
         {
            if(MainData.getInstance().groupData.roleModle.level < int(_loc2_.@moveLevel))
            {
               return false;
            }
         }
         return _loc3_;
      }
      
      public static function getAllForceList() : Array
      {
         var _loc2_:XML = null;
         var _loc3_:XML = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc1_:Array = [];
         for each(_loc2_ in XmlManager.townConf)
         {
            _loc4_ = int(_loc2_.@showForceId);
            if((Boolean(_loc4_)) && _loc1_.indexOf(_loc4_) == -1)
            {
               _loc1_.push(_loc4_);
            }
            _loc4_ = int(_loc2_.@moveForceId);
            if((Boolean(_loc4_)) && _loc1_.indexOf(_loc4_) == -1)
            {
               _loc1_.push(_loc4_);
            }
         }
         for each(_loc3_ in XmlManager.exitConf)
         {
            _loc5_ = int(_loc3_.@showForceId);
            if((Boolean(_loc5_)) && _loc1_.indexOf(_loc5_) == -1)
            {
               _loc1_.push(_loc5_);
            }
            _loc5_ = int(_loc3_.@moveForceId);
            if((Boolean(_loc5_)) && _loc1_.indexOf(_loc5_) == -1)
            {
               _loc1_.push(_loc5_);
            }
         }
         return _loc1_;
      }
      
      public static function initForceList(param1:Object) : void
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         dic = new Dictionary();
         for(_loc2_ in param1)
         {
            _loc3_ = int(param1[_loc2_]);
            if(_loc3_)
            {
               dic[int(_loc2_)] = true;
            }
         }
      }
      
      public static function isMoveTown(param1:int) : Boolean
      {
         if(!MainData.getInstance().userData.curSeaPort)
         {
            return false;
         }
         var _loc2_:int = int(getSeaPortItem(param1).@townId);
         var _loc3_:int = int(getSeaPortItem(MainData.getInstance().userData.curSeaPort).@townId);
         return _loc2_ == _loc3_;
      }
      
      public static function getDefaultPort(param1:int) : int
      {
         var _loc3_:int = 0;
         var _loc2_:XML = XmlManager.townConf[param1];
         switch(MainData.getInstance().userData.group_id)
         {
            case 1:
               _loc3_ = int(_loc2_.@movePort1);
               break;
            case 2:
               _loc3_ = int(_loc2_.@movePort2);
               break;
            case 3:
               _loc3_ = int(_loc2_.@movePort3);
               break;
            default:
               _loc3_ = int(_loc2_.@defaultMovePort);
         }
         if(!_loc3_)
         {
            _loc3_ = int(_loc2_.@defaultMovePort);
         }
         return _loc3_;
      }
      
      public static function getAttackColor(param1:Number) : int
      {
         if(0 <= param1 && param1 <= 40)
         {
            return 15724527;
         }
         if(41 <= param1 && param1 <= 70)
         {
            return 16777215;
         }
         if(71 <= param1 && param1 <= 120)
         {
            return 2481701;
         }
         if(121 <= param1 && param1 <= 150)
         {
            return 3336703;
         }
         if(151 <= param1 && param1 <= 200)
         {
            return 16773938;
         }
         if(201 <= param1 && param1 <= 250)
         {
            return 16668795;
         }
         if(param1 >= 251)
         {
            return 13703679;
         }
         return 0;
      }
      
      public static function isMovedLocked() : Boolean
      {
         return MainData.getInstance().userData.moveCdTimes - TimeManager.getInstance().getTime() / 1000 > 0;
      }
   }
}

