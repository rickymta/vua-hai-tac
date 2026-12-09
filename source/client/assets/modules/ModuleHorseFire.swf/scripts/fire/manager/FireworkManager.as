package fire.manager
{
   import game.data.MainData;
   import game.manager.XmlManager;
   
   public class FireworkManager
   {
      
      private static var _exchangeInfo:Array = [];
      
      public static const ACTIVITY_TYPE:int = 3;
      
      public function FireworkManager()
      {
         super();
      }
      
      public static function setFireworkInfo() : void
      {
         var xml:XML = null;
         var fireworksArr:Array = null;
         var exchangeInfo:Array = null;
         var len:int = 0;
         var i:int = 0;
         var infoStr:String = null;
         var infoArr:Array = null;
         _exchangeInfo.length = 0;
         xml = XmlManager.getXml("chrismasWelfare").children().(@type == ACTIVITY_TYPE)[0];
         fireworksArr = xml.@exchangeGetItem.split("|");
         exchangeInfo = String(xml.@item).split(",");
         len = int(exchangeInfo.length);
         i = 0;
         while(i < len)
         {
            infoStr = exchangeInfo[i];
            infoArr = infoStr.split("|");
            infoArr.unshift(fireworksArr[i]);
            _exchangeInfo.push(infoArr);
            i++;
         }
      }
      
      public static function setExchangeInfo() : void
      {
         _exchangeInfo.length = 0;
      }
      
      public static function getFireworkInfo() : Array
      {
         return _exchangeInfo;
      }
      
      public static function getExchangeTicketsById(param1:int, param2:int = 1) : int
      {
         var _loc3_:Array = null;
         for each(_loc3_ in _exchangeInfo)
         {
            if(int(_loc3_[0]) == param1)
            {
               return param2 * int(_loc3_[2]);
            }
         }
         return 0;
      }
      
      public static function getExchangeGoldById(param1:int, param2:int = 1) : int
      {
         var _loc3_:Array = null;
         for each(_loc3_ in _exchangeInfo)
         {
            if(int(_loc3_[0]) == param1)
            {
               return param2 * int(_loc3_[3]);
            }
         }
         return 0;
      }
      
      public static function getFireworksTickets() : int
      {
         var _loc1_:int = int(_exchangeInfo[0][1]);
         return MainData.getInstance().bagData.getNumItemByItemTemplate(_loc1_);
      }
      
      public static function getTicketPerGold() : int
      {
         var xml:XML = null;
         xml = XmlManager.getXml("chrismasWelfare").children().(@type == ACTIVITY_TYPE)[0];
         return int(xml.@costGold);
      }
   }
}

