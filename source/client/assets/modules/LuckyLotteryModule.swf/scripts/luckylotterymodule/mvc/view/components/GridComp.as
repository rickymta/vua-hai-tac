package luckylotterymodule.mvc.view.components
{
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.slot.PrizeSlot;
   
   public class GridComp extends UISprite
   {
      
      public function GridComp(param1:String, param2:int, param3:String, param4:String, param5:Object)
      {
         super();
         var _loc6_:PrizeSlot = addChild(new PrizeSlot()) as PrizeSlot;
         _loc6_.x = 11;
         _loc6_.y = 11;
         _loc6_.setDataLuckyLottery(param2,param3,param4,param5);
         addChild(UIManager.getUISkin(param1)) as UISkin;
      }
   }
}

