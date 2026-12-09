package WeekCardModule.views
{
   import WeekCardModule.mediators.WeekCardMediator;
   import WeekCardModule.proxys.vo.DataVO;
   import WeekCardModule.proxys.vo.RewardVO;
   import WeekCardModule.utils.GL;
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.items.ItemManager;
   import game.manager.UIManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.AppFacade;
   import mmo.ext.color.ColorLib;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   
   public class WeekCardWin extends PopUpWindow
   {
      
      private var _timeTxt:Label;
      
      private var _totalGoldText:Label;
      
      private var _totalGoldNumText:Label;
      
      private var _totalGold:int;
      
      private var _payGold:int;
      
      private var _isBuyed:Boolean;
      
      private var _needPayGoldLabel:GoldLabel;
      
      private var _daysLabel:Label;
      
      private var _days:int;
      
      private var _leftDays:int;
      
      public var rewardBtn:ImgButton;
      
      public var clickHandler:Function;
      
      public var price:int;
      
      private var _rewardIntroduceText:Label;
      
      private var _rewardComp:RewardComp;
      
      private var _payBtn:ImgButton;
      
      private var _costGoldComp:GoldLabel;
      
      private var _totalRewardIntroduce1:Label;
      
      private var _canBuyText:Label;
      
      private var _alreadyBoughtLabel:Label;
      
      private var _canRewardAfterBuy:Label;
      
      private var _alreadyRewardLabel:Label;
      
      private var _timeOutLabel:Label;
      
      private var _introduceSp:UISkin;
      
      private var _lastReward:Label;
      
      private var _isTime:Boolean;
      
      public function WeekCardWin()
      {
         var _loc1_:UISkin = UIManager.getUISkin("bg_weekCard");
         _loc1_.x = -85;
         super(788,446,_loc1_);
         this.isLive = false;
         this.allowDrag = true;
         this.setTitleImageData(UIManager.getUISkin("title_weekCard").bitmapData);
         var _loc2_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc2_.width = 511;
         _loc2_.height = 376;
         _loc2_.visible = false;
         pane.addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("andi");
         _loc3_.width = 461;
         _loc3_.height = 265;
         _loc3_.x = (pane.width - _loc3_.width) / 2;
         _loc3_.y = 90;
         pane.addChild(_loc3_);
         var _loc4_:Sprite = new Sprite();
         _loc4_.graphics.beginFill(0);
         _loc4_.graphics.drawRect(_loc3_.x + 2,_loc3_.y + 2,459,263);
         _loc4_.graphics.endFill();
         pane.addChild(_loc4_);
         _loc3_.mask = _loc4_;
         pane.x = 268 - 85;
         pane.y = 45;
         this._timeTxt = new Label(GL.START_TIME_STRING,TextFormatLib.format_0xffffff_14px,[FilterLib.glow_0x272727]);
         pane.addChild(this._timeTxt);
         this._introduceSp = UIManager.getUISkin("introduce_weekCard");
         this._introduceSp.x = (pane.width - this._introduceSp.width) / 2;
         this._introduceSp.y = 40;
         pane.addChild(this._introduceSp);
         this._rewardIntroduceText = new Label(GL.REWARD_INTRODUCE,TextFormatLib.format_0x64eefe_14px,[FilterLib.glow_0x272727]);
         this._rewardIntroduceText.x = 157;
         this._rewardIntroduceText.y = 105;
         pane.addChild(this._rewardIntroduceText);
         this._rewardComp = new RewardComp();
         pane.addChild(this._rewardComp);
         this.rewardBtn = new ImgButton(UIManager.getMultiUISkin("btn_weekCard"));
         this.rewardBtn.x = (pane.width - this.rewardBtn.width) / 2;
         this.rewardBtn.y = 185;
         this.rewardBtn.text = GL.REWARD;
         pane.addChild(this.rewardBtn);
         this._alreadyRewardLabel = new Label(GL.ALREADY_REWARD,TextFormatLib.format_0xff0000_14px,[FilterLib.glow_0x272727]);
         this._alreadyRewardLabel.x = (pane.width - this.rewardBtn.width) / 2 - 15;
         this._alreadyRewardLabel.y = 190;
         this._daysLabel = new Label("",TextFormatLib.format_0xff0000_14px,[FilterLib.glow_0x272727]);
         this._daysLabel.y = 214;
         pane.addChild(this._daysLabel);
         var _loc5_:UISkin = UIManager.getUISkin("split_line_weekCard");
         _loc5_.x = 43;
         _loc5_.y = 235;
         _loc5_.width = 425;
         pane.addChild(_loc5_);
         this._totalGoldNumText = new Label("",TextFormatLib.format_0xffffff_12px,[FilterLib.glow_0x272727_3px]);
         this._totalGoldNumText.x = 50;
         this._totalGoldNumText.y = 240;
         this._totalGoldText = new Label("",TextFormatLib.format_0xffffff_12px,[FilterLib.glow_0x272727]);
         this._totalGoldText.x = 65 + 65;
         this._totalGoldText.y = 265;
         this._payBtn = new ImgButton(UIManager.getMultiUISkin("btn_weekCard"));
         this._payBtn.x = this.rewardBtn.x + 65;
         this._payBtn.y = this._totalGoldText.y - 4;
         this._payBtn.text = GL.RECHARGE;
         this._costGoldComp = new GoldLabel();
         this._costGoldComp.x = this._payBtn.x + this._payBtn.width + 3;
         this._costGoldComp.y = this._payBtn.y + 5;
         this._canBuyText = new Label(GL.CAN_BUY_TEXT,TextFormatLib.format_0x00FF00_12px_s,[FilterLib.glow_0x272727]);
         this._canBuyText.x = this._totalGoldText.x;
         this._canBuyText.y = this._totalGoldText.y;
         this._totalRewardIntroduce1 = new Label(GL.REWARD_INTRODUCE_1,TextFormatLib.format_0xffffff_12px,[FilterLib.glow_0x272727]);
         this._totalRewardIntroduce1.multiline = true;
         this._totalRewardIntroduce1.x = 55;
         this._totalRewardIntroduce1.y = 288;
         pane.addChild(this._totalRewardIntroduce1);
         this._canRewardAfterBuy = new Label(GL.CAN_REWARD_AFTER_BUY,TextFormatLib.format_0xffffff_12px,[FilterLib.glow_0x272727]);
         this._canRewardAfterBuy.multiline = true;
         this._canRewardAfterBuy.x = this._totalRewardIntroduce1.x;
         this._canRewardAfterBuy.y = this._totalRewardIntroduce1.y;
         this._alreadyBoughtLabel = new Label(GL.ALREADY_BOUGHT,TextFormatLib.format_0x64eefe_14px,[FilterLib.glow_0x272727]);
         this._alreadyBoughtLabel.x = (pane.width - this._alreadyBoughtLabel.width) / 2;
         this._alreadyBoughtLabel.y = 260;
         this._lastReward = new Label(GL.LAST_REWARD,TextFormatLib.format_0x64eefe_14px,[FilterLib.glow_0x272727]);
         this._lastReward.x = 55;
         this._lastReward.y = this._alreadyBoughtLabel.y;
         this.updateWeekCardInfoByIsBuyed();
         this.initMediator();
         pane.addEventListener(MouseEvent.CLICK,this.clickHandler);
      }
      
      private function initMediator() : void
      {
         AppFacade.instance.registerMediator(new WeekCardMediator(this));
      }
      
      override protected function updatePos() : void
      {
         this.closeBtn.x = this.bg.width - closeBtn.width - 88;
         this.closeBtn.y = 8;
         this.lblTile.x = this.bg.width - lblTile.width >> 1;
      }
      
      override public function setTitleImageData(param1:BitmapData, param2:int = 0) : void
      {
         this.titleBmp.bitmapData = param1;
         this.titleBmp.x = ((this.bg.width - this.titleBmp.width) / 2 >> 0) + 35;
         this.titleBmp.y = param2 ? param2 : -17;
      }
      
      public function initWeekCardInfoByConfig(param1:DataVO) : void
      {
         this._days = param1.days;
         this.setTimeInfo(param1.eventTime,param1.inEventTime);
         this.setTotalGold(param1.needGold);
         this.initIntroduce(param1);
         this.price = param1.cost_gold;
         this._costGoldComp.text = String(param1.cost_gold);
         this._daysLabel.htmlText = StringUtil.substitute(GL.DAYS_TEXT,this._days,this._days);
         this.initRewardInfo(param1.rewardList);
         this.updateCompPos();
      }
      
      private function updateCompPos() : void
      {
         this._timeTxt.x = (pane.width - this._timeTxt.width) / 2 - 10;
         this._timeTxt.y = 20;
         this._rewardComp.x = (pane.width - this._rewardComp.width) / 2;
         this._rewardComp.y = 130;
      }
      
      private function initRewardInfo(param1:Vector.<RewardVO>) : void
      {
         var _loc4_:int = 0;
         var _loc5_:String = null;
         var _loc6_:int = 0;
         this._rewardComp.showRewards(param1);
         var _loc2_:int = int(param1.length);
         var _loc3_:String = "";
         var _loc7_:int = 0;
         while(_loc7_ < _loc2_)
         {
            _loc4_ = param1[_loc7_].id;
            _loc5_ = this.getItemNameByIDAndQuality(_loc4_);
            _loc6_ = param1[_loc7_].num;
            _loc3_ += _loc5_ + "<font color=\'#ff0000\'>" + "*" + _loc6_ * this._days + "</font>";
            if(_loc7_ < _loc2_ - 1)
            {
               _loc3_ += "、";
            }
            if(_loc7_ == 2)
            {
               _loc3_ += "\n";
            }
            _loc7_++;
         }
         this._canRewardAfterBuy.htmlText = GL.CAN_REWARD_AFTER_BUY + _loc3_;
         this._totalRewardIntroduce1.htmlText = GL.REWARD_INTRODUCE_1 + _loc3_;
      }
      
      private function getItemNameByIDAndQuality(param1:int) : String
      {
         var _loc3_:String = null;
         var _loc2_:* = ItemManager.getInstance().getItemTemplate(String(param1));
         switch(_loc2_.quality)
         {
            case 1:
               _loc3_ = MessageReceive.addColorId(_loc2_.name,MessageReceive.parseColor(ColorLib.white));
               break;
            case 2:
               _loc3_ = MessageReceive.addColorId(_loc2_.name,MessageReceive.parseColor(45056));
               break;
            case 3:
               _loc3_ = MessageReceive.addColorId(_loc2_.name,MessageReceive.parseColor(43263));
               break;
            case 4:
               _loc3_ = MessageReceive.addColorId(_loc2_.name,MessageReceive.parseColor(ColorLib.orange));
               break;
            case 5:
               _loc3_ = MessageReceive.addColorId(_loc2_.name,MessageReceive.parseColor(12255232));
               break;
            case 6:
               _loc3_ = MessageReceive.addColorId(_loc2_.name,MessageReceive.parseColor(16515327));
               break;
            case 7:
               _loc3_ = MessageReceive.addColorId(_loc2_.name,MessageReceive.parseColor(16739584));
         }
         return _loc3_;
      }
      
      public function showWeekCardInfoByRet(param1:Object) : void
      {
         this._payGold = param1.sum_gold;
         this.leftDays = param1.left;
         this.setPayGold(this._payGold);
         this.updateWeekCardInfoByIsBuyed(param1);
      }
      
      public function updateWeekCardInfoAfterReward() : void
      {
         if(this.rewardBtn.parent)
         {
            pane.removeChild(this.rewardBtn);
         }
         if(!this._alreadyRewardLabel.parent)
         {
            pane.addChild(this._alreadyRewardLabel);
         }
         --this.leftDays;
      }
      
      public function updateWeekCardInfoByIsBuyed(param1:Object = null) : void
      {
         if(!param1)
         {
            this._isBuyed = false;
         }
         else
         {
            this._isBuyed = param1.isbuyed;
         }
         if(this._isBuyed)
         {
            if(!param1.isrewarded)
            {
               if(!this.rewardBtn.parent)
               {
                  pane.addChild(this.rewardBtn);
               }
               if(this._alreadyRewardLabel.parent)
               {
                  pane.removeChild(this._alreadyRewardLabel);
               }
            }
            else
            {
               if(this.rewardBtn.parent)
               {
                  pane.removeChild(this.rewardBtn);
               }
               if(!this._alreadyRewardLabel.parent)
               {
                  pane.addChild(this._alreadyRewardLabel);
               }
            }
            if(!this._alreadyBoughtLabel.parent && this._isTime)
            {
               pane.addChild(this._alreadyBoughtLabel);
            }
            if(this._totalGoldNumText.parent)
            {
               pane.removeChild(this._totalGoldNumText);
               pane.removeChild(this._totalRewardIntroduce1);
            }
            if(this._canBuyText.parent)
            {
               pane.removeChild(this._canBuyText);
            }
            if(this._totalGoldText.parent)
            {
               pane.removeChild(this._totalGoldText);
            }
            if(this._payBtn.parent)
            {
               pane.removeChild(this._payBtn);
            }
            if(this._costGoldComp.parent)
            {
               pane.removeChild(this._costGoldComp);
            }
            if(this._lastReward.parent)
            {
               pane.removeChild(this._lastReward);
            }
            !this._canRewardAfterBuy.parent && pane.addChild(this._canRewardAfterBuy);
         }
         else
         {
            if(this._leftDays > 0)
            {
               if(!this._lastReward.parent)
               {
                  pane.addChild(this._lastReward);
               }
               if(this._totalGoldNumText.parent)
               {
                  pane.removeChild(this._totalGoldNumText);
               }
               if(this._payBtn.parent)
               {
                  pane.removeChild(this._payBtn);
                  pane.removeChild(this._costGoldComp);
               }
            }
            else
            {
               if(!this._totalGoldNumText.parent)
               {
                  pane.addChild(this._totalGoldNumText);
                  pane.addChild(this._totalRewardIntroduce1);
               }
               if(!this._payBtn.parent)
               {
                  pane.addChild(this._payBtn);
                  pane.addChild(this._costGoldComp);
               }
               if(this._payGold < this._totalGold)
               {
                  if(!pane.contains(this._totalGoldText))
                  {
                     pane.addChild(this._totalGoldText);
                     this._payBtn.text = GL.RECHARGE;
                  }
                  if(pane.contains(this._costGoldComp))
                  {
                     pane.removeChild(this._costGoldComp);
                  }
                  if(this._canBuyText.parent)
                  {
                     pane.removeChild(this._canBuyText);
                  }
               }
               else if(!pane.contains(this._canBuyText))
               {
                  pane.addChild(this._canBuyText);
                  this._payBtn.text = GL.BUY;
                  pane.addChild(this._costGoldComp);
               }
            }
            if(this._alreadyBoughtLabel.parent)
            {
               pane.removeChild(this._alreadyBoughtLabel);
            }
            if(this._alreadyRewardLabel.parent)
            {
               pane.removeChild(this._alreadyRewardLabel);
            }
         }
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
      }
      
      override public function close() : void
      {
         super.close();
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(WeekCardMediator.NAME);
      }
      
      public function setTimeInfo(param1:String, param2:Boolean) : void
      {
         this._isTime = param2;
         if(param2)
         {
            this._timeTxt.appendText(param1);
            if(this._introduceSp.y != 40)
            {
               this._introduceSp.y = 40;
            }
         }
         else
         {
            if(this._lastReward.parent)
            {
               pane.removeChild(this._lastReward);
            }
            if(!this._alreadyBoughtLabel.parent)
            {
               pane.addChild(this._alreadyBoughtLabel);
            }
            pane.removeChild(this._timeTxt);
            if(this._introduceSp.y != 22)
            {
               this._introduceSp.y = 22;
            }
         }
      }
      
      public function setTotalGold(param1:int) : void
      {
         if(this._totalGold != param1)
         {
            this._totalGold = param1;
            this.setGoldText();
         }
      }
      
      public function setPayGold(param1:int) : void
      {
         this._payGold = param1;
         this.setGoldText();
      }
      
      private function setGoldText() : void
      {
         this._totalGoldText.htmlText = StringUtil.substitute(GL.TOTAL_GOLD_TEXT,this._payGold,this._totalGold);
      }
      
      public function initIntroduce(param1:DataVO) : void
      {
         this._totalGoldNumText.htmlText = StringUtil.substitute(GL.ACTIVITY_INTRODUCE_0,param1.needGold);
      }
      
      public function set days(param1:int) : void
      {
         this._days = param1;
         this.setDaysLabel();
      }
      
      public function set leftDays(param1:int) : void
      {
         this._leftDays = param1;
         this.setDaysLabel();
      }
      
      public function get leftDays() : int
      {
         return this._leftDays;
      }
      
      public function setDaysLabel() : void
      {
         this._daysLabel.htmlText = StringUtil.substitute(GL.DAYS_TEXT,this._leftDays,this._days);
         this._daysLabel.x = (pane.width - this._daysLabel.width) / 2 - 15;
      }
      
      public function get payBtn() : ImgButton
      {
         return this._payBtn;
      }
      
      public function get isBuyed() : Boolean
      {
         return this._isBuyed;
      }
   }
}

