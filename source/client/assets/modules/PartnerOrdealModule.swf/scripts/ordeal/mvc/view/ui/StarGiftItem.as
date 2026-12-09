package ordeal.mvc.view.ui
{
   import flash.utils.Dictionary;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.page.BigPageNavigator;
   import ordeal.mvc.data.LevelInfo;
   import ordeal.mvc.data.RewardData;
   
   public class StarGiftItem extends UISprite
   {
      
      private static const SLOT_NUM_MAX:int = 4;
      
      private var _prizeBox:UIBox;
      
      private var _horPage:BigPageNavigator;
      
      private var _slotArr:Array = [];
      
      private var _prizeDataArr:Array = [];
      
      private var _index:int;
      
      private var _list:Array;
      
      private var _numContainer:UISprite;
      
      private var _id:String;
      
      private var _choose_bg:UISkin;
      
      public function StarGiftItem(param1:int)
      {
         super();
         this._index = param1;
         this.initUI();
         this.initNum();
      }
      
      public function get id() : String
      {
         return this._id;
      }
      
      private function initNum() : void
      {
         var _loc3_:RewardData = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:NumSprite = null;
         var _loc8_:UISkin = null;
         this._numContainer = new UISprite();
         this.addChild(this._numContainer);
         this._numContainer.y = 15;
         var _loc1_:Array = [0];
         var _loc2_:Array = LevelInfo.getInstance().bossStarRewards;
         for each(_loc3_ in _loc2_)
         {
            _loc1_.push(_loc3_.index);
            if(_loc3_.index == this.index)
            {
               _loc4_ = int(_loc1_.length);
               _loc5_ = _loc1_[_loc4_ - 2] + 1;
               _loc6_ = this.index;
               _loc7_ = new NumSprite(_loc5_);
               this._numContainer.addChild(_loc7_);
               if(_loc5_ < _loc6_)
               {
                  _loc8_ = UIManager.getUISkin("tf_diot");
                  _loc8_.x = _loc7_.width - 12;
                  this._numContainer.addChild(_loc8_);
                  _loc7_ = new NumSprite(_loc6_);
                  _loc7_.x = _loc8_.x + _loc8_.width - 12;
                  this._numContainer.addChild(_loc7_);
               }
               _loc8_ = UIManager.getUISkin("tf_starAward");
               _loc8_.x = _loc7_.x + _loc7_.width - 8;
               this._numContainer.addChild(_loc8_);
               return;
            }
         }
      }
      
      public function get index() : int
      {
         return this._index;
      }
      
      public function get list() : Array
      {
         return this._list;
      }
      
      private function initUI() : void
      {
         var _loc1_:UISkin = UIManager.getUISkin("bg_giftItem");
         _loc1_.setSize(382,65);
         _loc1_.x = -4;
         _loc1_.y = -8;
         this.addChild(_loc1_);
         this._choose_bg = UIManager.getUISkin("choose_giftItem");
         this._choose_bg.setSize(382,65);
         this._choose_bg.x = -4;
         this._choose_bg.y = -8;
         this.addChild(this._choose_bg);
         this._choose_bg.visible = false;
         _loc1_ = UIManager.getUISkin("black_bg3");
         _loc1_.setSize(257,56);
         _loc1_.x = 13 + 90;
         _loc1_.y = -2;
         this.addChild(_loc1_);
         this._prizeBox = new UIBox();
         this._prizeBox.rowSpace = 8;
         this.addChild(this._prizeBox);
         this._prizeBox.x = 13 + 90;
         this._prizeBox.y = 3;
         this._horPage = new BigPageNavigator(260,45,UIManager.getMultiUISkin("prizeLeftArrow"),UIManager.getMultiUISkin("prizeRightArrow"));
         this.addChild(this._horPage);
         this._horPage.x = 90;
         this._horPage.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChangeHandler);
      }
      
      protected function onPageChangeHandler(param1:PageNavigatorEvent) : void
      {
         this.updataPage(this._horPage.currentPage);
      }
      
      public function setData(param1:RewardData) : void
      {
         var _loc3_:String = null;
         var _loc4_:Object = null;
         var _loc2_:Dictionary = param1.list;
         this._id = param1.id;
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
         this._choose_bg.visible = true;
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

import game.manager.UIManager;
import mmo.ui.control.UISkin;
import mmo.ui.control.UISprite;

class NumSprite extends UISprite
{
   
   public function NumSprite(param1:int)
   {
      super();
      var _loc2_:Array = this.resolveNum(param1);
      this.initNumUI(_loc2_);
   }
   
   private function initNumUI(param1:Array) : void
   {
      var _loc3_:UISkin = null;
      var _loc2_:int = 0;
      while(_loc2_ < param1.length)
      {
         _loc3_ = UIManager.getUISkin("tf_num_" + param1[_loc2_]);
         _loc3_.x = this.width + (_loc2_ > 0 ? -12 : 0);
         this.addChild(_loc3_);
         _loc2_++;
      }
   }
   
   private function resolveNum(param1:int) : Array
   {
      var _loc2_:Array = new Array();
      do
      {
         _loc2_.push(param1 % 10);
      }
      while(int(param1 = param1 / 10));
      return _loc2_.reverse();
   }
}
