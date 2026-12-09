package display.warInfo
{
   import flash.events.TextEvent;
   import modelOfTW.OneBattleHistoryOfTW;
   import util.Globalization;
   import util.HTMLForTextField;
   
   public final class MyBattleListItem extends WarInfoListItem
   {
      
      public function MyBattleListItem()
      {
         super();
      }
      
      override public function setData(param1:Object, param2:Array = null) : void
      {
         var _loc5_:String = null;
         zhanBao.x = 170;
         var _loc3_:OneBattleHistoryOfTW = param1.msg as OneBattleHistoryOfTW;
         var _loc4_:String = _loc3_.appraisal;
         if(_loc3_.isExchanged)
         {
            _loc5_ = getAttackerDes(Globalization.getString("teamwar.3"));
         }
         else
         {
            _loc5_ = getAttackerDes(_loc3_.team1Name + " ");
         }
         this.msg = _loc3_;
         _loc5_ += ActionDes();
         if(!_loc3_.isExchanged)
         {
            _loc5_ += getDefenserDes(Globalization.getString("teamwar.3"));
         }
         else
         {
            _loc5_ += getDefenserDes(_loc3_.team2Name + " ");
         }
         if(_loc4_.toLowerCase() == "f")
         {
            _loc4_ = Globalization.getString("battle.13");
            _loc5_ += getFailResultDes(_loc4_);
         }
         else if(_loc4_ == "e")
         {
            _loc4_ = Globalization.getString("battle.13");
            _loc5_ += getFailResultDes(_loc4_);
         }
         else
         {
            _loc4_ = Globalization.getString("teamwar.4");
            _loc5_ += getWinResultDes(_loc4_);
         }
         label.htmlText = _loc5_;
         var _loc6_:String = "";
         _loc6_ = HTMLForTextField.getHerfTag("[" + Globalization.getString("teamwar.5") + "]  ","event:playRecord");
         this.zhanBao.htmlText = _loc6_;
         this.zhanBao.addEventListener(TextEvent.LINK,onPlayRecord);
      }
   }
}

