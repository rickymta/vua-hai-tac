package obt
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.town.MapId;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   import util.StringToDate;
   import util.openModule;
   import util.time.TimeManager;
   
   public class ObtActivityWindow extends PopUpWindow
   {
      
      private static const BTN_MAX:int = 8;
      
      private static const OPEN_FROM_ACTIVITY:Array = ["conquest","daimonapple"];
      
      private var _btnArr:Array = [];
      
      private var _actiDataArr:Array = [];
      
      private var _pageBtn:PageNavigator;
      
      private var _descLayer:Sprite;
      
      private var _openTimeLabel:Label;
      
      private var _limitLabel:Label;
      
      private var _ruleLabel:Label;
      
      private var _fastBtn:ImgButton;
      
      private var _endBtn:UISkin;
      
      private var _curSelBtn:ObtBtnMc;
      
      private var _curActivityName:String;
      
      private var _curTownId:int;
      
      public function ObtActivityWindow()
      {
         super(640,492,UIManager.getUISkin("blue_win_bg"));
         this.setTitleImageData(UIManager.getUISkin("ObtActivityTitle").bitmapData,-16);
         this.isLive = false;
         this.initUI();
      }
      
      override public function show(param1:Object) : void
      {
         this.initData();
      }
      
      private function initUI() : void
      {
         var _loc7_:ObtBtnMc = null;
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.setSize(150,440);
         _loc1_.x = 5;
         pane.addChild(_loc1_);
         var _loc2_:int = 0;
         while(_loc2_ < BTN_MAX)
         {
            _loc7_ = new ObtBtnMc();
            _loc7_.x = 12;
            _loc7_.y = 15 + _loc2_ * 45;
            _loc7_.clickHandler = this.clickBtnHandler;
            pane.addChild(_loc7_);
            this._btnArr.push(_loc7_);
            _loc2_++;
         }
         this._pageBtn = new PageNavigator();
         this._pageBtn.x = 29;
         this._pageBtn.y = 404;
         pane.addChild(this._pageBtn);
         this._pageBtn.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChange);
         this._descLayer = new Sprite();
         this._descLayer.x = 154;
         this._descLayer.y = -16;
         pane.addChild(this._descLayer);
         var _loc3_:UISkin = UIManager.getUISkin("ObtActivityBg");
         this._descLayer.addChild(_loc3_);
         var _loc4_:UISkin = UIManager.getUISkin("ObtActivityTime");
         _loc4_.x = 192;
         _loc4_.y = 168;
         this._descLayer.addChild(_loc4_);
         this._openTimeLabel = new Label("",TextFormatLib.format_0xFFFFFF_14px);
         this._openTimeLabel.y = 196;
         this._openTimeLabel.width = 465;
         this._openTimeLabel.autoSize = "center";
         this._descLayer.addChild(this._openTimeLabel);
         var _loc5_:UISkin = UIManager.getUISkin("ObtActivitySpace");
         _loc5_.x = 192;
         _loc5_.y = 224;
         this._descLayer.addChild(_loc5_);
         this._limitLabel = new Label("",TextFormatLib.format_verdana_0xffed89_12px);
         this._limitLabel.y = 256;
         this._limitLabel.width = 465;
         this._limitLabel.autoSize = "center";
         this._descLayer.addChild(this._limitLabel);
         var _loc6_:Label = new Label(Globalization.getString("LuckyLottery.15"),TextFormatLib.format_0x00FF00_12px);
         _loc6_.x = 50;
         _loc6_.y = 292;
         this._descLayer.addChild(_loc6_);
         this._ruleLabel = new Label("",TextFormatLib.format_0x00FF00_12px);
         this._ruleLabel.x = 120;
         this._ruleLabel.y = 292;
         this._ruleLabel.wordWrap = true;
         this._ruleLabel.width = 312;
         this._descLayer.addChild(this._ruleLabel);
         this._fastBtn = new ImgButton(UIManager.getMultiUISkin("ObtActivityBtn"));
         this._fastBtn.x = 172;
         this._fastBtn.y = 400;
         this._fastBtn.addEventListener(MouseEvent.CLICK,this.onFastClick);
         this._endBtn = UIManager.getUISkin("ObtActivityEndBtn");
         this._endBtn.x = 172;
         this._endBtn.y = 400;
      }
      
      private function onFastClick(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Boolean = false;
         if(!(OPEN_FROM_ACTIVITY.indexOf(this._curActivityName) != -1 && Boolean(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step21))))
         {
            if(this._curActivityName == "resbattle")
            {
               AppFacade.instance.sendNotification(NoticeConst.ENTER_WORLDRES_SELF);
            }
            else if(this._curActivityName == "goToTown")
            {
               _loc2_ = int(MapId.curMapId);
               _loc3_ = _loc2_ == this._curTownId;
               if(_loc3_)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("obtActicity.3")});
                  this.close();
                  return;
               }
               AppFacade.instance.sendNotification(NoticeConst.ENTER_TOWN,this._curTownId);
            }
            else
            {
               AppFacade.instance.sendNotification(NoticeConst.OBT_FAST_ENTER,this._curActivityName);
            }
            return;
         }
         switch(this._curActivityName)
         {
            case "conquest":
               openModule(ModuleName.MODULE_ACTIVITY,true,"serverChallenge");
               return;
            case "daimonapple":
               openModule(ModuleName.MODULE_ACTIVITY,true,"worldTree");
               return;
            default:
               return;
         }
      }
      
      private function onPageChange(param1:PageNavigatorEvent) : void
      {
         this.updateBtn();
      }
      
      private function initData() : void
      {
         var _loc6_:XML = null;
         var _loc7_:int = 0;
         var _loc8_:Number = NaN;
         var _loc9_:ObtActicityData = null;
         var _loc10_:Array = null;
         var _loc1_:XML = XmlManager.getXml("obtActivity");
         var _loc2_:Array = [];
         var _loc3_:Array = [];
         var _loc4_:Array = [];
         var _loc5_:Number = Number(TimeManager.getInstance().getTime());
         for each(_loc6_ in _loc1_.children())
         {
            _loc8_ = Number(StringToDate.parseTimeStrToDate(_loc6_.@disappearTime).time);
            if(_loc5_ <= _loc8_)
            {
               _loc9_ = new ObtActicityData();
               _loc9_.actiId = int(_loc6_.@id);
               _loc9_.actiShowName = String(_loc6_.@name);
               _loc9_.actiLimitDesc = String(_loc6_.@limitinfo);
               _loc9_.actiRuleDesc = String(_loc6_.@ruleinfo);
               _loc9_.showBtnTime = StringToDate.parseTimeStrToDate(_loc6_.@showtime).time;
               _loc9_.viewDescTime = StringToDate.parseTimeStrToDate(_loc6_.@viewTime).time;
               _loc10_ = String(_loc6_.@starEnd).split(",");
               _loc9_.startTime = StringToDate.parseTimeStrToDate(_loc10_[0]).time;
               _loc9_.endTime = StringToDate.parseTimeStrToDate(_loc10_[1]).time;
               _loc9_.actiTimeDesc = StringToDate.parseTimeString(_loc10_[0],true) + "--" + StringToDate.parseTimeString(_loc10_[1],true);
               _loc9_.fasterEnter = int(_loc6_.@door) == 1 ? true : false;
               _loc9_.activityName = String(_loc6_.@activityName);
               _loc9_.townId = int(_loc6_.@townId);
               if(_loc9_.startTime < _loc5_ && _loc5_ < _loc9_.endTime)
               {
                  this._actiDataArr.push(_loc9_);
               }
               else if(_loc9_.viewDescTime < _loc5_)
               {
                  _loc3_.push(_loc9_);
               }
               else if(_loc9_.showBtnTime < _loc5_)
               {
                  _loc2_.push(_loc9_);
               }
               else if(_loc9_.endTime < _loc5_)
               {
                  _loc4_.push(_loc9_);
               }
            }
         }
         this._actiDataArr = this._actiDataArr.concat(_loc3_);
         this._actiDataArr = this._actiDataArr.concat(_loc2_);
         this._actiDataArr = this._actiDataArr.concat(_loc4_);
         _loc7_ = int(this._actiDataArr.length);
         this._pageBtn.totalPage = Math.ceil(_loc7_ / BTN_MAX);
         this.updateBtn();
      }
      
      private function updateBtn() : void
      {
         var _loc5_:ObtBtnMc = null;
         var _loc6_:ObtActicityData = null;
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = false;
         var _loc1_:int = int(this._pageBtn.currentPage);
         var _loc2_:int = (_loc1_ - 1) * BTN_MAX;
         var _loc3_:int = _loc1_ * BTN_MAX;
         var _loc4_:Number = Number(TimeManager.getInstance().getTime());
         while(_loc2_ < _loc3_)
         {
            _loc5_ = this._btnArr[_loc2_ % BTN_MAX];
            _loc6_ = this._actiDataArr[_loc2_];
            if(_loc6_)
            {
               _loc7_ = Boolean(_loc6_.showBtnTime < _loc4_);
               _loc8_ = Boolean(_loc6_.startTime < _loc4_ && _loc4_ < _loc6_.endTime);
               _loc5_.setState(_loc6_.actiId,_loc6_.actiShowName,_loc6_.actiTimeDesc,_loc7_,_loc8_);
               pane.addChild(_loc5_);
            }
            else
            {
               _loc5_.parent && _loc5_.parent.removeChild(_loc5_);
            }
            _loc2_++;
         }
         this.setSelBtn(this._btnArr[0]);
         this.clickBtnHandler(this._btnArr[0].id);
      }
      
      private function clickBtnHandler(param1:int) : void
      {
         var _loc4_:Number = NaN;
         var _loc2_:ObtBtnMc = this.getObtBtnMcById(param1);
         if(!_loc2_)
         {
            return;
         }
         var _loc3_:ObtActicityData = this.getObtDataById(param1);
         if(!_loc3_)
         {
            return;
         }
         this.setSelBtn(_loc2_);
         this._openTimeLabel.text = _loc3_.actiTimeDesc;
         this._limitLabel.htmlText = _loc3_.actiLimitDesc.replace(/\\n/g,"\n");
         this._ruleLabel.text = _loc3_.actiRuleDesc.replace(/\\n/g,"\n");
         if(_loc3_.fasterEnter)
         {
            _loc4_ = Number(TimeManager.getInstance().getTime());
            if(_loc4_ < _loc3_.endTime)
            {
               this._descLayer.addChild(this._fastBtn);
               this._endBtn.parent && this._endBtn.parent.removeChild(this._endBtn);
            }
            else
            {
               this._descLayer.addChild(this._endBtn);
               this._fastBtn.parent && this._fastBtn.parent.removeChild(this._fastBtn);
            }
         }
         else
         {
            this._fastBtn.parent && this._fastBtn.parent.removeChild(this._fastBtn);
            this._endBtn.parent && this._endBtn.parent.removeChild(this._endBtn);
         }
         this._curActivityName = _loc3_.activityName;
         this._curTownId = _loc3_.townId;
      }
      
      private function getObtDataById(param1:int) : ObtActicityData
      {
         var _loc2_:ObtActicityData = null;
         for each(_loc2_ in this._actiDataArr)
         {
            if(_loc2_.actiId == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      private function getObtBtnMcById(param1:int) : ObtBtnMc
      {
         var _loc2_:ObtBtnMc = null;
         for each(_loc2_ in this._btnArr)
         {
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      private function setSelBtn(param1:ObtBtnMc) : void
      {
         if(this._curSelBtn)
         {
            this._curSelBtn.isSelect = false;
         }
         this._curSelBtn = param1;
         this._curSelBtn.isSelect = true;
      }
   }
}

