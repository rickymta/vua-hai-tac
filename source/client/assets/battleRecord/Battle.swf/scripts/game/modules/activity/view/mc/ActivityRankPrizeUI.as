package game.modules.activity.view.mc
{
   import game.modules.activity.dataVo.ActivityPrizeTypeConst;
   import game.modules.activity.view.mc.prize.ActivityPrizeItem;
   import game.modules.activity.view.mc.prize.GuildDefendLevelPrizeItem;
   
   public class ActivityRankPrizeUI extends ActivityPrizeBaseUI
   {
      
      public function ActivityRankPrizeUI(param1:String = "stridePrizeBg")
      {
         super(param1);
      }
      
      override public function setPrizeData(param1:Object, param2:int = 0) : void
      {
         var _loc6_:ActivityPrizeItem = null;
         var _loc3_:Array = param1 as Array;
         if(_loc3_.length == 0)
         {
            return;
         }
         while(prizeItemBox.numChildren)
         {
            prizeItemBox.removeChildAt(0);
         }
         var _loc4_:int = int(_loc3_.length);
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            if(prizeItemArr[_loc5_])
            {
               _loc6_ = prizeItemArr[_loc5_];
            }
            else
            {
               if(param2 == ActivityPrizeTypeConst.GUILD_DEFEND_LEVEL)
               {
                  _loc6_ = new GuildDefendLevelPrizeItem();
               }
               else
               {
                  _loc6_ = new ActivityPrizeItem();
               }
               prizeItemArr.push(_loc6_);
            }
            _loc6_.y = _loc5_ * 86;
            prizeItemBox.addChild(_loc6_);
            _loc6_.setPrize(_loc3_[_loc5_]);
            _loc5_++;
         }
      }
      
      override public function setRankHighBg(param1:int) : void
      {
         if(param1 > 0)
         {
            prizeItemArr[param1 - 1].addChildAt(selectBg,1);
         }
         else
         {
            selectBg.parent && selectBg.parent.removeChild(selectBg);
         }
         prizeItemPane.nowUpdateUI();
         prizeItemPane.scrollTo((param1 - 1) / (prizeItemArr.length - 1));
      }
   }
}

