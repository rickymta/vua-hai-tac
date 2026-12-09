package challenge.xmlParser
{
   import game.Environment;
   import game.manager.XmlManager;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.time.ITimeManager;
   import util.time.TimeManager;
   
   public class ChallengeXMLManager
   {
      
      private static var _instance:ChallengeXMLManager;
      
      private var protoData:XML;
      
      public function ChallengeXMLManager()
      {
         super();
         this.protoData = XmlManager.getXml("leitaisai");
      }
      
      public static function get instance() : ChallengeXMLManager
      {
         _instance = _instance || new ChallengeXMLManager();
         return _instance;
      }
      
      public function getPrizeIDByState(param1:int) : int
      {
         return String(this.protoData.children()[0].@prizeID).split(",")[param1];
      }
      
      public function getJoinCostBellyByLV(param1:int) : int
      {
         return int(this.protoData.children()[0].@joinCostBelly) * param1;
      }
      
      public function getCheerCostBelly(param1:int) : int
      {
         return int(this.protoData.children()[0].@cheerCostBelly) * param1;
      }
      
      public function getClearCDCostGoldByTime(param1:Number) : int
      {
         return Math.ceil(param1 / 1000 / 10) * int(this.protoData.children()[0].@clearCDCostGold);
      }
      
      public function getGameEndTime() : Number
      {
         var _loc1_:Number = this.getGameStartTime();
         var _loc2_:* = 5;
         while(_loc2_ > -1)
         {
            _loc1_ += this.getLastTimeByState(_loc2_);
            _loc2_--;
         }
         return _loc1_;
      }
      
      public function getLastTimeByState(param1:int) : Number
      {
         return String(this.protoData.children()[0].@lastTimeArr).split(",")[param1] * 1000;
      }
      
      public function getGameStartTime() : Number
      {
         var _loc1_:ITimeManager = TimeManager.getInstance();
         var _loc2_:String = String(this.protoData.children()[0].@startTime);
         var _loc3_:Array = [];
         _loc3_[0] = _loc2_.substr(0,2);
         _loc3_[1] = _loc2_.substr(2,2);
         _loc3_[2] = _loc2_.substr(4,2);
         var _loc4_:Date = new Date(_loc1_.getYear(),_loc1_.getMonth(),_loc1_.getDate(),int(_loc3_[0]),int(_loc3_[1]),int(_loc3_[2]),0);
         return _loc4_.time + Environment.offsetTime;
      }
      
      public function getChallengeCD() : Number
      {
         return int(this.protoData.children()[0].@cdTime) * 1000;
      }
      
      public function getInfoLen() : int
      {
         return int(this.protoData.children()[0].@infoLen);
      }
      
      public function getPrizeInfoByState(param1:int) : String
      {
         var _loc2_:Array = String(this.protoData.children()[0].@prizeID).split(",");
         var _loc3_:Array = String(this.protoData.children()[0].@prizePoint).split(",");
         var _loc4_:String = this.getPrizeInfo(_loc2_[param1]);
         _loc4_ = _loc4_.replace(/<br\/>/g,"      ");
         _loc4_ = _loc4_ + StringUtil.substitute(Globalization.getString("challenge.28"),_loc3_[param1]);
         return _loc4_ + "\n";
      }
      
      public function getCheerPrizeInfo() : String
      {
         var _loc1_:int = int(this.protoData.children()[0].@cheerPrizeID);
         var _loc2_:String = this.getPrizeInfo(_loc1_);
         _loc2_ = _loc2_.replace(/<br\/>/g,"      ");
         return _loc2_ + "\n";
      }
      
      public function getCheerLuckyPrizeInfo() : String
      {
         var _loc1_:int = int(this.protoData.children()[0].@cheerLuckyPrizeID);
         var _loc2_:String = this.getPrizeInfo(_loc1_);
         _loc2_ = _loc2_.replace(/<br\/>/g,"\n");
         return _loc2_ + StringUtil.substitute(Globalization.getString("challenge.28"),int(this.protoData.children()[0].@cheerLuckyPoint));
      }
      
      public function getLuckyPrizeItem(param1:int) : Array
      {
         var prizeList:XMLList;
         var prizeID:int = 0;
         var prize:XML = null;
         var items:Array = null;
         var type:int = param1;
         if(type == 1)
         {
            prizeID = int(this.protoData.children()[0].@cheerLuckyPrizeID);
         }
         else
         {
            prizeID = int(this.protoData.children()[0].@finalPrizeID);
         }
         prize = XmlManager.getXml("leitai_jiangli");
         prizeList = prize.children().(@ID == prizeID);
         if(String(prizeList.@reward_items) != "")
         {
            items = String(prizeList.@reward_items).split(",");
            return items;
         }
         return null;
      }
      
      public function getFinalLuckyPrizeInfo() : String
      {
         var _loc1_:int = int(this.protoData.children()[0].@finalPrizeID);
         var _loc2_:String = this.getPrizeInfo(_loc1_);
         _loc2_ = _loc2_.replace(/<br\/>/g,"\n");
         _loc2_ += StringUtil.substitute(Globalization.getString("challenge.28"),int(this.protoData.children()[0].@finalPrizePoint));
         return _loc2_ + "\n";
      }
      
      private function getPrizeInfo(param1:int) : String
      {
         var prize:XML = null;
         var prizeList:XMLList = null;
         var prizeInfo:String = null;
         var prizeID:int = param1;
         prize = XmlManager.getXml("leitai_jiangli");
         prizeList = prize.children().(@ID == prizeID);
         prizeInfo = "";
         if(int(prizeList.@reward_belly) != 0)
         {
            prizeInfo += StringUtil.substitute(Globalization.getString("Gl.132"),int(prizeList.@reward_belly)) + "*" + Globalization.dengji + "<br/>";
         }
         if(int(prizeList.@reward_gold) != 0)
         {
            prizeInfo += "<font color=\'#fff600\'>" + StringUtil.substitute(Globalization.getString("Gl.135"),int(prizeList.@reward_gold)) + "</font><br/>";
         }
         if(int(prizeList.@reward_experience) != 0)
         {
            prizeInfo += StringUtil.substitute(Globalization.getString("Gl.134"),int(prizeList.@reward_experience)) + "<br/>";
         }
         if(int(prizeList.@reward_prestige) != 0)
         {
            prizeInfo += StringUtil.substitute(Globalization.getString("Gl.133"),int(prizeList.@reward_prestige)) + "<br/>";
         }
         if(int(prizeList.@reward_soul) != 0)
         {
            prizeInfo += StringUtil.substitute(Globalization.getString("challenge.26"),int(prizeList.@reward_soul)) + "<br/>";
         }
         if(int(prizeList.@reward_execution) != 0)
         {
            prizeInfo += StringUtil.substitute(Globalization.getString("challenge.27"),int(prizeList.@reward_execution)) + "<br/>";
         }
         return prizeInfo;
      }
   }
}

