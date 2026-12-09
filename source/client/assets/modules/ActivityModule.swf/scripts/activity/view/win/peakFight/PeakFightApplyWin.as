package activity.view.win.peakFight
{
   import activity.data.PeakFightGLData;
   import flash.events.Event;
   import game.data.MainData;
   import game.data.serviceChallenge.PeakFightState;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.RadioButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.ButtonEvent;
   import mmo.utils.CountTimer;
   import util.time.TimeManager;
   
   public class PeakFightApplyWin extends PopUpWindow
   {
      
      public static const W:int = 420;
      
      public static const H:int = 320;
      
      public static const NAME:String = "activity.view.win.peakFight.PeakFightApplyWin";
      
      public static const STATE_NORMAL:String = "normal";
      
      public static const STATE_SPECIAL:String = "special";
      
      private var _r1:RadioButton;
      
      private var _r2:RadioButton;
      
      private var _specialTxt_1:String;
      
      private var _normalTxt_2:String;
      
      public var applyBtn:Button;
      
      public var cancelBtn:Button;
      
      private var _applyTxt:String;
      
      private var _cancelTxt:String;
      
      private var _currApplyState:String;
      
      private var _count:CountTimer;
      
      private var _countLabel:Label;
      
      private var _countTxt:String;
      
      private var _applyInfoLabel:Label;
      
      private var _applyInfoTxt:String;
      
      private var _id:int;
      
      private var _xml:XML;
      
      private var _needNormalLab:Label;
      
      private var _needSpecialLab:Label;
      
      private var _alreadyLab:Label;
      
      private var _alreadyTxt:String;
      
      public var updateBattleInfoBtn:Button;
      
      private var _updateBattleTxt:String;
      
      private var _totalSpecialNum:int;
      
      public var isSignUp:Boolean;
      
      private var _updateBattleTimerLab:Label;
      
      private var _restNum:int;
      
      private var _applyNeedTxt_1:String;
      
      private var _item_special:Array;
      
      private var _item_normal:Array;
      
      private var _restSpecialApplyLabel:Label;
      
      private var _restSpecialTxt:String;
      
      private var _applyLabel_normal:Label;
      
      private var _applyLabel_special:Label;
      
      private var _updateBattle_cdTimer:CountTimer;
      
      public function PeakFightApplyWin()
      {
         super(W,H);
         this.isLive = false;
         this.initData();
         this.initUI();
      }
      
      private function initData() : void
      {
         this._id = MainData.getInstance().peakFightData.id;
         this._xml = PeakFightState.getXMLById(this._id);
         this._totalSpecialNum = this._xml.@stright_in_limit;
         this.initText();
      }
      
      private function initCount() : void
      {
         this._count = new CountTimer();
         this._count.addEventListener(CountTimer.EVENT_TIMER,this.countTimerHandler);
         this._count.addEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.countTimerOkHandler);
         var _loc1_:Number = Number(PeakFightState.getDateTime(this._xml.@signTime)[1]);
         var _loc2_:Number = 0;
         var _loc3_:Number = Number(TimeManager.getInstance().getTime());
         var _loc4_:Number = _loc1_ - _loc3_ - _loc2_;
         this._count.start(int(_loc4_ / 1000));
      }
      
      protected function countTimerOkHandler(param1:Event) : void
      {
         this._count.removeEventListener(CountTimer.EVENT_TIMER,this.countTimerHandler);
         this._count.removeEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.countTimerOkHandler);
         this._countLabel.text = this._countTxt + "00:00:00";
         this.applyBtn.enabled = false;
      }
      
      private function getItemInfo(param1:int, param2:int) : Label
      {
         var label:Label = null;
         var itemId:int = param1;
         var needNum:int = param2;
         var splitStr:Function = function():String
         {
            return "<font color=\'#FFFFFF\'>/</font>";
         };
         label = new Label("",TextFormatLib.format_verdana_0xff0000_12px,[FilterLib.glow_0x272727]);
         var currNum:int = this.getNumById(itemId);
         label.setText(currNum + "/" + needNum);
         if(this.compareItemNum(currNum,needNum))
         {
            label.htmlText = this.setTxtColor(2,currNum.toString()) + splitStr() + this.setTxtColor(2,needNum.toString());
         }
         else
         {
            label.htmlText = this.setTxtColor(1,currNum.toString()) + splitStr() + this.setTxtColor(2,needNum.toString());
         }
         return label;
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         this._restNum = param1.rest;
         this.isSignUp = param1.sign;
         this._restSpecialApplyLabel.htmlText = this.createSpecialInfoTxt(this._restSpecialTxt,this._restNum,this._totalSpecialNum,false);
         this.updateSpecialApplyLabelLoc();
         if(this.isSignUp)
         {
            this.applyOk();
         }
      }
      
      private function updateSpecialApplyLabelLoc() : void
      {
         this._restSpecialApplyLabel.x = (W - this._restSpecialApplyLabel.width) / 2;
         this._restSpecialApplyLabel.y = 115;
      }
      
      private function setTxtColor(param1:int, param2:String) : String
      {
         var _loc3_:String = null;
         if(param1 == 1)
         {
            _loc3_ = "<font color=\'#FF0000\'>" + param2 + "</font>";
         }
         else if(param1 == 2)
         {
            _loc3_ = "<font color=\'#00FF00\'>" + param2 + "</font>";
         }
         return _loc3_;
      }
      
      private function compareItemNum(param1:int, param2:int) : Boolean
      {
         return param1 >= param2 ? true : false;
      }
      
      protected function countTimerHandler(param1:Event) : void
      {
         if(this._count.nextTime < 0)
         {
            return;
         }
         this._countLabel.text = this._countTxt + this._count.nextTimeFormat;
      }
      
      private function initText() : void
      {
         this._specialTxt_1 = PeakFightGLData.apply_special_sign;
         this._normalTxt_2 = PeakFightGLData.apply_normal_sign;
         this._applyTxt = PeakFightGLData.sign_txt;
         this._cancelTxt = PeakFightGLData.cancle_txt;
         this._countTxt = PeakFightGLData.sign_counter_time;
         this._applyInfoTxt = PeakFightGLData.sign_update_val;
         this._applyNeedTxt_1 = PeakFightGLData.sign_use;
         this._alreadyTxt = PeakFightGLData.sign_ok;
         this._updateBattleTxt = PeakFightGLData.btn_update_battle_info;
         this._restSpecialTxt = PeakFightGLData.tip_rest_sign_num;
      }
      
      private function getHtmlNameByItemId(param1:int) : String
      {
         var _loc2_:IBasicInterface = ItemManager.getInstance().getItemTemplate(param1.toString());
         return "<font color=\"" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(_loc2_.quality)) + "\">" + _loc2_.name + "</font>";
      }
      
      private function initUI() : void
      {
         setTitleImageData(AssetManager.getImgData("peakFight_applyTitle"));
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.setSize(400,265);
         _loc1_.x = 10;
         _loc1_.y = 36;
         addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("descBorder");
         _loc2_.setSize(370,155);
         _loc2_.x = 25;
         _loc2_.y = 50;
         addChild(_loc2_);
         this.addBtn();
         this.initCount();
         this.addUpdateUI();
      }
      
      private function applyOk() : void
      {
         removeChild(this.applyBtn);
         this.applyBtn.dispose();
         removeChild(this.cancelBtn);
         this.cancelBtn.dispose();
         removeChild(this._applyInfoLabel);
         this._applyInfoLabel.dispose();
         var _loc1_:Boolean = Boolean(MainData.getInstance().peakFightData.isAdvanceSign);
         if(_loc1_)
         {
            this._r1.isCheck = true;
         }
         else
         {
            this._r2.isCheck = true;
         }
         this._r2.enabled = this._r1.enabled = false;
         this.updateBattleInfoBtn.visible = true;
         this._alreadyLab.visible = true;
         this._updateBattleTimerLab.visible = true;
      }
      
      private function addUpdateUI() : void
      {
         this.updateBattleInfoBtn = new Button(this._updateBattleTxt,null);
         addChild(this.updateBattleInfoBtn);
         this.updateBattleInfoBtn.x = (W - this.updateBattleInfoBtn.width) / 2;
         this.updateBattleInfoBtn.y = 235;
         this._alreadyLab = new Label(this._alreadyTxt,TextFormatLib.red_12px);
         addChild(this._alreadyLab);
         this._alreadyLab.x = (W - this._alreadyLab.width) / 2;
         this._alreadyLab.y = 210;
         this._updateBattleTimerLab = new Label("",TextFormatLib.red_12px);
         addChild(this._updateBattleTimerLab);
         this._updateBattleTimerLab.x = 278;
         this._updateBattleTimerLab.y = 243;
         this.updateBattleInfoBtn.visible = false;
         this._alreadyLab.visible = false;
         this._updateBattleTimerLab.visible = false;
      }
      
      private function addTrackUI() : void
      {
         var _loc1_:UISkin = UIManager.getUISkin("tab_up_smallbg");
         addChild(_loc1_);
         _loc1_.width = W - 50;
         _loc1_.height = 24;
         _loc1_.x = this._r1.x;
         _loc1_.y = this._r1.y;
         var _loc2_:UISkin = UIManager.getUISkin("tab_up_smallbg");
         addChild(_loc2_);
         _loc2_.width = W - 50;
         _loc2_.height = 24;
         _loc2_.x = this._r2.x;
         _loc2_.y = this._r2.y;
      }
      
      private function getNumById(param1:int) : int
      {
         return MainData.getInstance().bagData.userBag.numItems(param1);
      }
      
      public function isCanApply() : Boolean
      {
         var _loc3_:String = null;
         var _loc1_:Boolean = this.compareItemNum(this.getNumById(this._item_special[0]),this._item_special[1]);
         var _loc2_:Boolean = this.compareItemNum(this.getNumById(this._item_normal[0]),this._item_normal[1]);
         if(this._currApplyState == PeakFightApplyWin.STATE_NORMAL)
         {
            if(!_loc2_)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":PeakFightGLData.sign_fail,
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return false;
            }
            return _loc2_;
         }
         if(this._currApplyState == PeakFightApplyWin.STATE_SPECIAL)
         {
            if((_loc1_ && _loc2_) == false)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":PeakFightGLData.sign_fail,
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return false;
            }
            if(this._restNum <= 0)
            {
               _loc3_ = PeakFightGLData.not_sign_personOver;
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":_loc3_,
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return false;
            }
            return _loc1_ && _loc2_;
         }
         return false;
      }
      
      private function addBtn() : void
      {
         var lab_1:Label;
         var lab_2:Label;
         this._r1 = new RadioButton("",TextFormatLib.whiteRight_12px);
         addChild(this._r1);
         this._r1.x = 35;
         this._r1.y = 82;
         this._r1.isCheck = true;
         this._currApplyState = STATE_SPECIAL;
         this._applyLabel_special = new Label("",TextFormatLib.format_0xFFFFFF_s12px);
         this._applyLabel_special.x = 70;
         this._applyLabel_special.y = 70;
         this._applyLabel_special.htmlText = this._specialTxt_1;
         addChild(this._applyLabel_special);
         this._item_special = this._xml.@need_item_stright_in.split("|");
         this._item_normal = this._xml.@need_item_in.split("|");
         lab_1 = this.getItemInfo(this._item_special[0],this._item_special[1]);
         lab_2 = this.getItemInfo(this._item_normal[0],this._item_normal[1]);
         this._needSpecialLab = new Label("",TextFormatLib.format_0xFFFFFF_s12px);
         addChild(this._needSpecialLab);
         this._needSpecialLab.x = 70;
         this._needSpecialLab.y = 92;
         this._needSpecialLab.htmlText = this.createSpecialInfoTxt(this._applyNeedTxt_1,this._item_normal[0],this._item_normal[1]) + "、" + this.createSpecialInfoTxt("",this._item_special[0],this._item_special[1]);
         this._restSpecialApplyLabel = new Label("",TextFormatLib.format_0xFFFFFF_s12px);
         addChild(this._restSpecialApplyLabel);
         this._restSpecialApplyLabel.htmlText = this.createSpecialInfoTxt(this._restSpecialTxt,this._restNum,this._totalSpecialNum,false);
         this.updateSpecialApplyLabelLoc();
         this._r2 = new RadioButton("");
         addChild(this._r2);
         this._r2.x = this._r1.x;
         this._r2.y = 162;
         this._r1.gpName = this._r2.gpName = "selectApplyType";
         this._applyLabel_normal = new Label("",TextFormatLib.format_0xFFFFFF_s12px);
         this._applyLabel_normal.x = 70;
         this._applyLabel_normal.y = 149;
         this._applyLabel_normal.htmlText = this._normalTxt_2;
         addChild(this._applyLabel_normal);
         this._needSpecialLab = new Label("",TextFormatLib.format_0xFFFFFF_s12px);
         addChild(this._needSpecialLab);
         this._needSpecialLab.x = 70;
         this._needSpecialLab.y = 172;
         this._needSpecialLab.htmlText = this.createSpecialInfoTxt(this._applyNeedTxt_1,this._item_normal[0],this._item_normal[1]);
         this._r1.addEventListener(ButtonEvent.Button_turnOn,function():void
         {
            _currApplyState = STATE_SPECIAL;
         });
         this._r2.addEventListener(ButtonEvent.Button_turnOn,function():void
         {
            _currApplyState = STATE_NORMAL;
         });
         this.applyBtn = new Button(this._applyTxt,null,90);
         addChild(this.applyBtn);
         this.applyBtn.x = (W - this.applyBtn.width) * 0.5 - this.applyBtn.width * 0.7;
         this.applyBtn.y = 218;
         this.cancelBtn = new Button(this._cancelTxt,null,90);
         addChild(this.cancelBtn);
         this.cancelBtn.x = (W - this.cancelBtn.width) * 0.5 + this.cancelBtn.width * 0.7;
         this.cancelBtn.y = this.applyBtn.y;
         if(!this.checkTimeInSign())
         {
            this.applyBtn.enabled = false;
            this._r2.enabled = this._r1.enabled = false;
         }
         this._countLabel = new Label("",TextFormatLib.red_12px);
         this._countLabel.text = this._countTxt + "00:00:00";
         addChild(this._countLabel);
         this._countLabel.y = 273;
         this._countLabel.x = (W - this._countLabel.width) * 0.5;
         this._applyInfoLabel = new Label("",TextFormatLib.red_12px);
         addChild(this._applyInfoLabel);
         this._applyInfoLabel.text = this._applyInfoTxt;
         this._applyInfoLabel.x = (W - this._applyInfoLabel.width) * 0.5;
         this._applyInfoLabel.y = 251;
      }
      
      private function checkTimeInSign() : Boolean
      {
         var _loc1_:int = int(MainData.getInstance().peakFightData.id);
         var _loc2_:String = PeakFightState.getCurWholeProgressState(_loc1_);
         if(_loc2_ != PeakFightState.STATE_SIGN)
         {
            return false;
         }
         return true;
      }
      
      private function createSpecialInfoTxt(param1:String, param2:int, param3:int, param4:Boolean = true) : String
      {
         var _loc7_:String = null;
         var _loc8_:String = null;
         var _loc5_:String = "";
         var _loc6_:int = this.getNumById(param2);
         if(!param4)
         {
            _loc5_ = param1;
            _loc6_ = param2;
         }
         else
         {
            _loc5_ = param1 + this.getHtmlNameByItemId(param2);
         }
         if(_loc6_ >= param3)
         {
            _loc7_ = _loc6_ + "/" + param3;
            _loc8_ = "(" + _loc7_ + ")";
            _loc5_ += "<font color=\'#00FF00\'>" + _loc8_ + "</font>";
         }
         else
         {
            _loc7_ = _loc6_ + "/" + param3;
            _loc8_ = "(" + _loc7_ + ")";
            _loc5_ += "<font color=\'#FF0000\'>" + _loc8_ + "</font>";
         }
         return _loc5_;
      }
      
      private function handleRestStr(param1:String) : String
      {
         var _loc2_:Array = param1.split("{0}");
         return _loc2_[0] + "(" + this._restNum + "/" + this._totalSpecialNum + ")";
      }
      
      override public function close() : void
      {
         super.close();
         AppFacade.instance.sendNotification(NoticeConst.UPDATE_WORLDFIGHT_GETUSER_PEAKINFO);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(PeakFightApplyWin.NAME);
      }
      
      public function get currApplyState() : String
      {
         return this._currApplyState;
      }
      
      public function get updateBattleTimerLab() : Label
      {
         return this._updateBattleTimerLab;
      }
      
      public function set updateBattleTimerLab(param1:Label) : void
      {
         this._updateBattleTimerLab = param1;
      }
   }
}

