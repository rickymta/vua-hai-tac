package activity.manager
{
   import game.manager.XmlManager;
   import game.modules.activity.utils.ActivityUtils;
   
   public class ActivityXmlManager
   {
      
      public function ActivityXmlManager()
      {
         super();
      }
      
      public static function getActivityExchangeInfo(param1:String) : Array
      {
         var _loc4_:XML = null;
         var _loc5_:Object = null;
         var _loc2_:Array = [];
         var _loc3_:XML = XmlManager.honourShop;
         if(param1 == ActivityConfigs.HONOUR_SHOP)
         {
            _loc3_ = XmlManager.honourShop;
         }
         else if(param1 == ActivityConfigs.CARD_SHOP)
         {
            _loc3_ = XmlManager.getXml("card_exchange");
         }
         else if(param1 == ActivityConfigs.WORLD_TREE_SHOP)
         {
            _loc3_ = XmlManager.getXml("donation_exchange");
         }
         for each(_loc4_ in _loc3_.children())
         {
            _loc5_ = {};
            if(param1 == ActivityConfigs.HONOUR_SHOP)
            {
               _loc5_.integral = int(_loc4_.@consumeHonour);
            }
            else if(param1 == ActivityConfigs.CARD_SHOP)
            {
               _loc5_.integral = int(_loc4_.@consumeChip);
            }
            else if(param1 == ActivityConfigs.WORLD_TREE_SHOP)
            {
               _loc5_.integral = int(_loc4_.@needDonation);
            }
            _loc5_.exchangeId = int(_loc4_.@id);
            _loc5_.tempId = int(_loc4_.@itemTempId);
            _loc5_.lv = int(_loc4_.@neeLevel);
            _loc5_.prestige = int(_loc4_.@needPrestige);
            _loc5_.getNum = int(_loc4_.@getNum);
            _loc5_.canBatch = int(_loc4_.@canBatch);
            _loc5_.limitTimes = int(_loc4_.@limitTime);
            _loc2_.push(_loc5_);
         }
         return _loc2_;
      }
      
      public static function getExchangeInfoByExchangeId(param1:int, param2:String) : Object
      {
         var itemInfo:Object;
         var exchangeXmlList:XMLList = null;
         var exchangeId:int = param1;
         var exchangeType:String = param2;
         if(exchangeType == ActivityConfigs.HONOUR_SHOP)
         {
            exchangeXmlList = XmlManager.honourShop.children().(@id == exchangeId);
         }
         else if(exchangeType == ActivityConfigs.CARD_SHOP)
         {
            exchangeXmlList = XmlManager.getXml("card_exchange").children().(@id == exchangeId);
         }
         else if(exchangeType == ActivityConfigs.WORLD_TREE_SHOP)
         {
            exchangeXmlList = XmlManager.getXml("donation_exchange").children().(@id == exchangeId);
         }
         itemInfo = {};
         itemInfo.num = int(exchangeXmlList.@getNum);
         if(exchangeType == ActivityConfigs.HONOUR_SHOP)
         {
            itemInfo.integral = int(exchangeXmlList.@consumeHonour);
         }
         else if(exchangeType == ActivityConfigs.CARD_SHOP)
         {
            itemInfo.integral = int(exchangeXmlList.@consumeChip);
         }
         else if(exchangeType == ActivityConfigs.WORLD_TREE_SHOP)
         {
            itemInfo.integral = int(exchangeXmlList.@needDonation);
         }
         itemInfo.tempId = int(exchangeXmlList.@itemTempId);
         itemInfo.lv = int(exchangeXmlList.@neeLevel);
         itemInfo.prestige = int(exchangeXmlList.@needPrestige);
         itemInfo.limitTimes = int(exchangeXmlList.@limitTime);
         itemInfo.canBatch = int(exchangeXmlList.@canBatch);
         return itemInfo;
      }
      
      public static function getPrizeTypeIds(param1:int, param2:int, param3:int) : Array
      {
         var xml:XML = null;
         var periodId:int = param1;
         var serverIndex:int = param2;
         var prizeTypeIndex:int = param3;
         xml = XmlManager.getXml("conquest").children().(@id == periodId)[0];
         if(!xml)
         {
            return null;
         }
         if(serverIndex == 0)
         {
            if(prizeTypeIndex == 0)
            {
               return xml.@innerNewPrize.split(",");
            }
            if(prizeTypeIndex == 1)
            {
               return xml.@innerRoutePrize.split(",");
            }
         }
         else if(serverIndex == 1)
         {
            if(prizeTypeIndex == 0)
            {
               return xml.@strideNewPrize.split(",");
            }
            if(prizeTypeIndex == 1)
            {
               return xml.@strideRoutePrize.split(",");
            }
         }
         return xml.@strideNewPrize.split(",");
      }
      
      private static function setPrizeInfoByPrizeId(param1:Array, param2:int) : Object
      {
         var _loc3_:Object = {};
         param1.reverse();
         if(param1.indexOf(String(param2)) != -1)
         {
            _loc3_.isHasPrize = true;
            _loc3_.index = param1.indexOf(String(param2));
            _loc3_.desc = ActivityUtils.getPrizeDesc(param1.indexOf(String(param2)));
         }
         else
         {
            _loc3_.isHasPrize = false;
         }
         return _loc3_;
      }
      
      public static function getGroupPrizeInfoById(param1:int, param2:int) : Object
      {
         var xml:XML = null;
         var prizeInfo:Object = null;
         var prize1:Array = null;
         var prize2:Array = null;
         var periodId:int = param1;
         var prizeId:int = param2;
         xml = XmlManager.getXml("conquest").children().(@id == periodId)[0];
         if(xml == null)
         {
            return null;
         }
         prizeInfo = {};
         prize1 = xml.@innerNewPrize.split(",");
         prize2 = xml.@innerRoutePrize.split(",");
         prizeInfo.atServer = 0;
         if(prize1.indexOf(String(prizeId)) != -1)
         {
            prizeInfo.isHasPrize = true;
            prizeInfo.atGroup = 0;
            prizeInfo.index = prize1.indexOf(String(prizeId));
            prizeInfo.desc = ActivityUtils.getPrizeDesc(prize1.indexOf(String(prizeId)));
            return prizeInfo;
         }
         if(prize2.indexOf(String(prizeId)) != -1)
         {
            prizeInfo.isHasPrize = true;
            prizeInfo.atGroup = 1;
            prizeInfo.index = prize2.indexOf(String(prizeId));
            prizeInfo.desc = ActivityUtils.getPrizeDesc(prize2.indexOf(String(prizeId)));
            return prizeInfo;
         }
         prizeInfo.isHasPrize = false;
         return prizeInfo;
      }
      
      public static function getWorldPrizeInfoById(param1:int, param2:int) : Object
      {
         var xml:XML = null;
         var prizeInfo:Object = null;
         var prize1:Array = null;
         var prize2:Array = null;
         var periodId:int = param1;
         var prizeId:int = param2;
         xml = XmlManager.getXml("conquest").children().(@id == periodId)[0];
         if(xml == null)
         {
            return null;
         }
         prizeInfo = {};
         prize1 = xml.@strideNewPrize.split(",");
         prize2 = xml.@strideRoutePrize.split(",");
         prizeInfo.atServer = 1;
         if(prize1.indexOf(String(prizeId)) != -1)
         {
            prizeInfo.isHasPrize = true;
            prizeInfo.atGroup = 0;
            prizeInfo.index = prize1.indexOf(String(prizeId));
            prizeInfo.desc = ActivityUtils.getPrizeDesc(prize1.indexOf(String(prizeId)));
            return prizeInfo;
         }
         if(prize2.indexOf(String(prizeId)) != -1)
         {
            prizeInfo.isHasPrize = true;
            prizeInfo.atGroup = 1;
            prizeInfo.index = prize2.indexOf(String(prizeId));
            prizeInfo.desc = ActivityUtils.getPrizeDesc(prize2.indexOf(String(prizeId)));
            return prizeInfo;
         }
         prizeInfo.isHasPrize = false;
         return prizeInfo;
      }
      
      public static function getPrizeInfoByIndex(param1:int, param2:int, param3:int, param4:int) : Object
      {
         var xml:XML = null;
         var prizeInfoIndex:Object = null;
         var prize1:Array = null;
         var prize2:Array = null;
         var prize3:Array = null;
         var prize4:Array = null;
         var periodId:int = param1;
         var serverIndex:int = param2;
         var prizeTypeIndex:int = param3;
         var prizeId:int = param4;
         xml = XmlManager.getXml("conquest").children().(@id == periodId)[0];
         if(!xml)
         {
            return false;
         }
         if(serverIndex == 0)
         {
            prize1 = xml.@innerNewPrize.split(",");
            prize2 = xml.@innerRoutePrize.split(",");
            if(prizeTypeIndex == 0)
            {
               prizeInfoIndex = setPrizeInfoByPrizeId(prize1,prizeId);
            }
            else if(prizeTypeIndex == 1)
            {
               prizeInfoIndex = setPrizeInfoByPrizeId(prize2,prizeId);
            }
         }
         else if(serverIndex == 1)
         {
            prize3 = xml.@strideNewPrize.split(",");
            prize4 = xml.@strideRoutePrize.split(",");
            if(prizeTypeIndex == 0)
            {
               prizeInfoIndex = setPrizeInfoByPrizeId(prize3,prizeId);
            }
            else if(prizeTypeIndex == 1)
            {
               prizeInfoIndex = setPrizeInfoByPrizeId(prize4,prizeId);
            }
         }
         return prizeInfoIndex;
      }
      
      public static function getCardOpenLevel() : int
      {
         var _loc1_:XMLList = XmlManager.getXml("card_config").card_config;
         return int(_loc1_.@openlevel);
      }
      
      public static function getGuildBattlePrizeIds(param1:int, param2:int) : Array
      {
         var xml:XML = null;
         var periodId:int = param1;
         var prizeTypeIndex:int = param2;
         xml = XmlManager.getXml("guildConquest").children().(@id == periodId)[0];
         if(!xml)
         {
            return null;
         }
         if(prizeTypeIndex == 0)
         {
            return xml.@strideRoutePrize.split(",");
         }
         return xml.@otherPrize.split(",");
      }
   }
}

