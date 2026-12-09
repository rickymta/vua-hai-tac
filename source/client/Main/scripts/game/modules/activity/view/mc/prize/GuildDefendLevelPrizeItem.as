package game.modules.activity.view.mc.prize
{
   import game.data.MainData;
   import game.xmlParsers.activity.prize.WorldTreePrizeData;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class GuildDefendLevelPrizeItem extends ActivityPrizeItem
   {
      
      public function GuildDefendLevelPrizeItem()
      {
         super();
      }
      
      override public function setPrize(param1:WorldTreePrizeData, param2:int = 6) : void
      {
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:Array = null;
         if(!param1)
         {
            return;
         }
         _prizeDataArr.length = 0;
         if(param1.rankTop == param1.rankBottom)
         {
            _prizeTypeLable.text = StringUtil.substitute(Globalization.getString("activity.133"),param1.rankTop);
         }
         else
         {
            _prizeTypeLable.text = StringUtil.substitute(Globalization.getString("activity.139"),param1.rankTop,param1.rankBottom);
         }
         var _loc3_:int = MainData.getInstance().groupData.roleModle.level;
         if(param1.prizeBelly != 0)
         {
            _prizeDataArr.push({"reward_belly":param1.prizeBelly});
         }
         if(param1.prizeExperience != 0)
         {
            _prizeDataArr.push({"reward_experience":param1.prizeExperience});
         }
         if(param1.prizePrestige != 0)
         {
            _prizeDataArr.push({"reward_prestige":param1.prizePrestige});
         }
         if(param1.prizeElement != 0)
         {
            _prizeDataArr.push({"reward_element":param1.prizeElement});
         }
         if(param1.prizeEnergy != 0)
         {
            _prizeDataArr.push({"reward_energy":param1.prizeEnergy});
         }
         if(param1.techPoint != 0)
         {
            _prizeDataArr.push({"reward_tech":param1.techPoint});
         }
         if(param1.prizeItem != null && param1.prizeItem.length != 0)
         {
            _loc4_ = param1.prizeItem;
            _loc5_ = int(_loc4_.length);
            _loc6_ = 0;
            while(_loc6_ < _loc5_)
            {
               _loc7_ = _loc4_[_loc6_].split("|");
               if(int(_loc7_[1]) != 0)
               {
                  _prizeDataArr.push({"reward_items":_loc4_[_loc6_]});
               }
               _loc6_++;
            }
         }
         updateSlot(param2);
      }
   }
}

