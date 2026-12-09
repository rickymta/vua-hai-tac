package ordeal.mvc.view.ui
{
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   import game.data.MainData;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.page.BigPageNavigator;
   import ordeal.mvc.data.LevelInfo;
   import ordeal.mvc.data.RewardData;
   import util.Globalization;
   
   public class PertnerPrizeItem extends UISprite
   {
      
      private static const SLOT_NUM_MAX:int = 4;
      
      private var _prizeBox:UIBox;
      
      private var _horPage:BigPageNavigator;
      
      private var _slotArr:Array = [];
      
      private var _prizeDataArr:Array = [];
      
      private var _button:ImgButton;
      
      private var _index:int;
      
      private var _list:Array;
      
      private var _starSprite:UISprite;
      
      public function PertnerPrizeItem(param1:int)
      {
         super();
         this._index = param1;
         this.initUI();
      }
      
      private function initUI() : void
      {
         var _loc4_:UISkin = null;
         var _loc1_:UISkin = UIManager.getUISkin("bg_giftItem");
         _loc1_.setSize(382,71);
         _loc1_.x = -4;
         _loc1_.y = -10;
         this.addChild(_loc1_);
         this._starSprite = new UISprite();
         this.addChild(this._starSprite);
         var _loc2_:int = 0;
         while(_loc2_ <= this._index)
         {
            _loc4_ = UIManager.getUISkin("flag_star_1");
            this._starSprite.addChild(_loc4_);
            _loc4_.x = _loc2_ * _loc4_.width;
            _loc2_++;
         }
         var _loc3_:UISkin = UIManager.getUISkin("Award");
         _loc3_.x = this._starSprite.width;
         this._starSprite.addChild(_loc3_);
         this._starSprite.y = -28;
         _loc1_ = UIManager.getUISkin("black_bg3");
         _loc1_.setSize(289,62);
         _loc1_.x = 0;
         _loc1_.y = -5;
         this.addChild(_loc1_);
         this._prizeBox = new UIBox();
         this._prizeBox.rowSpace = 8;
         this.addChild(this._prizeBox);
         this._prizeBox.x = 13;
         this._prizeBox.y = 3;
         this._horPage = new BigPageNavigator(255,45,UIManager.getMultiUISkin("prizeLeftArrow"),UIManager.getMultiUISkin("prizeRightArrow"));
         this._horPage.x = 5;
         this.addChild(this._horPage);
         this._horPage.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChangeHandler);
         this._button = new ImgButton(UIManager.getMultiUISkin("btn_get"));
         this._button.x = 303;
         this._button.y = 11;
         this.addChild(this._button);
         this._button.enabled = false;
         this._button.addEventListener(MouseEvent.CLICK,this.onButtonHandler);
      }
      
      protected function onPageChangeHandler(param1:PageNavigatorEvent) : void
      {
         this.updataPage(this._horPage.currentPage);
      }
      
      protected function onButtonHandler(param1:MouseEvent) : void
      {
         this.checkBag();
      }
      
      private function checkBag() : void
      {
         var _loc2_:Object = null;
         var _loc3_:Object = null;
         var _loc1_:Array = [];
         if(this._list)
         {
            for each(_loc2_ in this._list)
            {
               _loc3_ = new Object();
               _loc3_.itemTempId = _loc2_.itemId;
               _loc3_.num = int(_loc2_.num);
               if(_loc2_.itemId != LevelInfo.BELLYFLAG && _loc2_.itemId != LevelInfo.TRIALFLAG)
               {
                  _loc1_.push(_loc3_);
               }
            }
         }
         if(MainData.getInstance().userData.belly_num >= LevelInfo.MAX_BELLY)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString(""),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(MainData.getInstance().bagData.userBag.checkBagIsFull(_loc1_))
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("peakedness.54"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.CS_PERTNERORDEAL_GET_BOSS_GIFT,this._index);
      }
      
      public function setData(param1:RewardData) : void
      {
         var _loc3_:String = null;
         var _loc4_:Object = null;
         var _loc2_:Dictionary = param1.list;
         this._list = [];
         this._list.push({
            "itemId":LevelInfo.BELLYFLAG,
            "num":param1.bellyNum
         },{
            "itemId":LevelInfo.TRIALFLAG,
            "num":param1.trialNum
         });
         for(_loc3_ in _loc2_)
         {
            _loc4_ = new Object();
            _loc4_.itemId = _loc3_;
            _loc4_.num = _loc2_[_loc3_];
            this._list.push(_loc4_);
         }
         this._horPage.init(1,Math.ceil(this._list.length / SLOT_NUM_MAX));
         this.updataPage(this._horPage.currentPage);
      }
      
      public function setState(param1:Boolean) : void
      {
         this._button.enabled = param1;
      }
      
      private function updataPage(param1:uint) : void
      {
         var _loc5_:PrizeContent = null;
         this._prizeBox.clearAllChild(this._prizeBox);
         var _loc2_:int = (param1 - 1) * SLOT_NUM_MAX;
         var _loc3_:int = Math.min(param1 * SLOT_NUM_MAX,this._list.length);
         var _loc4_:int = _loc2_;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = new PrizeContent();
            _loc5_.setItem(this._list[_loc4_]);
            this._prizeBox.addChild(_loc5_);
            _loc4_++;
         }
      }
   }
}

