package game.xmlParsers.activity.prize
{
   import game.data.serviceChallenge.PeakFightState;
   import game.manager.XmlManager;
   
   public class ActivityPrizeXmlManager
   {
      
      public function ActivityPrizeXmlManager()
      {
         super();
      }
      
      public static function getWorldPrizeInfoByLevle(param1:int) : Array
      {
         var worldPrizeXml:XML = null;
         var prizeSection:uint = 0;
         var worldTreePrizeArr:Array = null;
         var i:int = 0;
         var prizeData:WorldTreePrizeData = null;
         var indexStr:String = null;
         var treePrizeId:int = param1;
         worldPrizeXml = XmlManager.getXml("daimonapple_reward").children().(@id == treePrizeId)[0];
         prizeSection = uint(worldPrizeXml.@prize_section);
         worldTreePrizeArr = [];
         i = 1;
         while(i <= prizeSection)
         {
            prizeData = new WorldTreePrizeData();
            indexStr = transferNum(i);
            prizeData.rankTop = uint(worldPrizeXml.attribute("prize_top_" + indexStr));
            if(prizeData.rankTop != 0)
            {
               prizeData.index = i;
               prizeData.rankBottom = uint(worldPrizeXml.attribute("prize_bottom_" + indexStr));
               prizeData.prizeBelly = uint(worldPrizeXml.attribute("prize_belly_" + indexStr));
               prizeData.prizeExperience = uint(worldPrizeXml.attribute("prize_experience_" + indexStr));
               prizeData.prizePrestige = uint(worldPrizeXml.attribute("prize_prestige_" + indexStr));
               prizeData.prizeElement = uint(worldPrizeXml.attribute("prize_element_" + indexStr));
               prizeData.prizeEnergy = uint(worldPrizeXml.attribute("prize_enemy_" + indexStr));
               if(worldPrizeXml.attribute("prize_item_" + indexStr) != "")
               {
                  prizeData.prizeItem = String(worldPrizeXml.attribute("prize_item_" + indexStr)).split(",");
               }
               worldTreePrizeArr.push(prizeData);
            }
            i++;
         }
         return worldTreePrizeArr;
      }
      
      public static function getMyWorldTreePrize(param1:uint, param2:uint) : WorldTreePrizeData
      {
         var _loc4_:WorldTreePrizeData = null;
         var _loc3_:Array = getWorldPrizeInfoByLevle(param1);
         for each(_loc4_ in _loc3_)
         {
            if(param2 >= _loc4_.rankTop && param2 <= _loc4_.rankBottom)
            {
               return _loc4_;
            }
         }
         return null;
      }
      
      public static function getWorldTreeLevelByGrown(param1:Number) : int
      {
         var _loc4_:XML = null;
         var _loc2_:XML = XmlManager.getXml("daimonapple_lv");
         var _loc3_:int = 0;
         for each(_loc4_ in _loc2_.children())
         {
            if(param1 < int(_loc4_.@grown))
            {
               return int(_loc4_.@level) - 1;
            }
            _loc3_ = _loc3_ < int(_loc4_.@level) ? int(_loc4_.@level) : _loc3_;
         }
         return _loc3_;
      }
      
      public static function getTreeMaxLevel() : int
      {
         var _loc3_:XML = null;
         var _loc1_:XML = XmlManager.getXml("daimonapple_lv");
         var _loc2_:int = 0;
         for each(_loc3_ in _loc1_.children())
         {
            _loc2_ = _loc2_ < int(_loc3_.@level) ? int(_loc3_.@level) : _loc2_;
         }
         return _loc2_;
      }
      
      public static function getScorePrizeInfoById(param1:int) : Array
      {
         var prizeXml:XML = null;
         var prizeSection:uint = 0;
         var prizeDataArr:Array = null;
         var i:int = 0;
         var prizeData:WorldTreePrizeData = null;
         var indexStr:String = null;
         var prizeId:int = param1;
         prizeXml = XmlManager.getXml("tuitu_reward").children().(@id == prizeId)[0];
         prizeSection = uint(prizeXml.@prize_section);
         prizeDataArr = [];
         i = 1;
         while(i <= prizeSection)
         {
            prizeData = new WorldTreePrizeData();
            indexStr = transferNum(i);
            prizeData.rankTop = uint(prizeXml.attribute("prize_top_" + indexStr));
            if(prizeData.rankTop != 0)
            {
               prizeData.index = i;
               prizeData.rankBottom = uint(prizeXml.attribute("prize_bottom_" + indexStr));
               prizeData.prizeBelly = uint(prizeXml.attribute("prize_belly_" + indexStr));
               prizeData.prizeExperience = uint(prizeXml.attribute("prize_experience_" + indexStr));
               prizeData.prizePrestige = uint(prizeXml.attribute("prize_prestige_" + indexStr));
               prizeData.prizeElement = uint(prizeXml.attribute("prize_element_" + indexStr));
               prizeData.prizeEnergy = uint(prizeXml.attribute("prize_enemy_" + indexStr));
               if(prizeXml.attribute("prize_item_" + indexStr) != "")
               {
                  prizeData.prizeItem = String(prizeXml.attribute("prize_item_" + indexStr)).split(",");
               }
               prizeDataArr.push(prizeData);
            }
            i++;
         }
         return prizeDataArr;
      }
      
      public static function getGuildDefendDamageInfo() : Array
      {
         var _loc5_:XML = null;
         var _loc6_:WorldTreePrizeData = null;
         var _loc1_:XML = XmlManager.getXml("guildboss_damgreward");
         var _loc2_:Array = [];
         var _loc3_:int = _loc1_.children().length();
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = _loc1_.children()[_loc4_];
            if(int(_loc5_.@rankLbound) > 0)
            {
               _loc6_ = new WorldTreePrizeData();
               _loc6_.index = _loc4_ + 1;
               _loc6_.rankTop = uint(_loc5_.@rankLbound);
               _loc6_.rankBottom = uint(_loc5_.@rankUbound);
               _loc6_.prizeBelly = uint(_loc5_.@bellyBase);
               _loc6_.techPoint = uint(_loc5_.@techPoint);
               _loc6_.prizePrestige = uint(_loc5_.@prestige);
               if(_loc5_.@rewardItem != "")
               {
                  _loc6_.prizeItem = String(_loc5_.@rewardItem).split(",");
               }
               _loc2_.push(_loc6_);
            }
            _loc4_++;
         }
         return _loc2_;
      }
      
      public static function getStrongWorldRankInfo() : Array
      {
         var _loc5_:XML = null;
         var _loc6_:WorldTreePrizeData = null;
         var _loc1_:XML = XmlManager.strongWorldRankXml;
         var _loc2_:Array = [];
         var _loc3_:int = _loc1_.children().length();
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = _loc1_.children()[_loc4_];
            if(int(_loc5_.@rankLbound) > 0)
            {
               _loc6_ = new WorldTreePrizeData();
               _loc6_.index = _loc4_ + 1;
               _loc6_.rankTop = uint(_loc5_.@rankLbound);
               _loc6_.rankBottom = uint(_loc5_.@rankUbound);
               _loc6_.prizeBelly = uint(_loc5_.@bellyBase);
               _loc6_.strongWorldFightPoint = uint(_loc5_.@coinNum);
               _loc6_.prizePrestige = uint(_loc5_.@prestige);
               if(_loc5_.@rewardItem != "")
               {
                  _loc6_.prizeItem = String(_loc5_.@rewardItem).split(",");
               }
               _loc2_.push(_loc6_);
            }
            _loc4_++;
         }
         return _loc2_;
      }
      
      public static function getGuildDefendLevelInfo() : Array
      {
         var _loc5_:XML = null;
         var _loc6_:WorldTreePrizeData = null;
         var _loc1_:XML = XmlManager.getXml("guildboss_levelreward");
         var _loc2_:Array = [];
         var _loc3_:int = _loc1_.children().length();
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = _loc1_.children()[_loc4_];
            _loc6_ = new WorldTreePrizeData();
            _loc6_.index = _loc4_ + 1;
            _loc6_.rankTop = uint(_loc5_.@levelmin);
            _loc6_.rankBottom = uint(_loc5_.@levelmax);
            _loc6_.prizeBelly = uint(_loc5_.@bellyBase);
            _loc6_.prizeExperience = uint(_loc5_.@experience);
            _loc6_.techPoint = uint(_loc5_.@techPoint);
            _loc6_.prizePrestige = uint(_loc5_.@prestige);
            if(_loc5_.@rewardItem != "")
            {
               _loc6_.prizeItem = String(_loc5_.@rewardItem).split(",");
            }
            _loc2_.push(_loc6_);
            _loc4_++;
         }
         return _loc2_;
      }
      
      private static function transferNum(param1:int) : String
      {
         if(param1 < 10)
         {
            return "00" + param1;
         }
         if(param1 < 100)
         {
            return "0" + param1;
         }
         return String(param1);
      }
      
      public static function getPeakFightContribPrizeInfo() : Array
      {
         var prizeXml:XML = null;
         var prizeData:WorldTreePrizeData = null;
         var xml:XML = PeakFightState.getXML();
         var ranks:Array = xml.@popular_send_level.split("|");
         var prizeIds:Array = xml.@popular_send_day_rewardid.split("|");
         var len:int = int(prizeIds.length);
         var prizeDataArr:Array = [];
         var i:int = 0;
         while(i < len)
         {
            prizeXml = XmlManager.getXml("leitai_jiangli").children().(@ID == prizeIds[i])[0];
            if(!prizeXml)
            {
               throw new Error("奖励" + prizeIds[i] + "不存在或者未注册");
            }
            prizeData = new WorldTreePrizeData();
            prizeData.index = i + 1;
            prizeData.rankTop = i == 0 ? 1 : uint(uint(ranks[i - 1]) + 1);
            prizeData.rankBottom = uint(ranks[i]);
            prizeData.peakFightMedal = uint(prizeXml.@reward_medal);
            prizeData.prizeBelly = uint(prizeXml.@reward_belly);
            prizeData.prizeExperience = uint(prizeXml.@reward_experience);
            prizeData.prizeGold = uint(prizeXml.@reward_gold);
            prizeData.prizePrestige = uint(prizeXml.@reward_prestige);
            prizeData.prizeExecution = uint(prizeXml.@reward_execution);
            prizeData.prizeHonour = uint(prizeXml.@reward_honour);
            if(prizeXml.@reward_items != "")
            {
               prizeData.prizeItem = String(prizeXml.@reward_items).split(",");
            }
            prizeDataArr.push(prizeData);
            i++;
         }
         return prizeDataArr;
      }
   }
}

