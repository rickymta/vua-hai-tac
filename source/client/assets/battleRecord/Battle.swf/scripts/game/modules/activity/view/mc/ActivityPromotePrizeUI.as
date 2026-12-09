package game.modules.activity.view.mc
{
   import game.data.MainData;
   import game.manager.UIManager;
   import game.modules.activity.utils.ActivityUtils;
   import game.modules.activity.view.mc.prize.PromotePrizeItem;
   import mmo.ui.control.button.Button;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class ActivityPromotePrizeUI extends ActivityPrizeBaseUI
   {
      
      public var getPrizeBtn:Button;
      
      public function ActivityPromotePrizeUI(param1:String = "stridePrizeBg")
      {
         super(param1);
         this.getPrizeBtn = new Button(Globalization.getString("Gl.77"),null,80,UIManager.getMultiUISkin("button_big"));
         this.getPrizeBtn.x = ActivityUtils.PRIZE_WIN_WIDTH - this.getPrizeBtn.width >> 1;
         this.getPrizeBtn.y = 425;
         this.getPrizeBtn.enabled = false;
         this.addChild(this.getPrizeBtn);
      }
      
      override public function setPrizeData(param1:Object, param2:int = 0) : void
      {
         var _loc9_:PromotePrizeItem = null;
         var _loc3_:int = param1 as int;
         while(prizeItemBox.numChildren)
         {
            prizeItemBox.removeChildAt(0);
         }
         var _loc4_:int = MainData.getInstance().teamChallengeData.id;
         var _loc5_:Array = ActivityUtils.getTeamBattlePrizeIds(_loc4_,_loc3_);
         if(_loc5_ == null || _loc5_.length == 0)
         {
            return;
         }
         _loc5_.reverse();
         var _loc6_:int = int(_loc5_.length);
         var _loc7_:int = 0;
         while(_loc7_ < _loc6_)
         {
            if(prizeItemArr[_loc7_])
            {
               _loc9_ = prizeItemArr[_loc7_];
            }
            else
            {
               _loc9_ = new PromotePrizeItem(_loc7_ + 1);
               prizeItemArr.push(_loc9_);
            }
            _loc9_.setPrize(_loc5_[_loc7_],_loc6_ - _loc7_ + 1);
            _loc9_.y = _loc7_ * 86;
            prizeItemBox.addChild(_loc9_);
            _loc7_++;
         }
         var _loc8_:int = MainData.getInstance().teamChallengeData.arinaPrizeId;
         this.setRankHighBg(_loc5_.indexOf(String(_loc8_)));
      }
      
      override public function setRankHighBg(param1:int) : void
      {
         var _loc2_:Boolean = MainData.getInstance().teamChallengeData.isGetArenaPrize;
         if(param1 != -1)
         {
            prizeItemArr[param1].addChildAt(selectBg,1);
            prizeItemPane.nowUpdateUI();
            prizeItemPane.scrollTo(param1 / (prizeItemArr.length - 1));
            this.getPrizeBtn.enabled = !_loc2_;
            this.getPrizeBtn.text = _loc2_ ? Globalization.getString("openprize.9") : Globalization.getString("Gl.77");
            setRankText(StringUtil.substitute(Globalization.getString("ActiTeamChallenge.13"),ActivityUtils.getPrizeDesc(param1)));
         }
         else
         {
            selectBg.parent && selectBg.parent.removeChild(selectBg);
            prizeItemPane.scrollTo(0);
            this.getPrizeBtn.enabled = false;
            this.getPrizeBtn.text = Globalization.getString("Gl.77");
            setRankText(Globalization.getString("ActiTeamChallenge.11"));
         }
      }
   }
}

