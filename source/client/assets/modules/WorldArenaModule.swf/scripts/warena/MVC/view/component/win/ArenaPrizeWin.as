package warena.MVC.view.component.win
{
   import game.data.MainData;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.xmlParsers.activity.prize.WorldTreePrizeData;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   import warena.model.PrizeInfoOfArena;
   
   public class ArenaPrizeWin extends PopUpWindow
   {
      
      public static const NAME:String = "ArenaPrizeWin";
      
      public static const WIDTH:int = 640;
      
      public static const HEIGHT:int = 532;
      
      private var _prizeDamageUI:ArenaRankPrizeUI;
      
      public function ArenaPrizeWin()
      {
         super(WIDTH,HEIGHT);
         this.isLive = false;
         this.setTitleImageData(UIManager.getUISkin("stridePrizeTitle").bitmapData,-30);
         var _loc1_:UISkin = UIManager.getUISkin("tab_bg");
         _loc1_.width = 320;
         _loc1_.y = 6;
         pane.addChild(_loc1_);
         this._prizeDamageUI = new ArenaRankPrizeUI("intro_small_bg");
         this._prizeDamageUI.x = 3;
         this._prizeDamageUI.y = 40;
         this.init();
      }
      
      private function init() : void
      {
         var _loc1_:Array = null;
         var _loc2_:int = 0;
         var _loc3_:WorldTreePrizeData = null;
         var _loc4_:int = 0;
         var _loc5_:String = null;
         var _loc6_:int = 0;
         _loc1_ = this.getRewardList();
         this._prizeDamageUI.setPrizeData(_loc1_);
         pane.addChild(this._prizeDamageUI);
         _loc4_ = int(MainData.getInstance().guildData.guildboss_selfrank);
         _loc5_ = "";
         if(_loc4_ <= 0)
         {
            _loc5_ = Globalization.getString("warena.43");
         }
         else
         {
            _loc5_ = StringUtil.substitute(Globalization.getString("activity.135"),_loc4_);
            for each(_loc3_ in _loc1_)
            {
               if(_loc3_.rankTop <= _loc4_ && _loc4_ <= _loc3_.rankBottom)
               {
                  _loc2_ = int(_loc3_.index);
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
      
      private function getRewardList() : Array
      {
         var _loc8_:PrizeInfoOfArena = null;
         var _loc1_:XML = XmlManager.worldArenaReward;
         var _loc2_:Array = [];
         var _loc3_:int = _loc1_.children().length();
         var _loc4_:XML = null;
         var _loc5_:uint = 1;
         var _loc6_:int = int(MainData.getInstance().groupData.roleModle.level);
         var _loc7_:int = 0;
         while(_loc7_ < 30)
         {
            _loc8_ = new PrizeInfoOfArena();
            _loc4_ = _loc1_.children()[_loc7_];
            _loc8_.positon = _loc7_ + 1;
            _loc8_.beili = uint(_loc4_.@belly) * _loc5_;
            _loc8_.yueli = _loc4_.@jichuyueli * _loc6_ * _loc5_;
            _loc8_.weiwang = uint(_loc4_.@shengwang) * _loc5_;
            _loc8_.gold = uint(_loc4_.@gold);
            _loc8_.prizeItem = _loc4_.@items ? String(_loc4_.@items).split(",") : [];
            _loc2_.push(_loc8_);
            _loc7_++;
         }
         return _loc2_;
      }
      
      override public function get posHeight() : Number
      {
         return HEIGHT;
      }
   }
}

