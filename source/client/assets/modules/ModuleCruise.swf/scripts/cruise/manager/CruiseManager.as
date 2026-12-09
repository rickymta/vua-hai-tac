package cruise.manager
{
   import cruise.view.mc.CruiseTipsInfo;
   import flash.geom.Point;
   import game.data.MainData;
   import game.manager.XmlManager;
   import game.modules.CommonProxy;
   import game.mvc.AppFacade;
   import game.xmlParsers.user.VIPData;
   import game.xmlParsers.user.VIPManager;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class CruiseManager
   {
      
      public static var islandInfoMc:CruiseTipsInfo = new CruiseTipsInfo();
      
      public static const THROW_EVENT:String = "cruise.manager.ThrowEvent";
      
      public static const BOAT_MOVE_COMPLETE:String = "cruise.manager.BoatMoveComplete";
      
      public static const POINTER_MOVE_COMPLETE:String = "cruise.manager.PointerMoveComplete";
      
      public static const DICE_PLAY_COMPLETE:String = "cruise.manager.DicePlayComplete";
      
      public static const SELECT_POINT:String = "cruise.manager.SelectPoint";
      
      public static const SELECT_DIRECTION:String = "cruise.manager.SelectDirection";
      
      public static const CHOOSE_DIRECTION_CONFIG:String = "cruiseChooseDirection";
      
      public static const CHOOSE_EFFECT_CONFIG:String = "cruiseChooseEffect";
      
      public static const IS_SEL_SAVE:String = "cruise.manager.isSelSave";
      
      public function CruiseManager()
      {
         super();
      }
      
      public static function getFreeTimes() : int
      {
         var _loc1_:XML = XmlManager.getXml("cruise").children()[0];
         return int(_loc1_.@free);
      }
      
      public static function getGoldTotalTimes() : int
      {
         var _loc1_:int = int(MainData.getInstance().userData.vip);
         var _loc2_:VIPData = VIPManager.instance.getVIPDataByVIP(_loc1_);
         return _loc2_.getCruiseTimes();
      }
      
      public static function getCostGoldByTimes(param1:int) : int
      {
         var _loc2_:XML = XmlManager.getXml("cruise").children()[0];
         var _loc3_:Array = String(_loc2_.@costGold).split(",");
         return int(_loc3_[param1]);
      }
      
      public static function getChoosePointGold() : int
      {
         var _loc1_:XML = XmlManager.getXml("cruise").children()[0];
         return int(_loc1_.@numberGold);
      }
      
      public static function getChooseDirectionGold(param1:int) : int
      {
         var xml:XML = null;
         var nodeId:int = param1;
         xml = XmlManager.getXml("cruiseMap").children().(@id == nodeId)[0];
         return xml ? int(xml.@choseGold) : 0;
      }
      
      public static function getNodeInfoById(param1:int) : Object
      {
         var nodeXML:XML = null;
         var obj:Object = null;
         var nodeId:int = param1;
         nodeXML = XmlManager.getXml("cruiseMap").children().(@id == nodeId)[0];
         obj = {
            "imgUrl":nodeXML.@down,
            "islandName":nodeXML.@name,
            "islandDesc":nodeXML.@desc,
            "reward":nodeXML.@reward
         };
         return obj;
      }
      
      public static function getNodePointById(param1:int) : Point
      {
         var mapXML:XML = null;
         var arr:Array = null;
         var nodeId:int = param1;
         mapXML = XmlManager.getXml("cruiseMap").children().(@id == nodeId)[0];
         if(!mapXML)
         {
            return null;
         }
         arr = String(mapXML.@islandPoint).split(",");
         return new Point(arr[0],arr[1]);
      }
      
      public static function getRewardNameById(param1:int) : String
      {
         switch(param1)
         {
            case 1:
               return "reward_belly_single";
            case 2:
               return "reward_experience_single";
            case 3:
               return "reward_gold";
            case 4:
               return "reward_execution";
            case 5:
            case 20:
               return "reward_items";
            case 6:
               return "reward_belly";
            case 7:
               return "reward_experience";
            case 8:
               return "reward_prestige";
            case 21:
               return "reward_energy";
            case 22:
               return "reward_element";
            case 23:
               return "reward_sign";
            case 24:
               return "reward_recover";
            default:
               return "";
         }
      }
      
      public static function getQuestionDataById(param1:int) : QuestionData
      {
         var xml:XML = null;
         var qData:QuestionData = null;
         var i:int = 0;
         var id:int = param1;
         xml = XmlManager.getXml("cruiseAnswer").children().(@id == id)[0];
         if(!xml)
         {
            return null;
         }
         qData = new QuestionData();
         qData.topicId = id;
         qData.topicName = xml.@name;
         qData.topicContent = xml.@content;
         i = 1;
         while(i <= 3)
         {
            qData.question.push(xml.attribute("question" + i + "Content"));
            i++;
         }
         return qData;
      }
      
      public static function getFortuitousXML(param1:int, param2:int) : XML
      {
         var type:int = param1;
         var id:int = param2;
         switch(type)
         {
            case 1:
               return XmlManager.getXml("cruiseAnswer").children().(@id == id)[0];
            default:
               return null;
         }
      }
      
      public static function addRewardByType(param1:int, param2:Number) : String
      {
         var _loc3_:String = "";
         switch(param1)
         {
            case 1:
            case 6:
               MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + param2;
               _loc3_ = StringUtil.substitute(Globalization.getString("sign.5"),param2) + "\n";
               break;
            case 2:
            case 7:
               MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num + param2;
               _loc3_ = StringUtil.substitute(Globalization.getString("sign.6"),param2) + "\n";
               break;
            case 3:
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num + param2;
               _loc3_ = StringUtil.substitute(Globalization.getString("sign.7"),param2) + "\n";
               break;
            case 4:
               MainData.getInstance().userData.cur_execution = MainData.getInstance().userData.cur_execution + param2;
               _loc3_ = StringUtil.substitute(Globalization.getString("sign.8"),param2) + "\n";
               break;
            case 8:
               MainData.getInstance().userData.prestige_num = MainData.getInstance().userData.prestige_num + param2;
               _loc3_ = StringUtil.substitute(Globalization.getString("sign.11"),param2) + "\n";
               break;
            case 21:
               _loc3_ = StringUtil.substitute(Globalization.getString("sign.27"),param2) + "\n";
               break;
            case 22:
               _loc3_ = StringUtil.substitute(Globalization.getString("sign.26"),param2) + "\n";
               break;
            case 23:
               _loc3_ = StringUtil.substitute(Globalization.getString("sign.28"),param2) + "\n";
               break;
            case 24:
               _loc3_ = StringUtil.substitute(Globalization.getString("sign.29"),param2) + "\n";
         }
         return _loc3_;
      }
      
      public static function getDirection(param1:Point, param2:Point) : Number
      {
         var _loc3_:Number = param2.x - param1.x;
         var _loc4_:Number = param2.y - param1.y;
         if(Math.abs(_loc3_) > Math.abs(_loc4_))
         {
            return _loc3_ > 0 ? 90 : 270;
         }
         return _loc4_ > 0 ? 180 : 0;
      }
      
      public static function getMoveTime(param1:Point, param2:Point) : Number
      {
         var _loc3_:int = int(Point.distance(param1,param2));
         return _loc3_ * 0.007;
      }
      
      public static function getIslandImgSize(param1:int) : Array
      {
         switch(param1)
         {
            case 1:
               return [122,-43];
            case 2:
               return [124,-43];
            case 3:
               return [114,-45];
            case 4:
               return [135,-45];
            case 5:
               return [123,-45];
            case 6:
               return [122,-50];
            case 7:
               return [112,-40];
            case 8:
               return [109,-90];
            case 9:
               return [117,-42];
            case 10:
               return [113,-77];
            case 11:
               return [118,-57];
            case 12:
               return [114,-72];
            case 13:
               return [105,-76];
            case 14:
               return [112,-66];
            case 15:
               return [119,-66];
            case 16:
               return [120,-78];
            case 17:
               return [111,-50];
            default:
               return null;
         }
      }
      
      public static function getNextNodes(param1:int) : Array
      {
         var nodeXML:XML = null;
         var nodeId:int = param1;
         nodeXML = XmlManager.getXml("cruiseMap").children().(@id == nodeId)[0];
         return String(nodeXML.@nextId).split("|");
      }
      
      public static function ramifyIsland() : Array
      {
         var _loc3_:XML = null;
         var _loc4_:Array = null;
         var _loc1_:Array = [];
         var _loc2_:XML = XmlManager.getXml("cruiseMap");
         for each(_loc3_ in _loc2_.children())
         {
            _loc4_ = String(_loc3_.@nextId).split("|");
            if(_loc4_.length > 1)
            {
               _loc1_.push(int(_loc3_.@id));
            }
         }
         return _loc1_;
      }
      
      public static function get isOpenCruiseEffect() : Boolean
      {
         var _loc1_:CommonProxy = AppFacade.instance.retrieveProxy(CommonProxy.NAME) as CommonProxy;
         var _loc2_:Object = _loc1_.userConfigDic[CruiseManager.CHOOSE_EFFECT_CONFIG];
         return _loc2_ != null ? Boolean(_loc2_) : true;
      }
   }
}

