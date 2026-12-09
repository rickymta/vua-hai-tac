package kingPeakRank.mvc.view
{
   import game.data.serviceChallenge.PeakFightState;
   import game.manager.UIManager;
   import game.modules.activity.view.mc.prize.PromotePrizeItem;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class KingPeakPrizeWin extends PopUpWindow
   {
      
      public static const NAME:String = "kingPeakRank.mvc.view.KingPeakPrizeWin";
      
      public static const WIDTH:int = 652;
      
      public static const HEIGHT:int = 510;
      
      public static const PRIZE_MAX_NUM:int = 8;
      
      public var prizeTab:TabPane;
      
      public var selectBg:UISkin;
      
      public var prizePane:ScrollPane;
      
      public var prizeItemBox:UISprite;
      
      private var prizeRankLabel:Label;
      
      private var getPrizeBtn:Button;
      
      private var _prizeBarList:Vector.<PromotePrizeItem>;
      
      public function KingPeakPrizeWin()
      {
         var _loc7_:PromotePrizeItem = null;
         super(WIDTH,HEIGHT);
         this.isLive = false;
         this.setTitleImageData(UIManager.getUISkin("kingPeakPrizeTitle").bitmapData,-15);
         var _loc1_:UISkin = UIManager.getUISkin("intro_small_bg");
         _loc1_.setSize(630,380);
         _loc1_.x = 6;
         _loc1_.y = 23;
         pane.addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc2_.x = 120;
         _loc2_.y = 27;
         pane.addChild(_loc2_);
         var _loc3_:Label = new Label(Globalization.getString("peakFightRank.64"),TextFormatLib.format_0xc9a359_12px,null,true);
         _loc3_.x = 6;
         _loc3_.y = 28;
         _loc3_.width = 120;
         _loc3_.autoSize = "center";
         pane.addChild(_loc3_);
         var _loc4_:Label = new Label(Globalization.getString("ServiceChallenge.52"),TextFormatLib.format_0xc9a359_12px,null,true);
         _loc4_.x = 126;
         _loc4_.y = 28;
         _loc4_.width = 480;
         _loc4_.autoSize = "center";
         pane.addChild(_loc4_);
         this.selectBg = UIManager.getUISkin("select_mask");
         this.selectBg.setSize(592,86);
         this.prizePane = new ScrollPane(612,336);
         this.prizePane.x = 16;
         this.prizePane.y = 57;
         pane.addChild(this.prizePane);
         this.prizeItemBox = new UISprite();
         this.prizePane.addToPane(this.prizeItemBox);
         var _loc5_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc5_.x = 80;
         _loc5_.y = 411;
         _loc5_.setSize(490,28);
         pane.addChild(_loc5_);
         this.prizeRankLabel = new Label(Globalization.getString("peakFightRank.47"),TextFormatLib.format_verdana_0xffed89_12px,null,true);
         this.prizeRankLabel.x = 80;
         this.prizeRankLabel.y = 415;
         this.prizeRankLabel.width = 490;
         this.prizeRankLabel.autoSize = "center";
         pane.addChild(this.prizeRankLabel);
         this._prizeBarList = new Vector.<PromotePrizeItem>();
         var _loc6_:int = 0;
         while(_loc6_ < PRIZE_MAX_NUM)
         {
            _loc7_ = new PromotePrizeItem(_loc6_ + 1,"peakFightPrize");
            this.prizeItemBox.addChild(_loc7_);
            this._prizeBarList.push(_loc7_);
            _loc6_++;
         }
         this.showHander = this.showHandler;
      }
      
      private function showHandler(param1:Object) : void
      {
         var _loc5_:PromotePrizeItem = null;
         var _loc2_:XML = PeakFightState.getXML();
         var _loc3_:Array = _loc2_.@strideNewPrize.split(",");
         var _loc4_:int = 0;
         while(_loc4_ < PRIZE_MAX_NUM)
         {
            _loc5_ = this._prizeBarList[_loc4_];
            _loc5_.y = _loc4_ * 87;
            _loc5_.setPrize(_loc3_[_loc4_],PRIZE_MAX_NUM - _loc4_);
            _loc4_++;
         }
      }
      
      override public function get posHeight() : Number
      {
         return HEIGHT;
      }
   }
}

