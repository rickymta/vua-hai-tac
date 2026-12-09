package captain.mvc.proxy
{
   import flash.utils.Dictionary;
   import game.Environment;
   import game.data.MainData;
   import game.manager.XmlManager;
   import game.rooms.RoomManager;
   import game.rooms.RoomsLib;
   import game.rooms.framework.rooms.CaptainRoom;
   import game.rooms.framework.rooms.Room;
   import game.rooms.framework.templates.Template_CaptainRoom;
   import game.rooms.framework.templates.Template_SailorRoom;
   import game.rooms.framework.templates.Template_TradeRoom;
   import game.xmlParsers.user.VIPManager;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class CaptainProxy extends Proxy
   {
      
      public static const NAME:String = "captain.mvc.proxy.CaptainProxy";
      
      public function CaptainProxy(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
      }
      
      public function getFatugie() : int
      {
         return MainData.getInstance().captainData.fatigue;
      }
      
      public function getRoomLvByRoomClassID(param1:int) : int
      {
         var _loc2_:Room = MainData.getInstance().shipData.getRoomByRoomClass(param1);
         if(_loc2_)
         {
            return _loc2_.level;
         }
         return 0;
      }
      
      public function getSailorLevel() : int
      {
         var _loc3_:Room = null;
         var _loc1_:Array = MainData.getInstance().shipData.getSailors();
         var _loc2_:int = 0;
         for each(_loc3_ in _loc1_)
         {
            if(_loc3_)
            {
               _loc2_ += _loc3_.level;
            }
         }
         return _loc2_;
      }
      
      public function getSailgetBelly() : Number
      {
         var _loc11_:XML = null;
         var _loc1_:CaptainRoom = MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.CAPTAIN_ROOM) as CaptainRoom;
         var _loc2_:Template_SailorRoom = RoomManager.instance.getRoomTemplate(RoomsLib.SAILOR_ROOM) as Template_SailorRoom;
         var _loc3_:Template_TradeRoom = RoomManager.instance.getRoomTemplate(RoomsLib.TRADE_ROOM) as Template_TradeRoom;
         var _loc4_:Room = MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.TRADE_ROOM);
         var _loc5_:int = _loc4_ ? int(_loc4_.level) : 0;
         var _loc6_:int = int(MainData.getInstance().userData.curSeaPort);
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = int(Environment.PORT_RATE_MAX_DEFAULT);
         if(_loc6_ != 0)
         {
            _loc11_ = XmlManager.seaPortConf[_loc6_];
            if(int(_loc11_.@attr) == 1)
            {
               _loc8_ = int(_loc11_.@num);
            }
            else if(int(_loc11_.@attr) == 2)
            {
               _loc7_ = int(_loc11_.@num);
            }
            _loc9_ = int(_loc11_.@outOdds);
         }
         return int(Math.floor((_loc1_.level * _loc1_.getSailBaseBelly() + _loc2_.sail_baseBelly * this.getSailorLevel() + _loc7_) * _loc9_ / 10000 * (1 + _loc3_.sail_rateBelly / 10000 * _loc5_ + _loc8_)));
      }
      
      public function getSailNeedGold() : int
      {
         var _loc4_:int = 0;
         var _loc1_:CaptainRoom = MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.CAPTAIN_ROOM) as CaptainRoom;
         var _loc2_:Template_CaptainRoom = _loc1_.templete as Template_CaptainRoom;
         var _loc3_:int = int(MainData.getInstance().captainData.gold_sail_times);
         if(_loc3_ < 10)
         {
            _loc4_ = _loc2_.basegold_num + _loc2_.growgold_num * _loc3_;
         }
         else if(_loc3_ < 30)
         {
            _loc4_ = 10;
         }
         else if(_loc3_ < 50)
         {
            _loc4_ = 25;
         }
         else if(_loc3_ < 100)
         {
            _loc4_ = 50;
         }
         else
         {
            _loc4_ = 100;
         }
         return _loc4_;
      }
      
      public function getGoldSailNum() : int
      {
         var _loc1_:int = int(VIPManager.instance.getVIPDataByVIP(MainData.getInstance().userData.vip).getGoldSailMaxNum());
         return int(_loc1_ - MainData.getInstance().captainData.gold_sail_times);
      }
      
      public function getSailNum() : int
      {
         return MainData.getInstance().captainData.sail_times;
      }
      
      public function getMaxSailNum() : int
      {
         return Template_CaptainRoom(RoomManager.instance.getRoomTemplate(RoomsLib.CAPTAIN_ROOM)).maxSailnum;
      }
      
      public function getReturnSailTime() : int
      {
         return MainData.getInstance().captainData.cd_time;
      }
      
      public function sailGetValue(param1:Object, param2:Boolean = false) : String
      {
         var _loc4_:Object = null;
         var _loc3_:String = "<font color=\'#ffffff\'>" + Globalization.getString("sail.36") + "</font>";
         if(param1.q_id)
         {
            _loc4_ = {"question_ids":param1.q_id};
            MainData.getInstance().captainData.va_sail_info = _loc4_;
            MainData.getInstance().captainData.changed_question = [MainData.getInstance().captainData.question_ids.length];
         }
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num + param1.gold;
         MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + param1.belly;
         param2 || (MainData.getInstance().captainData.cd_time = param1.cd_time);
         _loc3_ += param1.belly > 0 ? StringUtil.substitute(Globalization.getString("sail.37") + ",",param1.belly) : "";
         _loc3_ += param1.gold > 0 ? StringUtil.substitute(Globalization.getString("sail.38") + ",",param1.gold) : "";
         _loc3_ += param1.guildBelly ? StringUtil.substitute(Globalization.getString("sail.71") + ",",param1.guildBelly) : "";
         return _loc3_.replace(/,$/,"");
      }
      
      public function goldSailCostGold() : void
      {
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - this.getSailNeedGold();
         MainData.getInstance().captainData.gold_sail_times = MainData.getInstance().captainData.gold_sail_times + 1;
      }
      
      public function sailCostSailTimes() : void
      {
         --MainData.getInstance().captainData.sail_times;
      }
      
      public function getQuestionIDByIndex(param1:int) : int
      {
         var _loc2_:int = int(MainData.getInstance().captainData.keyValues[param1]);
         return MainData.getInstance().captainData.question_ids[_loc2_];
      }
      
      public function getQuestionsLen() : int
      {
         return MainData.getInstance().captainData.keyValues.length;
      }
      
      public function getAllQuestions() : Dictionary
      {
         return MainData.getInstance().captainData.question_ids;
      }
   }
}

