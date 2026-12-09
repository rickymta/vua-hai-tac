package warena.MVC.view.component.win
{
   import game.modules.activity.view.mc.*;
   
   public class ArenaRankPrizeUI extends ActivityPrizeBaseUI
   {
      
      public function ArenaRankPrizeUI(param1:String = "stridePrizeBg")
      {
         super(param1);
      }
      
      override public function setPrizeData(param1:Object, param2:int = 0) : void
      {
         var _loc3_:ArenaPrizeListItem = null;
         var _loc4_:Array = param1 as Array;
         if(_loc4_.length == 0)
         {
            return;
         }
         while(prizeItemBox.numChildren)
         {
            prizeItemBox.removeChildAt(0);
         }
         var _loc5_:int = int(_loc4_.length);
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_)
         {
            if(prizeItemArr[_loc6_])
            {
               _loc3_ = prizeItemArr[_loc6_];
            }
            else
            {
               _loc3_ = new ArenaPrizeListItem();
               prizeItemArr.push(_loc3_);
            }
            _loc3_.y = _loc6_ * 86;
            prizeItemBox.addChild(_loc3_);
            _loc3_.setPrize(_loc4_[_loc6_]);
            _loc6_++;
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

