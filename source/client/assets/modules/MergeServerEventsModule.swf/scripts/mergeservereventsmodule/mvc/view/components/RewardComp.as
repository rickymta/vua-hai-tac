package mergeservereventsmodule.mvc.view.components
{
   import flash.events.Event;
   import flash.text.TextField;
   import game.manager.UIManager;
   import mergeservereventsmodule.mvc.model.vo.RewardDataVO;
   import mergeservereventsmodule.mvc.utils.VectorUtilities;
   import mergeservereventsmodule.mvc.view.utils.GL;
   import mergeservereventsmodule.mvc.view.utils.TextStyle;
   import mergeservereventsmodule.mvc.view.utils.TextureName;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.scrollPane.ScrollPane;
   import util.Globalization;
   
   public class RewardComp extends UISprite
   {
      
      public static const REWARD_BTN:String = "rewardBTN";
      
      private var _rewardContent:UISprite;
      
      private var _rewardBTN:Button;
      
      private var _receivedY:Vector.<Number>;
      
      private var _rewardData:RewardDataVO;
      
      public function RewardComp(param1:RewardDataVO)
      {
         super();
         this._rewardData = param1;
         this._setup();
      }
      
      private function _setup() : void
      {
         if(stage)
         {
            this._initStage();
         }
         else
         {
            addEventListener(Event.ADDED_TO_STAGE,this._initStage);
         }
      }
      
      private function _initStage(param1:Event = null) : void
      {
         if(param1)
         {
            removeEventListener(Event.ADDED_TO_STAGE,this._initStage);
         }
         var _loc2_:UISkin = addChild(UIManager.getUISkin(TextureName.REWARD_BG)) as UISkin;
         _loc2_.setSize(450,148);
         this._setTitle();
         this._setReward();
         if(this._rewardData.received)
         {
            this._createRewardBTN();
         }
      }
      
      private function _setTitle() : void
      {
         var _loc1_:UISkin = null;
         var _loc2_:UISkin = null;
         var _loc3_:* = 0;
         var _loc4_:* = 0;
         _loc3_ = int(this._rewardData.titles.length - 1);
         while(_loc3_ > -1)
         {
            _loc1_ = addChild(UIManager.getUISkin(this._rewardData.titles[_loc3_][0])) as UISkin;
            _loc1_.x = this._rewardData.titles[_loc3_][1];
            _loc1_.y = this._rewardData.titles[_loc3_][2];
            _loc3_--;
         }
         if(this._rewardData.shorts)
         {
            _loc4_ = int(this._rewardData.shorts.length - 1);
            while(_loc4_ > -1)
            {
               _loc2_ = addChild(UIManager.getUISkin(TextureName.SPLIT_VERTICAL_SHORT)) as UISkin;
               _loc2_.x = this._rewardData.shorts[_loc4_][0];
               _loc2_.y = this._rewardData.shorts[_loc4_][1];
               _loc4_--;
            }
         }
      }
      
      private function _setReward() : void
      {
         var _loc5_:UISkin = null;
         var _loc6_:UISkin = null;
         var _loc8_:Vector.<UISprite> = null;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:Number = NaN;
         var _loc13_:int = 0;
         var _loc14_:Vector.<Number> = null;
         var _loc1_:ScrollPane = addChild(new ScrollPane(442,106)) as ScrollPane;
         _loc1_.x = 2;
         _loc1_.y = 32;
         _loc1_.alwaysHideScrollBar = this._rewardData.received;
         this._rewardContent = new UISprite();
         _loc1_.addToPane(this._rewardContent);
         var _loc2_:Array = this._rewardData.reward;
         var _loc3_:Vector.<RegExp> = VectorUtilities.getFixedRegExp([TextStyle.R_BR,TextStyle.R_SPAN_END,TextStyle.R_SPAN_6]);
         var _loc4_:Vector.<String> = VectorUtilities.getFixedString([TextStyle.BR,TextStyle.SPAN_END,TextStyle.CLASS]);
         var _loc7_:int = int(_loc2_.length);
         if(_loc7_)
         {
            _loc8_ = new Vector.<UISprite>(_loc7_,true);
            _loc10_ = int((_loc2_[0] as Array).length);
         }
         if(_loc10_ > 1)
         {
            _loc14_ = new Vector.<Number>(_loc10_ - 1,true);
         }
         _loc9_ = 0;
         while(_loc9_ < _loc7_)
         {
            _loc8_[_loc9_] = this._rewardContent.addChild(new UISprite()) as UISprite;
            _loc8_[_loc9_].x = this._rewardData.startX;
            _loc8_[_loc9_].y = this._rewardData.startY;
            _loc11_ = 0;
            while(_loc11_ < _loc10_)
            {
               if(_loc11_ == 0)
               {
                  _loc12_ = 0;
               }
               else
               {
                  _loc12_ += this._rewardData.colW[_loc11_ - 1];
                  if(_loc9_ == 0)
                  {
                     _loc14_[_loc11_ - 1] = _loc12_;
                  }
               }
               _loc8_[_loc9_].addChild(TextStyle.createFieldHTMLText(TextStyle.replaceStyle(_loc2_[_loc9_][_loc11_],_loc3_,_loc4_),this._rewardData.colW[_loc11_],0,_loc12_,0,this._rewardData.colCSS[_loc11_])) as TextField;
               _loc11_++;
            }
            if(_loc9_)
            {
               _loc5_ = this._rewardContent.addChildAt(UIManager.getUISkin(TextureName.SPLIT_HORIZONTAL),0) as UISkin;
               _loc5_.y = _loc8_[_loc9_ - 1].y + _loc8_[_loc9_ - 1].height + this._rewardData.splitHDown;
               _loc5_.setSize(440,2);
               _loc8_[_loc9_].y = _loc5_.y + this._rewardData.splitHTop;
            }
            if(this._rewardData.received)
            {
               if(this._receivedY == null)
               {
                  this._receivedY = new Vector.<Number>(_loc7_,true);
               }
               this._receivedY[_loc9_] = _loc8_[_loc9_].y - 10;
               if(_loc9_ < this._rewardData.last)
               {
                  this._createReceived(_loc9_);
               }
            }
            _loc9_++;
         }
         var _loc15_:Number = this._rewardContent.height + this._rewardData.splitVOffset;
         _loc13_ = 0;
         while(_loc13_ < _loc10_ - 1)
         {
            _loc6_ = UIManager.getUISkin(TextureName.SPLIT_VERTICAL);
            _loc6_.x = _loc14_[_loc13_];
            _loc6_.y = 6;
            _loc6_.setSize(2,_loc15_);
            this._rewardContent.addChildAt(_loc6_,0);
            _loc13_++;
         }
      }
      
      public function setReceived(param1:int, param2:int) : void
      {
         while(param1 < param2)
         {
            this._createReceived(param1);
            param1++;
         }
      }
      
      private function _createReceived(param1:int) : void
      {
         var _loc2_:UISkin = this._rewardContent.addChild(UIManager.getUISkin(TextureName.RECEIVED)) as UISkin;
         _loc2_.x = 370;
         _loc2_.y = this._receivedY[param1];
      }
      
      private function _createRewardBTN() : void
      {
         this._rewardBTN = addChild(new Button(Globalization.getString(GL.RECEIVE_REWARD),null,61,UIManager.getMultiUISkin(TextureName.BTN))) as Button;
         this._rewardBTN.x = 186;
         this._rewardBTN.y = 166;
         this._rewardBTN.name = REWARD_BTN;
         this._rewardBTN.setTextOffset(0,-2);
      }
      
      public function get rewardBTN() : Button
      {
         return this._rewardBTN;
      }
   }
}

