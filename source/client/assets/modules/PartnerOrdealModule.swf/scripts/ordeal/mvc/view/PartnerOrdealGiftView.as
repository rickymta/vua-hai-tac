package ordeal.mvc.view
{
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import ordeal.mvc.data.LevelInfo;
   import ordeal.mvc.data.RewardData;
   import ordeal.mvc.data.TrialLevelData;
   import ordeal.mvc.module.PertnerOrdealGiftMediator;
   import ordeal.mvc.view.ui.PertnerPrizeItem;
   import util.Globalization;
   
   public class PartnerOrdealGiftView extends PopUpWindow
   {
      
      public static const NAME:String = "ordeal.mvc.view.PartnerOrdealGiftView";
      
      private var _pItemList:Array;
      
      private var _scrollPane:ScrollPane;
      
      public function PartnerOrdealGiftView()
      {
         super(430,417,UIManager.getUISkin("expeditionWin"));
         setTitleImageData(UIManager.getUISkin("title_killAward").bitmapData);
         this.closeBtn.alpha = 0;
         this.initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.setSize(415,355);
         this.addChild(_loc1_);
         _loc1_.x = 8;
         _loc1_.y = 28;
         this._pItemList = [];
         this._scrollPane = new ScrollPane(410,335);
         this._scrollPane.x = 8;
         this._scrollPane.y = 36;
         this.addChild(this._scrollPane);
         this.initMediator();
         var _loc2_:Label = new Label(Globalization.getString("pertnerOrdeal.33"),TextFormatLib.gold_12px);
         this.addChild(_loc2_);
         _loc2_.x = 117;
         _loc2_.y = 390;
      }
      
      private function initEvent() : void
      {
      }
      
      public function setData(param1:Object) : void
      {
         var _loc3_:RewardData = null;
         var _loc4_:PertnerPrizeItem = null;
         var _loc2_:int = 0;
         for each(_loc3_ in param1)
         {
            _loc4_ = new PertnerPrizeItem(_loc2_);
            _loc4_.setData(_loc3_);
            this._scrollPane.addToPane(_loc4_);
            this._pItemList.push(_loc4_);
            _loc4_.x = 21 - 8;
            _loc4_.y = 90 * (4 - _loc2_) + 30;
            _loc2_++;
         }
      }
      
      public function initState(param1:Object) : void
      {
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc2_:int = int(param1.level);
         var _loc3_:TrialLevelData = LevelInfo.getInstance().pertnerData.trialLevels[_loc2_];
         var _loc4_:Array = _loc3_.rewards;
         var _loc5_:int = _loc3_.star;
         if(_loc3_.ispass == 1)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc5_)
            {
               this._pItemList[_loc6_].setState(true);
               _loc6_++;
            }
            _loc7_ = 0;
            while(_loc7_ < _loc4_.length)
            {
               this._pItemList[_loc4_[_loc7_] - 1].setState(false);
               _loc7_++;
            }
         }
      }
      
      private function initMediator() : void
      {
         AppFacade.instance.registerMediator(new PertnerOrdealGiftMediator(this));
      }
      
      private function removeMediator() : void
      {
         AppFacade.instance.removeMediator(PertnerOrdealGiftMediator.NAME);
      }
      
      override public function dispose() : void
      {
         this.removeMediator();
         super.dispose();
      }
      
      override public function get width() : Number
      {
         return 430;
      }
      
      override public function get height() : Number
      {
         return 417;
      }
   }
}

