package cardLucky.manager
{
   import game.data.MainData;
   import game.manager.XmlManager;
   import game.xmlParsers.activity.ActivityManager;
   import game.xmlParsers.user.VIPData;
   import game.xmlParsers.user.VIPManager;
   import util.Globalization;
   import util.StringToDate;
   import util.time.TimeManager;
   
   public class CardLuckyManager
   {
      
      public static const BETTING_STATE:String = "cardLucky.manager.BettingTime";
      
      public static const BET_END_STATE:String = "cardLucky.manager.BetEnd";
      
      public static const OPEN_PRIZE_STATE:String = "cardLucky.manager.OpenPrize";
      
      public static const OVER_STATE:String = "cardLucky.manager.Over";
      
      public static const ASSEM_INDEX:Array = [1,2,3];
      
      public static const NEXT_OPEN:String = "NextOpenCardLucky";
      
      public function CardLuckyManager()
      {
         super();
      }
      
      public static function getCurState() : String
      {
         var _loc12_:String = null;
         var _loc13_:Array = null;
         var _loc14_:Number = NaN;
         var _loc15_:Number = NaN;
         var _loc1_:XML = ActivityManager.getCurCardLuckyXML();
         if(!_loc1_)
         {
            return CardLuckyManager.OVER_STATE;
         }
         var _loc2_:Number = Number(TimeManager.getInstance().getTime());
         var _loc3_:Array = String(_loc1_.@betTime).split(",");
         var _loc4_:String = _loc3_[0];
         var _loc5_:Array = _loc4_.split("|");
         var _loc6_:Number = Number(StringToDate.parseTimeStrToDate(_loc5_[0]).time);
         if(_loc2_ < _loc6_)
         {
            return CardLuckyManager.OVER_STATE;
         }
         var _loc7_:int = int(_loc3_.length);
         var _loc8_:Number = int(_loc1_.@betEndTime) * 60 * 1000;
         var _loc9_:int = 0;
         while(_loc9_ < _loc7_)
         {
            _loc12_ = _loc3_[_loc9_];
            _loc13_ = _loc12_.split("|");
            _loc14_ = Number(StringToDate.parseTimeStrToDate(_loc13_[0]).time);
            _loc15_ = Number(StringToDate.parseTimeStrToDate(_loc13_[1]).time);
            if(_loc2_ < _loc14_)
            {
               return CardLuckyManager.OPEN_PRIZE_STATE;
            }
            if(_loc2_ < _loc15_ - _loc8_)
            {
               return CardLuckyManager.BETTING_STATE;
            }
            if(_loc2_ < _loc15_)
            {
               return CardLuckyManager.BET_END_STATE;
            }
            _loc9_++;
         }
         var _loc10_:String = String(_loc1_.@endTime);
         var _loc11_:Number = Number(StringToDate.parseTimeStrToDate(_loc10_).time);
         if(_loc2_ < _loc11_)
         {
            return CardLuckyManager.OPEN_PRIZE_STATE;
         }
         return CardLuckyManager.OVER_STATE;
      }
      
      public static function getCurPeriods() : int
      {
         var _loc6_:String = null;
         var _loc7_:Array = null;
         var _loc8_:Number = NaN;
         var _loc1_:XML = ActivityManager.getCurCardLuckyXML();
         if(!_loc1_)
         {
            return -1;
         }
         var _loc2_:Array = String(_loc1_.@betTime).split(",");
         var _loc3_:int = int(_loc2_.length);
         var _loc4_:Number = Number(TimeManager.getInstance().getTime());
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_)
         {
            _loc6_ = _loc2_[_loc5_];
            _loc7_ = _loc6_.split("|");
            _loc8_ = Number(StringToDate.parseTimeStrToDate(_loc7_[1]).time);
            if(_loc4_ < _loc8_)
            {
               return _loc5_;
            }
            _loc5_++;
         }
         return -1;
      }
      
      public static function getPreCardSuitId() : int
      {
         var curPeriods:int;
         var phase:int;
         var suitIds:Array;
         var preXml:XML = null;
         var cardXml:XML = ActivityManager.getCurCardLuckyXML();
         if(!cardXml)
         {
            return -1;
         }
         curPeriods = int(cardXml.@id);
         phase = getCurPeriods();
         suitIds = String(cardXml.@seriesId).split("|");
         if(phase == 0)
         {
            if(curPeriods == 1)
            {
               return -1;
            }
            preXml = XmlManager.getXml("cardguess_activity").children().(@id == curPeriods - 1)[0];
            return suitIds[suitIds.length - 1];
         }
         if(phase > 0)
         {
            return suitIds[phase - 1];
         }
         return suitIds[suitIds.length - 1];
      }
      
      public static function getPrizeDescByIndex(param1:int) : String
      {
         switch(param1)
         {
            case 0:
               return Globalization.getString("cardLucky.6");
            case 1:
               return Globalization.getString("cardLucky.7");
            case 2:
               return Globalization.getString("cardLucky.8");
            case 3:
               return Globalization.getString("cardLucky.9");
            case 4:
               return Globalization.getString("cardLucky.10");
            default:
               return Globalization.getString("cardLucky.10");
         }
      }
      
      public static function getPrizeDescByRank(param1:int) : String
      {
         switch(param1)
         {
            case 0:
               return Globalization.getString("cardLucky.26");
            case 1:
               return Globalization.getString("cardLucky.27");
            case 2:
               return Globalization.getString("cardLucky.28");
            case 3:
               return Globalization.getString("cardLucky.29");
            case 4:
               return Globalization.getString("cardLucky.30");
            default:
               return Globalization.getString("cardLucky.30");
         }
      }
      
      public static function getBetNumMaxByVip() : Array
      {
         var _loc1_:int = int(MainData.getInstance().userData.vip);
         var _loc2_:VIPData = VIPManager.instance.getVIPDataByVIP(_loc1_);
         return _loc2_.getCardLuckyTimes();
      }
      
      public static function getRank(param1:Array, param2:Array) : int
      {
         if(!param1 || param1.length == 0 || !param2 || param2.length == 0)
         {
            return -1;
         }
         var _loc3_:int = int(param1.length);
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         while(_loc6_ < _loc3_)
         {
            if(param1[_loc6_] == param2[_loc6_])
            {
               _loc4_++;
            }
            _loc6_++;
         }
         if(_loc4_ == 3)
         {
            return 0;
         }
         _loc6_ = 0;
         while(_loc6_ < _loc3_)
         {
            if(param2.indexOf(param1[_loc6_]) != -1)
            {
               _loc5_++;
            }
            _loc6_++;
         }
         switch(_loc5_)
         {
            case 0:
               return 4;
            case 1:
               return 3;
            case 2:
               return 2;
            case 3:
               return 1;
            default:
               return 4;
         }
      }
   }
}

