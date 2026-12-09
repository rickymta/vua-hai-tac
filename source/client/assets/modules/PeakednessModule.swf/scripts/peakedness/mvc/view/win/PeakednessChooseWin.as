package peakedness.mvc.view.win
{
   import flash.display.MovieClip;
   import game.events.PageNavigatorEvent;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import util.Globalization;
   
   public class PeakednessChooseWin extends UISprite
   {
      
      public var chooseBtnList:Array;
      
      public var getBtnList:Array;
      
      public var diotList:Array;
      
      public var flag_succedList:Array;
      
      public var flag_failList:Array;
      
      public var flag_lockList:Array;
      
      public var listData:Object;
      
      public var btn_page:PageNavigator;
      
      public var isHavePointReward:Boolean;
      
      public var diot_b_List:Array;
      
      private var tipList:Array;
      
      private var starList:Array;
      
      private var _diot:UISkin;
      
      private var _diot_b:UISkin;
      
      private var arrowList:Array;
      
      public function PeakednessChooseWin()
      {
         super();
         this.initUI();
      }
      
      private function initUI() : void
      {
         var _loc8_:UISprite = null;
         var _loc9_:UISkin = null;
         var _loc10_:UISprite = null;
         var _loc11_:ImgButton = null;
         var _loc12_:UISkin = null;
         var _loc13_:MovieClip = null;
         var _loc14_:UISprite = null;
         var _loc15_:Label = null;
         var _loc16_:UISprite = null;
         this.chooseBtnList = new Array();
         this.getBtnList = [];
         this.diotList = [];
         this.diot_b_List = [];
         this.flag_succedList = [];
         this.flag_failList = [];
         this.flag_lockList = [];
         this.tipList = [];
         this.starList = [];
         this.arrowList = [];
         var _loc1_:Array = [151,347,522,704,882,1046];
         var _loc2_:Array = [253,104,274,111,267,98];
         var _loc3_:Array = [Globalization.getString("peakedness.42"),Globalization.getString("peakedness.43"),Globalization.getString("peakedness.44"),Globalization.getString("peakedness.45"),Globalization.getString("peakedness.46"),Globalization.getString("peakedness.47"),Globalization.getString("peakedness.48"),Globalization.getString("peakedness.49"),Globalization.getString("peakedness.50"),Globalization.getString("peakedness.51"),Globalization.getString("peakedness.52"),Globalization.getString("peakedness.53")];
         this._diot = UIManager.getUISkin("icon_diot");
         this.addChild(this._diot);
         this._diot_b = UIManager.getUISkin("img_diot_b");
         this.addChild(this._diot_b);
         this._diot.x = this._diot_b.x = 1180;
         this._diot.y = this._diot_b.y = 247;
         this.addChild(this._diot_b);
         var _loc4_:Array = [263,463,631,824,988];
         var _loc5_:Array = [314,253,314,255,302];
         var _loc6_:int = 0;
         while(_loc6_ < 5)
         {
            _loc8_ = new UISprite();
            _loc9_ = UIManager.getUISkin("icon_diot");
            _loc8_.addChild(_loc9_);
            _loc9_.x = _loc6_ % 2 == 0 ? 0 : -7;
            _loc9_.y = _loc6_ % 2 == 0 ? 0 : -10;
            _loc9_ = UIManager.getUISkin("icon_diot");
            _loc8_.addChild(_loc9_);
            _loc9_.x = _loc6_ % 2 == 0 ? 30 : 19;
            _loc9_.y = _loc6_ % 2 == 0 ? -20 : 12;
            _loc9_ = UIManager.getUISkin("icon_diot");
            _loc8_.addChild(_loc9_);
            _loc9_.x = _loc6_ % 2 == 0 ? 54 : 43;
            _loc9_.y = _loc6_ % 2 == 0 ? -40 : 35;
            _loc9_ = UIManager.getUISkin("icon_diot");
            _loc8_.addChild(_loc9_);
            _loc9_.x = _loc6_ % 2 == 0 ? 80 : 62;
            _loc9_.y = _loc6_ % 2 == 0 ? -61 : 58;
            this.addChild(_loc8_);
            _loc8_.x = _loc4_[_loc6_];
            _loc8_.y = _loc5_[_loc6_];
            this.diotList.push(_loc8_);
            _loc10_ = new UISprite();
            _loc9_ = UIManager.getUISkin("img_diot_b");
            _loc10_.addChild(_loc9_);
            _loc9_.x = _loc6_ % 2 == 0 ? 0 : -7;
            _loc9_.y = _loc6_ % 2 == 0 ? 0 : -10;
            _loc9_ = UIManager.getUISkin("img_diot_b");
            _loc10_.addChild(_loc9_);
            _loc9_.x = _loc6_ % 2 == 0 ? 30 : 19;
            _loc9_.y = _loc6_ % 2 == 0 ? -20 : 12;
            _loc9_ = UIManager.getUISkin("img_diot_b");
            _loc10_.addChild(_loc9_);
            _loc9_.x = _loc6_ % 2 == 0 ? 54 : 43;
            _loc9_.y = _loc6_ % 2 == 0 ? -40 : 35;
            _loc9_ = UIManager.getUISkin("img_diot_b");
            _loc10_.addChild(_loc9_);
            _loc9_.x = _loc6_ % 2 == 0 ? 80 : 62;
            _loc9_.y = _loc6_ % 2 == 0 ? -61 : 58;
            this.addChild(_loc10_);
            _loc10_.x = _loc4_[_loc6_];
            _loc10_.y = _loc5_[_loc6_];
            this.diot_b_List.push(_loc10_);
            _loc6_++;
         }
         var _loc7_:int = 0;
         while(_loc7_ < 12)
         {
            _loc11_ = new ImgButton(UIManager.getMultiUISkin("level_" + (_loc7_ + 1)));
            this.addChild(_loc11_);
            _loc11_.name = "level_" + _loc7_;
            this.chooseBtnList.push(_loc11_);
            _loc11_.x = _loc1_[_loc7_ % 6];
            _loc11_.y = _loc2_[_loc7_ % 6];
            _loc13_ = AssetManager.getMc("flag_giftMC");
            _loc13_.x = 50;
            _loc13_.y = -30;
            _loc11_.addChild(_loc13_);
            _loc13_.visible = false;
            this.getBtnList.push(_loc13_);
            _loc13_ = AssetManager.getMc("copy.BlueArrowEffects");
            _loc13_.x = 80;
            _loc13_.y = 30;
            _loc11_.addChild(_loc13_);
            this.arrowList.push(_loc13_);
            _loc12_ = UIManager.getUISkin("flag_fail");
            _loc12_.x = 35;
            _loc12_.y = 50;
            _loc12_.visible = false;
            _loc11_.addChild(_loc12_);
            this.flag_failList.push(_loc12_);
            _loc12_ = UIManager.getUISkin("flag_succed");
            _loc12_.x = 35;
            _loc12_.y = 50;
            _loc12_.visible = false;
            _loc11_.addChild(_loc12_);
            this.flag_succedList.push(_loc12_);
            _loc14_ = new UISprite();
            _loc14_.graphics.beginFill(16777215,0);
            _loc14_.graphics.drawRect(0,0,105,105);
            _loc14_.graphics.endFill();
            _loc14_.setToolTip(Globalization.getString("peakedness.41"));
            this.addChild(_loc14_);
            _loc14_.x = _loc1_[_loc7_ % 6] + 25;
            _loc14_.y = _loc2_[_loc7_ % 6] + 45;
            this.tipList.push(_loc14_);
            _loc12_ = UIManager.getUISkin("icon_lock");
            _loc12_.x = 50;
            _loc12_.y = 65;
            _loc12_.visible = false;
            _loc11_.addChild(_loc12_);
            this.flag_lockList.push(_loc12_);
            _loc12_ = UIManager.getUISkin("copy_chooser_bg");
            _loc12_.x = 40;
            _loc12_.y = 135;
            _loc12_.width = 70;
            _loc11_.addChild(_loc12_);
            _loc15_ = new Label(_loc3_[_loc7_],TextFormatLib.format_0xebce82_12px);
            _loc15_.x = _loc12_.x + (_loc12_.width - _loc15_.textWidth) / 2;
            _loc15_.y = _loc12_.y + 4;
            _loc11_.addChild(_loc15_);
            _loc16_ = new UISprite();
            _loc12_ = UIManager.getUISkin("flag_star");
            _loc12_.smoothing = true;
            _loc12_.scaleX = _loc12_.scaleY = 0.7;
            _loc12_.x = 24;
            _loc12_.y = 165;
            _loc16_.addChild(_loc12_);
            _loc12_ = UIManager.getUISkin("flag_star");
            _loc12_.smoothing = true;
            _loc12_.scaleX = _loc12_.scaleY = 0.7;
            _loc12_.x = 24 * 2;
            _loc12_.y = 165;
            _loc16_.addChild(_loc12_);
            _loc12_ = UIManager.getUISkin("flag_star");
            _loc12_.smoothing = true;
            _loc12_.scaleX = _loc12_.scaleY = 0.7;
            _loc12_.x = 24 * 3;
            _loc12_.y = 165;
            _loc16_.addChild(_loc12_);
            _loc12_ = UIManager.getUISkin("flag_star");
            _loc12_.smoothing = true;
            _loc12_.scaleX = _loc12_.scaleY = 0.7;
            _loc12_.x = 24 * 4;
            _loc12_.y = 165;
            _loc16_.addChild(_loc12_);
            _loc11_.addChild(_loc16_);
            this.starList.push(_loc16_);
            _loc7_++;
         }
         this.btn_page = addChild(new PageNavigator()) as PageNavigator;
         this.btn_page.x = 592;
         this.btn_page.y = 557;
         this.btn_page.init(1,2);
         this.btn_page.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePageHandler);
      }
      
      protected function changePageHandler(param1:PageNavigatorEvent) : void
      {
         this.freshData(this.listData);
      }
      
      public function freshData(param1:Object) : void
      {
         var _loc4_:Object = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:Object = null;
         var _loc9_:UISprite = null;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc2_:int = (this.btn_page.currentPage - 1) * 6;
         var _loc3_:int = this.btn_page.currentPage * 6;
         if(param1)
         {
            _loc4_ = param1;
            this.listData = _loc4_;
            this.resetButtonState();
            _loc5_ = _loc2_;
            while(_loc5_ < _loc3_)
            {
               (this.chooseBtnList[_loc5_] as ImgButton).visible = true;
               (this.tipList[_loc5_] as UISprite).visible = true;
               (this.flag_lockList[_loc5_] as UISkin).visible = true;
               _loc5_++;
            }
            _loc6_ = 0;
            while(_loc6_ < 12)
            {
               _loc8_ = _loc4_[_loc6_ + 1];
               if(_loc8_.hasFinished == 0)
               {
                  this.isHavePointReward = false;
                  (this.chooseBtnList[_loc6_] as ImgButton).mouseEnabled = true;
                  (this.arrowList[_loc6_] as MovieClip).visible = true;
                  (this.tipList[_loc6_] as UISprite).visible = false;
                  (this.flag_lockList[_loc6_] as UISkin).visible = false;
                  (this.getBtnList[_loc6_] as MovieClip).visible = false;
                  (this.flag_succedList[_loc6_] as UISkin).visible = false;
                  (this.flag_failList[_loc6_] as UISkin).visible = false;
                  (this.chooseBtnList[_loc6_] as ImgButton).setToolTip(Globalization.getString("peakedness.56"));
                  break;
               }
               if(_loc8_.hasFinished == 1)
               {
                  _loc9_ = this.starList[_loc6_];
                  _loc9_.visible = true;
                  _loc10_ = int(_loc8_.difficult);
                  _loc11_ = 0;
                  while(_loc11_ < _loc9_.numChildren)
                  {
                     _loc9_.getChildAt(_loc11_).filters = [FilterLib.enbaleFilter];
                     if(_loc11_ < _loc10_)
                     {
                        _loc9_.getChildAt(_loc11_).filters = null;
                     }
                     _loc11_++;
                  }
                  if(_loc8_.hasGotReward != 1)
                  {
                     this.isHavePointReward = true;
                     (this.flag_succedList[_loc6_] as UISkin).visible = true;
                     (this.flag_failList[_loc6_] as UISkin).visible = false;
                     (this.getBtnList[_loc6_] as MovieClip).visible = true;
                     (this.chooseBtnList[_loc6_] as ImgButton).mouseEnabled = true;
                     (this.arrowList[_loc6_] as MovieClip).visible = false;
                     (this.flag_lockList[_loc6_] as UISkin).visible = false;
                     (this.chooseBtnList[_loc6_] as ImgButton).setToolTip(Globalization.getString("peakedness.57"));
                     (this.tipList[_loc6_] as UISprite).visible = false;
                     break;
                  }
                  this.isHavePointReward = false;
                  (this.flag_succedList[_loc6_] as UISkin).visible = true;
                  (this.getBtnList[_loc6_] as MovieClip).visible = false;
                  (this.flag_failList[_loc6_] as UISkin).visible = false;
                  (this.chooseBtnList[_loc6_] as ImgButton).mouseEnabled = false;
                  (this.arrowList[_loc6_] as MovieClip).visible = false;
                  (this.flag_lockList[_loc6_] as UISkin).visible = false;
                  (this.tipList[_loc6_] as UISprite).setTipText(Globalization.getString("peakedness.57"));
               }
               else if(_loc8_.hasFinished == -1)
               {
                  (this.flag_succedList[_loc6_] as UISkin).visible = false;
                  (this.flag_failList[_loc6_] as UISkin).visible = true;
                  (this.tipList[_loc6_] as UISprite).visible = false;
                  (this.chooseBtnList[_loc6_] as ImgButton).setToolTip(Globalization.getString("peakedness.56"));
                  (this.chooseBtnList[_loc6_] as ImgButton).mouseEnabled = true;
                  (this.arrowList[_loc6_] as MovieClip).visible = true;
                  (this.getBtnList[_loc6_] as MovieClip).visible = false;
                  (this.flag_lockList[_loc6_] as UISkin).visible = false;
                  break;
               }
               _loc6_++;
            }
            _loc7_ = 0;
            while(_loc7_ < Math.min(_loc6_ - _loc2_,5))
            {
               this.diot_b_List[_loc7_].visible = false;
               this.diotList[_loc7_].visible = true;
               _loc7_++;
            }
            this._diot.visible = _loc6_ >= 6 && this.btn_page.currentPage == 1;
            this._diot_b.visible = _loc6_ < 6 && this.btn_page.currentPage == 1;
         }
      }
      
      public function resetButtonState() : void
      {
         var _loc1_:int = 0;
         while(_loc1_ < 12)
         {
            this.chooseBtnList[_loc1_].visible = false;
            this.getBtnList[_loc1_].visible = false;
            this.flag_succedList[_loc1_].visible = false;
            this.flag_failList[_loc1_].visible = false;
            this.flag_lockList[_loc1_].visible = false;
            this.tipList[_loc1_].visible = false;
            this.starList[_loc1_].visible = false;
            this.arrowList[_loc1_].visible = false;
            this.chooseBtnList[_loc1_].mouseEnabled = false;
            this.tipList[_loc1_].setToolTip(Globalization.getString("peakedness.41"));
            _loc1_++;
         }
         var _loc2_:int = 0;
         while(_loc2_ < 5)
         {
            this.diotList[_loc2_].visible = false;
            this.diot_b_List[_loc2_].visible = true;
            _loc2_++;
         }
      }
      
      override public function dispose() : void
      {
         this.chooseBtnList = null;
         this.getBtnList = null;
         this.diotList = null;
         this.flag_succedList = null;
         this.flag_failList = null;
         this.flag_lockList = null;
         this.tipList = null;
         this.starList = null;
         this.arrowList = null;
         this.isHavePointReward = false;
         super.dispose();
      }
      
      public function setData(param1:Object) : void
      {
         var _loc3_:Object = null;
         var _loc2_:int = 0;
         for each(_loc3_ in param1)
         {
            if(!(_loc3_.hasFinished == 1 && _loc3_.hasGotReward == 1))
            {
               break;
            }
            _loc2_++;
         }
         this.btn_page.currentPage = _loc2_ < 6 ? 1 : 2;
         this.freshData(param1);
      }
   }
}

