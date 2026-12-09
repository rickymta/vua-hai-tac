package game.xmlParsers.activity.shopExchange
{
   import game.manager.XmlManager;
   import game.modules.pointExchange.exchangeManager.ExchangeConfig;
   
   public class ShopExchangeXmlManager
   {
      
      public function ShopExchangeXmlManager()
      {
         super();
      }
      
      public static function getActivityExchangeInfo(param1:String) : Array
      {
         var _loc4_:XML = null;
         var _loc5_:Object = null;
         var _loc2_:Array = [];
         var _loc3_:XML = XmlManager.honourShop;
         if(param1 == ExchangeConfig.BLOOD_STAR_SHOP)
         {
            _loc3_ = XmlManager.getXml("blood_exchange");
         }
         else if(param1 == ExchangeConfig.CARD_SHOP)
         {
            _loc3_ = XmlManager.getXml("card_exchange");
         }
         else if(param1 == ExchangeConfig.WORLD_TREE_SHOP)
         {
            _loc3_ = XmlManager.getXml("donation_exchange");
         }
         else if(param1 == ExchangeConfig.BOAT_BATTLE_SHOP)
         {
            _loc3_ = XmlManager.getXml("worldBoat_shop");
         }
         else if(param1 == ExchangeConfig.PIRATE_ARENA_SHOP)
         {
            _loc3_ = XmlManager.getXml("arena_shop");
         }
         else if(param1 == ExchangeConfig.SWEEPSTAKE_SHOP)
         {
            _loc3_ = XmlManager.getXml("guaguale_shop");
         }
         for each(_loc4_ in _loc3_.children())
         {
            _loc5_ = {};
            if(param1 == ExchangeConfig.BLOOD_STAR_SHOP)
            {
               _loc5_.integral = int(_loc4_.@needStars);
            }
            else if(param1 == ExchangeConfig.CARD_SHOP)
            {
               _loc5_.integral = int(_loc4_.@consumeChip);
               _loc5_.showId = int(_loc4_.@showId);
            }
            else if(param1 == ExchangeConfig.WORLD_TREE_SHOP)
            {
               _loc5_.integral = int(_loc4_.@needDonation);
               _loc5_.type = int(_loc4_.@exchangeType);
               _loc5_.needHerointegral = int(_loc4_.@needHerointegral);
            }
            else if(param1 == ExchangeConfig.BOAT_BATTLE_SHOP)
            {
               _loc5_.integral = int(_loc4_.@consumeHonour);
               _loc5_.preId = int(_loc4_.@preId);
               _loc5_.showId = int(_loc4_.@showId);
            }
            else if(param1 == ExchangeConfig.PIRATE_ARENA_SHOP)
            {
               _loc5_.integral = int(_loc4_.@consumeHonour);
            }
            else if(param1 == ExchangeConfig.SWEEPSTAKE_SHOP)
            {
               _loc5_.integral = int(_loc4_.@consumeHonour);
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
         if(exchangeType == ExchangeConfig.BLOOD_STAR_SHOP)
         {
            exchangeXmlList = XmlManager.getXml("blood_exchange").children().(@id == exchangeId);
         }
         else if(exchangeType == ExchangeConfig.CARD_SHOP)
         {
            exchangeXmlList = XmlManager.getXml("card_exchange").children().(@id == exchangeId);
         }
         else if(exchangeType == ExchangeConfig.WORLD_TREE_SHOP)
         {
            exchangeXmlList = XmlManager.getXml("donation_exchange").children().(@id == exchangeId);
         }
         else if(exchangeType == ExchangeConfig.BOAT_BATTLE_SHOP)
         {
            exchangeXmlList = XmlManager.getXml("worldBoat_shop").children().(@id == exchangeId);
         }
         else if(exchangeType == ExchangeConfig.PIRATE_ARENA_SHOP)
         {
            exchangeXmlList = XmlManager.getXml("arena_shop").children().(@id == exchangeId);
         }
         else if(exchangeType == ExchangeConfig.SWEEPSTAKE_SHOP)
         {
            exchangeXmlList = XmlManager.getXml("guaguale_shop").children().(@id == exchangeId);
         }
         itemInfo = {};
         itemInfo.num = int(exchangeXmlList.@getNum);
         if(exchangeType == ExchangeConfig.BLOOD_STAR_SHOP)
         {
            itemInfo.integral = int(exchangeXmlList.@needStars);
         }
         else if(exchangeType == ExchangeConfig.CARD_SHOP)
         {
            itemInfo.integral = int(exchangeXmlList.@consumeChip);
            itemInfo.showId = int(exchangeXmlList.@showId);
         }
         else if(exchangeType == ExchangeConfig.WORLD_TREE_SHOP)
         {
            itemInfo.integral = int(exchangeXmlList.@needDonation);
            itemInfo.type = int(exchangeXmlList.@exchangeType);
            itemInfo.needHerointegral = int(exchangeXmlList.@needHerointegral);
            itemInfo.limitTime = int(exchangeXmlList.@limitTime);
         }
         else if(exchangeType == ExchangeConfig.BOAT_BATTLE_SHOP)
         {
            itemInfo.integral = int(exchangeXmlList.@consumeHonour);
            itemInfo.preId = int(exchangeXmlList.@preId);
            itemInfo.showId = int(exchangeXmlList.@showId);
         }
         else if(exchangeType == ExchangeConfig.PIRATE_ARENA_SHOP)
         {
            itemInfo.integral = int(exchangeXmlList.@consumeHonour);
         }
         else if(exchangeType == ExchangeConfig.SWEEPSTAKE_SHOP)
         {
            itemInfo.integral = int(exchangeXmlList.@consumeHonour);
         }
         itemInfo.tempId = int(exchangeXmlList.@itemTempId);
         itemInfo.lv = int(exchangeXmlList.@neeLevel);
         itemInfo.prestige = int(exchangeXmlList.@needPrestige);
         itemInfo.limitTimes = int(exchangeXmlList.@limitTime);
         itemInfo.canBatch = int(exchangeXmlList.@canBatch);
         return itemInfo;
      }
   }
}

