package game.modules.activity.view.win.prize
{
   import game.data.MainData;
   import game.manager.UIManager;
   import game.modules.activity.view.mc.ActivityRankPrizeUI;
   import game.xmlParsers.activity.prize.ActivityPrizeXmlManager;
   import game.xmlParsers.activity.prize.WorldTreePrizeData;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class StrongWorldPrizeWin extends PopUpWindow
   {
      
      public static const WIDTH:int = 640;
      
      public static const HEIGHT:int = 512;
      
      private var _prizeDamageUI:ActivityRankPrizeUI;
      
      public function StrongWorldPrizeWin()
      {
         super(WIDTH,HEIGHT);
         this.isLive = false;
         this.setTitleImageData(UIManager.getUISkin("stridePrizeTitle").bitmapData,-30);
         this._prizeDamageUI = new ActivityRankPrizeUI("intro_small_bg");
         this._prizeDamageUI.prizeTitle1.text = Globalization.getString("StrongWorldFight.23");
         this._prizeDamageUI.x = 3;
         this._prizeDamageUI.y = 20;
         this.onPrizeTabChange();
      }
      
      private function onPrizeTabChange() : void
      {
         var _loc1_:Array = null;
         var _loc2_:int = 0;
         var _loc3_:WorldTreePrizeData = null;
         _loc1_ = ActivityPrizeXmlManager.getStrongWorldRankInfo();
         this._prizeDamageUI.setPrizeData(_loc1_);
         pane.addChild(this._prizeDamageUI);
         var _loc4_:int = MainData.getInstance().userData.strongWorldFightRank;
         var _loc5_:String = "";
         if(_loc4_ <= 0)
         {
            _loc5_ = Globalization.getString("StrongWorldFight.12");
         }
         else
         {
            _loc5_ = StringUtil.substitute(Globalization.getString("activity.135"),_loc4_);
            for each(_loc3_ in _loc1_)
            {
               if(_loc3_.rankTop <= _loc4_ && _loc4_ <= _loc3_.rankBottom)
               {
                  _loc2_ = _loc3_.index;
                  break;
               }
            }
         }
         if(_loc2_ > 0)
         {
            this._prizeDamageUI.setRankHighBg(_loc2_);
         }
         this._prizeDamageUI.setRankText(_loc5_);
      }
      
      override public function get posHeight() : Number
      {
         return HEIGHT;
      }
   }
}

