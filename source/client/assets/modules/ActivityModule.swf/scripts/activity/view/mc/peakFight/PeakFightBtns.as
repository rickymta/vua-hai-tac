package activity.view.mc.peakFight
{
   import flash.display.Sprite;
   import mmo.ui.control.button.Button;
   import util.Globalization;
   
   public class PeakFightBtns extends Sprite
   {
      
      public static var STATE_APPLY_1:int = 1;
      
      public static var STATE_APPLY_2:int = 2;
      
      public static var STATE_APPLY_3:int = 3;
      
      public static var STATE_APPLY_4:int = 4;
      
      public static const HIDE:String = "0";
      
      public static const SHOW:String = "1";
      
      public static const STATE_APPLY_5:int = 5;
      
      private var _btns:Array;
      
      public var rankRewardsBtn:Button;
      
      public var showWinnerBtn:Button;
      
      public var applyBtn:Button;
      
      public var applyState:uint;
      
      public var activityRuleBtn:Button;
      
      public var exhangeShopBtn:Button;
      
      private var _rrBtnTxt:String;
      
      private var _swBtnTxt:String;
      
      private var _a1BtnTxt:String;
      
      private var _a2BtnTxt:String;
      
      private var _a3BtnTxt:String;
      
      private var _curr_apply_state:int = 1;
      
      private var _arBtnTxt:String;
      
      private var _esBtnTxt:String;
      
      private var _actIsOverStr:String;
      
      private const BTN_INIT_X:Number = -140;
      
      private const BTN_INIT_Y:Number = 0;
      
      private const BTN_OFFSET_X:Number = 0;
      
      private const BTN_W:uint = 80;
      
      private var btnViewNums:int;
      
      public function PeakFightBtns()
      {
         super();
         this._btns = [];
         this.initBtnName();
         this.initUI();
      }
      
      private function initBtnName() : void
      {
         this._rrBtnTxt = Globalization.getString("PeakFightActivity.1");
         this._swBtnTxt = Globalization.getString("PeakFightActivity.2");
         this._a1BtnTxt = Globalization.getString("PeakFightActivity.3");
         this._arBtnTxt = Globalization.getString("PeakFightActivity.4");
         this._esBtnTxt = Globalization.getString("PeakFightActivity.5");
         this._actIsOverStr = Globalization.getString("ServiceChallenge.63");
         this._a2BtnTxt = Globalization.getString("PeakFightActivity.6");
         this._a3BtnTxt = Globalization.getString("PeakFightActivity.7");
      }
      
      private function initUI() : void
      {
         this.rankRewardsBtn = new Button(this._rrBtnTxt,null,this.BTN_W);
         this.rankRewardsBtn.name = SHOW;
         addChild(this.rankRewardsBtn);
         this.showWinnerBtn = new Button(this._swBtnTxt,null,this.BTN_W);
         this.showWinnerBtn.name = SHOW;
         addChild(this.showWinnerBtn);
         this.applyBtn = new Button(this._a1BtnTxt,null,this.BTN_W);
         this.applyBtn.name = SHOW;
         addChild(this.applyBtn);
         this.activityRuleBtn = new Button(this._arBtnTxt,null,this.BTN_W);
         this.activityRuleBtn.name = SHOW;
         addChild(this.activityRuleBtn);
         this.exhangeShopBtn = new Button(this._esBtnTxt,null,this.BTN_W);
         this.exhangeShopBtn.name = SHOW;
         addChild(this.exhangeShopBtn);
         this.pushBtnsToArr();
      }
      
      private function pushBtnsToArr() : void
      {
         if(this._btns.length)
         {
            this._btns = [];
         }
         this._btns = [this.rankRewardsBtn,this.showWinnerBtn,this.applyBtn,this.activityRuleBtn,this.exhangeShopBtn];
      }
      
      public function changeApplyBtnState(param1:int) : void
      {
         switch(param1)
         {
            case PeakFightBtns.STATE_APPLY_1:
               this._curr_apply_state = PeakFightBtns.STATE_APPLY_1;
               this.setBtn(this.applyBtn,this._a1BtnTxt,true);
               break;
            case PeakFightBtns.STATE_APPLY_2:
               this._curr_apply_state = PeakFightBtns.STATE_APPLY_2;
               this.setBtn(this.applyBtn,this._a2BtnTxt,true);
               break;
            case PeakFightBtns.STATE_APPLY_3:
               this._curr_apply_state = PeakFightBtns.STATE_APPLY_3;
               this.setBtn(this.applyBtn,this._a3BtnTxt,true);
               break;
            case PeakFightBtns.STATE_APPLY_4:
            case PeakFightBtns.STATE_APPLY_5:
         }
      }
      
      private function setBtn(param1:Button, param2:String, param3:Boolean, param4:Boolean = true) : void
      {
         param1.enabled = param3;
         param1.text = param2;
         param1.visible = param4;
      }
      
      public function updateBtns() : void
      {
         this.updateBtnsLoc();
      }
      
      private function updateBtnsLoc() : void
      {
         var _loc1_:Button = null;
         var _loc3_:int = 0;
         var _loc2_:Array = this.removeBtnFormArr();
         if(!_loc2_.length)
         {
            return;
         }
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc1_ = _loc2_[_loc4_] as Button;
            _loc1_.visible = true;
            if(_loc4_ > 0)
            {
               _loc1_.x = (_loc2_[_loc4_ - 1] as Button).x + (_loc2_[_loc4_ - 1] as Button).width;
            }
            else
            {
               _loc1_.x = this.BTN_INIT_X;
            }
            _loc1_.y = this.BTN_INIT_Y;
            _loc4_++;
         }
      }
      
      private function resetAllBtnVisible() : void
      {
         var _loc1_:Button = null;
         var _loc2_:int = 0;
         while(_loc2_ < this._btns.length)
         {
            _loc1_ = this._btns[_loc2_] as Button;
            _loc1_.visible = true;
            _loc2_++;
         }
      }
      
      public function removeBtnFormArr() : Array
      {
         var _loc1_:Button = null;
         var _loc2_:Array = [];
         var _loc3_:int = 0;
         while(_loc3_ < this._btns.length)
         {
            _loc1_ = this._btns[_loc3_] as Button;
            if(_loc1_.visible)
            {
               _loc2_.push(_loc1_);
            }
            _loc3_++;
         }
         this.btnViewNums = _loc2_.length;
         return _loc2_;
      }
      
      public function get viewBtnNum() : int
      {
         return this.btnViewNums;
      }
      
      public function removeBtns() : void
      {
         var _loc1_:int = int(this._btns.length);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            this._btns[_loc2_].parent && this._btns[_loc2_].parent.removeChild(this._btns[_loc2_]);
            _loc2_++;
         }
      }
      
      public function get curr_apply_state() : int
      {
         return this._curr_apply_state;
      }
      
      public function get btns() : Array
      {
         return this._btns;
      }
   }
}

