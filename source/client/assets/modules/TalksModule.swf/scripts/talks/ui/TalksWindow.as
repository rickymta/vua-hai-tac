package talks.ui
{
   import flash.display.Stage;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.Timer;
   import flash.utils.setTimeout;
   import game.data.MainData;
   import game.data.group.HeroDataUtil;
   import game.events.PageNavigatorEvent;
   import game.items.ItemManager;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.xmlParsers.talksEvent.TalkEvent;
   import game.xmlParsers.user.VIPData;
   import game.xmlParsers.user.VIPManager;
   import mmo.Core;
   import mmo.ui.container.Icon;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.CheckBox;
   import mmo.ui.control.infoMC.IconInfoMC;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import talks.events.TalkEventEvt;
   import talks.mediator.TalksMediator;
   import talks.proxy.TalkUIShowDataModel;
   import talks.proxy.TalksInfoModel;
   import talks.proxy.TalksModuleProxy;
   import util.Globalization;
   
   public class TalksWindow extends PopUpWindow
   {
      
      public static const REFRESH_ANIMATION_END:String = "REFRESH_ANIMATION_END";
      
      private const DELAY:uint = 1000;
      
      private var _ui:TalksUI = null;
      
      private var _talksInfoModel:TalksInfoModel = null;
      
      private var timer1:Timer = null;
      
      private var timer2:Timer = null;
      
      private var timer3:Timer = null;
      
      private var timers:Array = null;
      
      private var _isRegisterOver:Boolean = false;
      
      private var thisStage:Stage = null;
      
      private var talk_type:int = 0;
      
      private var _refreshAllFlag:Boolean = false;
      
      private var _refreshAllByGoldUtilHero:Boolean = false;
      
      private var ctdAwardName:String = "";
      
      public const showNumPerPage:uint = 7;
      
      private var mouseKey:int;
      
      private var mouseFrm:int = 6;
      
      private var mousebmpKey:String = "talkmouse1";
      
      private var _botRefreshUI:UISkin;
      
      public var botRefreshing:Boolean;
      
      public function TalksWindow()
      {
         var _loc1_:CtrlTalk = null;
         var _loc2_:CtrlPartner = null;
         super(610,490);
         this.isLive = false;
         this.setTitleImageData(UIManager.getUISkin("title_talk").bitmapData);
         this._ui = new TalksUI();
         addChild(this._ui);
         for each(_loc1_ in this._ui.talkUIRefArr)
         {
            _loc1_.addEventListener(TalkEventEvt.REFRESH,this.onRefresh);
            _loc1_.addEventListener(TalkEventEvt.TALK,this.onTalk);
         }
         this._ui.cboxAllRefresh.addEventListener(MouseEvent.CLICK,this.onCboxAllRefreshHeroClick);
         this._ui.btnAllRefresh.addEventListener(MouseEvent.CLICK,this.onBtnAllRefreshClick);
         this._ui.btnFreeRefresh.addEventListener(MouseEvent.CLICK,this.onBtnFreeFreshClick);
         this._ui.ctd.lblAward.addEventListener(MouseEvent.MOUSE_MOVE,this.onMouseMoveHandle);
         this._ui.ctd.lblAward.addEventListener(MouseEvent.ROLL_OUT,this.onRollOutHandle);
         this._ui.ctd.addEventListener(MouseEvent.CLICK,this.onctdClickHandle);
         for each(_loc2_ in this._ui.ctrlPartners)
         {
            _loc2_.ico.addEventListener(MouseEvent.CLICK,this.onPartnerClick);
         }
         this.timer1 = new TalkTimer(1,this.DELAY,1);
         this.timer2 = new TalkTimer(2,this.DELAY,1);
         this.timer3 = new TalkTimer(3,this.DELAY,1);
         this.timer1.addEventListener(TimerEvent.TIMER_COMPLETE,this.onTimeComplete);
         this.timer2.addEventListener(TimerEvent.TIMER_COMPLETE,this.onTimeComplete);
         this.timer3.addEventListener(TimerEvent.TIMER_COMPLETE,this.onTimeComplete);
         this.timers = new Array();
         this.timers.push(this.timer1);
         this.timers.push(this.timer2);
         this.timers.push(this.timer3);
         this._ui.botRefreshHeroCheckBox.addEventListener(MouseEvent.CLICK,this.onBtnAllRefreshHeroClick);
         this._ui.botRefreshPrestigeCheckBox.addEventListener(MouseEvent.CLICK,this.onBtnAllRefreshPrestigeClick);
         this._ui.botRefreshGoldCheckBox.addEventListener(MouseEvent.CLICK,this.onBtnAllRefreshGoldClick);
         this.ui.pageNav.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChange);
         AppFacade.instance.registerMediator(new TalksMediator(this));
      }
      
      public function get refreshAllFlag() : Boolean
      {
         return this._refreshAllFlag;
      }
      
      public function set refreshAllFlag(param1:Boolean) : void
      {
         this._refreshAllFlag = param1;
      }
      
      private function onPartnerClick(param1:MouseEvent) : void
      {
         var _loc2_:CtrlPartner = (param1.target as Icon).parent as CtrlPartner;
         var _loc3_:ModuleParams = new ModuleParams(ModuleName.module_heroInfoModule,ModuleParams.act_Open);
         _loc3_.isCenter = true;
         _loc3_.isModel = false;
         _loc3_.data = _loc2_.id;
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc3_);
      }
      
      private function onBtnFreeFreshClick(param1:MouseEvent) : void
      {
         var costGold:int = 0;
         var event:MouseEvent = param1;
         var vipLevel:int = int(MainData.getInstance().userData.vip);
         if(vipLevel == 7 || vipLevel == 8)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("talks.7")});
            return;
         }
         costGold = int(VIPManager.instance.getVIPDataByVIP(MainData.getInstance().userData.vip).getFreeFreshGold());
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("talks.8"),costGold),function():void
         {
            if(MainData.getInstance().userData.gold_num < costGold)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("talks.9")});
            }
            else
            {
               AppFacade.instance.sendNotification(NoticeConst.CS_TALKS_OPENFREEMODE);
            }
         },null,0,true);
      }
      
      private function onPageChange(param1:PageNavigatorEvent) : void
      {
         dispatchEvent(param1);
      }
      
      private function onMouseMoveHandle(param1:MouseEvent) : void
      {
         if(this.ctdAwardName == "itemId")
         {
            IconInfoMC.show(new Point(this.stage.mouseX + 5,this.stage.mouseY + 5),0);
         }
      }
      
      private function onRollOutHandle(param1:MouseEvent) : void
      {
         if(this.ctdAwardName == "itemId")
         {
            IconInfoMC.hide();
         }
      }
      
      override public function close() : void
      {
         super.close();
         this._refreshAllByGoldUtilHero = false;
         this.ui.setAllCtrlsVisible(false);
      }
      
      public function set talksInfoModel(param1:TalksInfoModel) : void
      {
         this._talksInfoModel = param1;
      }
      
      public function get isRegisterOver() : Boolean
      {
         return this._isRegisterOver;
      }
      
      public function set isRegisterOver(param1:Boolean) : void
      {
         this._isRegisterOver = param1;
      }
      
      public function get ui() : TalksUI
      {
         return this._ui;
      }
      
      public function setCtdInfo(param1:TalkEvent, param2:String) : void
      {
         this.ctdAwardName = param1.awards[0].name;
         if(this.ctdAwardName == "itemId")
         {
            IconInfoMC.setContent(ItemManager.getInstance().getItemTemplate(param1.awards[0].value));
         }
         this._ui.ctd.visible = true;
         this.runMouse();
         this._ui.ctd.lblTitle.text = param1.eventName;
         this._ui.ctd.lblAward.text = param2;
         this._ui.ctd.ico.setData(UrlManager.getTalkEventUrl(param1.ico));
         this._ui.ctd.lblDes.text = param1.detail;
         this.stage.addEventListener(MouseEvent.CLICK,this.onOutctdClick);
         if(!this.thisStage)
         {
            this.thisStage = this.stage;
         }
      }
      
      public function setHeroHeads(param1:Array, param2:int) : void
      {
         var _loc6_:int = 0;
         var _loc7_:CtrlPartner = null;
         var _loc8_:String = null;
         this.ui.pageNav.currentPage = param2;
         this.ui.pageNav.totalPage = param1.length % this.showNumPerPage == 0 ? uint(param1.length / this.showNumPerPage) : uint((param1.length / this.showNumPerPage >> 0) + 1);
         var _loc3_:uint = this.showNumPerPage;
         var _loc4_:uint = (param2 - 1) * this.showNumPerPage;
         if(param2 >= this.ui.pageNav.totalPage)
         {
            _loc3_ = param1.length - (param2 - 1) * this.showNumPerPage;
            param2 = int(this.ui.pageNav.totalPage);
         }
         var _loc5_:uint = 0;
         while(_loc5_ < _loc3_)
         {
            _loc6_ = int(param1[_loc4_]);
            _loc8_ = UrlManager.getHeroUrl(HeroDataUtil.indexHeroBigHeadImgBytid(_loc6_));
            _loc7_ = this.ui.ctrlPartners[_loc5_];
            _loc7_.ico.setData(_loc8_);
            _loc7_.id = _loc6_;
            _loc7_.talkHideHead.visible = false;
            _loc7_.ico.visible = true;
            _loc7_.setQualityBg(HeroDataUtil.indexHeroQualityColor(_loc6_));
            _loc7_.addEventListener(MouseEvent.MOUSE_OVER,this.onPartnerMouseOver);
            _loc7_.addEventListener(MouseEvent.MOUSE_OUT,this.onPartnerMouseOut);
            _loc4_++;
            _loc5_++;
         }
         while(_loc5_ < this.showNumPerPage)
         {
            _loc7_ = this.ui.ctrlPartners[_loc5_];
            _loc7_.talkHideHead.visible = true;
            _loc7_.ico.visible = false;
            _loc7_.selected_general.visible = false;
            _loc7_.removeEventListener(MouseEvent.MOUSE_OVER,this.onPartnerMouseOver);
            _loc7_.removeEventListener(MouseEvent.MOUSE_OUT,this.onPartnerMouseOut);
            _loc5_++;
         }
      }
      
      private function onPartnerMouseOut(param1:MouseEvent) : void
      {
         param1.currentTarget.selected_general.visible = false;
      }
      
      private function onPartnerMouseOver(param1:MouseEvent) : void
      {
         param1.currentTarget.selected_general.visible = true;
      }
      
      public function setTalksUI() : void
      {
         var winNum:int;
         var talkWin:Object = null;
         var key:String = null;
         var vd:VIPData = null;
         var p:TalksModuleProxy = AppFacade.instance.retrieveProxy(TalksModuleProxy.NAME) as TalksModuleProxy;
         this._ui.txtResidueTimes.text = this._talksInfoModel.talkTimes.toString() + "/" + XmlManager.topLimit.elements().(@id == 3)[0].@topLimit;
         this._ui.dayAdd.text = StringUtil.substitute(Globalization.getString("talks.36"),p.talkTotalTimes);
         talkWin = this._talksInfoModel.talkEventMap;
         MainData.getInstance().exitTipsData.talkCount = this._talksInfoModel.talkTimes;
         this._ui.lblRefreshTimes.text = this._talksInfoModel.refreshTimes.toString() + "/" + p.refreshTotalTimes;
         if(p.refreshTotalTimes == 0)
         {
            this.ui.lblNoLimit.visible = true;
            this.ui.lblRefreshTimes.visible = false;
         }
         else
         {
            this.ui.lblNoLimit.visible = false;
            this.ui.lblRefreshTimes.visible = true;
         }
         this.closeAllTalkUI();
         winNum = 0;
         for(key in talkWin)
         {
            CtrlTalk(this._ui.getTalkUIByWinId(uint(key))).setTalkContent(talkWin[key]);
            winNum++;
         }
         vd = VIPManager.instance.getVIPDataByVIP(MainData.getInstance().userData.vip);
         if(vd.canAllFreshTalks())
         {
            this.ui.btnAllRefresh.visible = true;
            this.ui.lblGold.text = (p.GOLD * winNum).toString();
            this.ui.text_bg_21.visible = false;
            this.ui.text_bg_long.visible = true;
            this.ui.cboxAllRefreshTextContainer.x = 170;
            this.ui.talkRefreshTimesTextContainer.x = 365;
            this.ui.talkRefreshTimesTextContainer.y = 399;
            this.ui.btnAllRefresh.x = 325;
            this.ui.btnAllRefresh.y = 430;
         }
         else
         {
            this.ui.btnAllRefresh.visible = false;
            this.ui.cboxAllRefreshTextContainer.visible = false;
            this.ui.text_bg_21.visible = true;
            this.ui.text_bg_21.y = 416;
            this.ui.talkRefreshTimesTextContainer.x = 285;
            this.ui.talkRefreshTimesTextContainer.y = 419;
            this.ui.text_bg_long.visible = false;
         }
         if(vd.getFreeFreshGold() > 0)
         {
            this.ui.btnFreeRefresh.visible = true;
            this.ui.btnFreeRefresh.x = 365;
            this.ui.btnFreeRefresh.y = 430;
            this.ui.btnAllRefresh.x = 280;
            this.ui.btnAllRefresh.y = 430;
         }
         else if(MainData.getInstance().userData.vip == 7)
         {
            this.ui.btnFreeRefresh.visible = false;
            this.ui.btnFreeRefresh.x = 498;
            this.ui.btnFreeRefresh.y = 413;
         }
         else if(MainData.getInstance().userData.vip == 8)
         {
            this.ui.btnFreeRefresh.visible = true;
            this.ui.btnFreeRefresh.x = 365;
            this.ui.btnFreeRefresh.y = 430;
            this.ui.btnAllRefresh.x = 280;
            this.ui.btnAllRefresh.y = 430;
         }
         else
         {
            this.ui.btnFreeRefresh.visible = false;
         }
         if(p.talksInfoModel.openFreeMode)
         {
            this.setOpenFreeModeUI();
         }
      }
      
      public function setOpenFreeModeUI() : void
      {
         this.ui.btnFreeRefresh.visible = false;
         this.ui.cboxAllRefreshTextContainer.visible = false;
         this.ui.btnAllRefresh.visible = true;
         this.ui.btnAllRefresh.enabled = !this.botRefreshing;
         this.ui.btnAllRefresh.x = 330;
         this.ui.btnAllRefresh.y = 430;
         this.ui.text_bg_long.visible = false;
         this.ui.text_bg_21.visible = true;
         this.ui.text_bg_21.y = 395;
         this.ui.talkRefreshTimesTextContainer.x = 287;
         this.ui.talkRefreshTimesTextContainer.y = 398;
      }
      
      public function playAnimationRefresh(param1:int) : void
      {
         var _loc2_:CtrlTalk = this._ui.getTalkUIByWinId(param1);
         _loc2_.mcTalkRefresh.visible = true;
         _loc2_.mcTalkRefreshOver.visible = false;
         _loc2_.mcTalkRefresh.play();
         _loc2_.mcRingLight70.visible = false;
         _loc2_.mcRingLight70.stop();
         _loc2_.ico.visible = false;
         _loc2_.btnRefresh.enabled = false;
         _loc2_.btnTalk.enabled = false;
         _loc2_.cc.lblTitle.visible = false;
         _loc2_.lblRewardDes.visible = false;
      }
      
      public function startStopAnimationRefresh(param1:int, param2:TalkUIShowDataModel, param3:int = 0) : void
      {
         this.talk_type = param3;
         var _loc4_:Timer = this.timers[param1 - 1];
         _loc4_.addEventListener(TimerEvent.TIMER,this.onTimerSingle);
         var _loc5_:String = "startStopAnimationRefresh is :" + param1 + "|" + _loc4_["id"];
         _loc4_.start();
      }
      
      private function onTimerSingle(param1:TimerEvent) : void
      {
         param1.target.removeEventListener(TimerEvent.TIMER,this.onTimerSingle);
         dispatchEvent(new TalkEventEvt(TalkEventEvt.REFRESHED,this.timers.indexOf(param1.target) + 1,"",true,false,this.talk_type));
      }
      
      private function onTimerMulti(param1:TimerEvent) : void
      {
         param1.target.removeEventListener(TimerEvent.TIMER,this.onTimerMulti);
         dispatchEvent(new TalkEventEvt(TalkEventEvt.REFRESHED,-1));
      }
      
      public function startStopAllAnimationRefresh() : void
      {
         var _loc1_:CtrlTalk = null;
         this.timers[0].addEventListener(TimerEvent.TIMER,this.onTimerMulti);
         for each(_loc1_ in this._ui.talkUIRefArr)
         {
            if(_loc1_.isOpen)
            {
               this.timers[_loc1_.id - 1].start();
            }
         }
      }
      
      private function onBtnAllRefreshClick(param1:MouseEvent) : void
      {
         dispatchEvent(new TalkEventEvt(TalkEventEvt.REFRESH_ALL,1,"",true,this.resetAllRefreshCheckBoxChecked()));
      }
      
      private function onBtnAllRefreshHeroClick(param1:MouseEvent) : void
      {
         var _loc2_:TalksModuleProxy = AppFacade.instance.retrieveProxy(TalksModuleProxy.NAME) as TalksModuleProxy;
         var _loc3_:Boolean = Boolean(this._ui.botRefreshHeroCheckBox.isCheck);
         this.resetAllRefreshCheckBox();
         this._ui.botRefreshHeroCheckBox.isCheck = _loc3_;
         _loc2_.autoType = 1;
         this.afterClick();
      }
      
      private function onBtnAllRefreshPrestigeClick(param1:MouseEvent) : void
      {
         var _loc2_:TalksModuleProxy = AppFacade.instance.retrieveProxy(TalksModuleProxy.NAME) as TalksModuleProxy;
         var _loc3_:Boolean = Boolean(this._ui.botRefreshPrestigeCheckBox.isCheck);
         this.resetAllRefreshCheckBox();
         this._ui.botRefreshPrestigeCheckBox.isCheck = _loc3_;
         _loc2_.autoType = 2;
         this.afterClick();
      }
      
      private function onBtnAllRefreshGoldClick(param1:MouseEvent) : void
      {
         var _loc2_:TalksModuleProxy = AppFacade.instance.retrieveProxy(TalksModuleProxy.NAME) as TalksModuleProxy;
         var _loc3_:Boolean = Boolean(this._ui.botRefreshGoldCheckBox.isCheck);
         this.resetAllRefreshCheckBox();
         this._ui.botRefreshGoldCheckBox.isCheck = _loc3_;
         _loc2_.autoType = 3;
         this.afterClick();
      }
      
      public function afterClick() : void
      {
         var _loc2_:CheckBox = null;
         var _loc3_:CheckBox = null;
         var _loc1_:Array = [this._ui.botRefreshHeroCheckBox,this._ui.botRefreshPrestigeCheckBox,this._ui.botRefreshGoldCheckBox];
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_.isCheck)
            {
               _loc3_ = _loc2_;
            }
         }
         if(_loc3_ == null)
         {
            for each(_loc2_ in _loc1_)
            {
               _loc2_.enabled = true;
            }
         }
         else
         {
            for each(_loc2_ in _loc1_)
            {
               _loc2_.enabled = false;
            }
            _loc3_.enabled = true;
         }
      }
      
      public function resetAllRefreshCheckBox() : void
      {
         this._ui.botRefreshHeroCheckBox.isCheck = false;
         this._ui.botRefreshPrestigeCheckBox.isCheck = false;
         this._ui.botRefreshGoldCheckBox.isCheck = false;
      }
      
      public function resetAllRefreshCheckBoxChecked() : Boolean
      {
         return Boolean(this._ui.botRefreshHeroCheckBox.isCheck) || Boolean(this._ui.botRefreshPrestigeCheckBox.isCheck) || Boolean(this._ui.botRefreshGoldCheckBox.isCheck);
      }
      
      private function onCboxAllRefreshHeroClick(param1:MouseEvent) : void
      {
         if(this._ui.cboxAllRefresh.isCheck)
         {
            this._ui.btnAllRefresh.enabled = !this.botRefreshing && !this._refreshAllByGoldUtilHero;
         }
         else
         {
            this._ui.btnAllRefresh.enabled = false;
         }
      }
      
      private function onTimeComplete(param1:TimerEvent) : void
      {
         var _loc5_:TalkTimer = null;
         var _loc2_:TalkTimer = param1.currentTarget as TalkTimer;
         var _loc3_:TalksModuleProxy = AppFacade.instance.retrieveProxy(TalksModuleProxy.NAME) as TalksModuleProxy;
         var _loc4_:Boolean = true;
         for each(_loc5_ in this.timers)
         {
            if(_loc5_.running)
            {
               _loc4_ = false;
               break;
            }
         }
         if(!this._refreshAllFlag)
         {
            this.setTalkUIState(_loc2_.id);
         }
         else if(_loc4_)
         {
            if(_loc3_.talksInfoModel.openFreeMode || Boolean(this._ui.cboxAllRefresh.isCheck))
            {
               this._ui.btnAllRefresh.enabled = !this.botRefreshing && !this._refreshAllByGoldUtilHero;
            }
            this.reRefreshAll();
         }
         this.dispatchEvent(new Event(REFRESH_ANIMATION_END));
      }
      
      private function onTime1Complete(param1:TimerEvent) : void
      {
         var _loc2_:TalksModuleProxy = AppFacade.instance.retrieveProxy(TalksModuleProxy.NAME) as TalksModuleProxy;
         if(!this._refreshAllFlag)
         {
            this.setTalkUIState(1);
         }
         else if(!this.timer2.running && !this.timer3.running)
         {
            if(_loc2_.talksInfoModel.openFreeMode || Boolean(this._ui.cboxAllRefresh.isCheck))
            {
               this._ui.btnAllRefresh.enabled = !this.botRefreshing && !this._refreshAllByGoldUtilHero;
            }
            this.reRefreshAll();
         }
         this.dispatchEvent(new Event(REFRESH_ANIMATION_END));
      }
      
      private function onTime2Complete(param1:TimerEvent) : void
      {
         var _loc2_:TalksModuleProxy = AppFacade.instance.retrieveProxy(TalksModuleProxy.NAME) as TalksModuleProxy;
         if(!this._refreshAllFlag)
         {
            this.setTalkUIState(2);
         }
         else if(!this.timer1.running && !this.timer3.running)
         {
            if(_loc2_.talksInfoModel.openFreeMode || Boolean(this._ui.cboxAllRefresh.isCheck))
            {
               this._ui.btnAllRefresh.enabled = !this.botRefreshing && !this._refreshAllByGoldUtilHero;
            }
            this.reRefreshAll();
         }
         this.dispatchEvent(new Event(REFRESH_ANIMATION_END));
      }
      
      private function onTime3Complete(param1:TimerEvent) : void
      {
         var _loc2_:TalksModuleProxy = AppFacade.instance.retrieveProxy(TalksModuleProxy.NAME) as TalksModuleProxy;
         if(!this._refreshAllFlag)
         {
            this.setTalkUIState(3);
         }
         else if(!this.timer2.running && !this.timer1.running)
         {
            if(_loc2_.talksInfoModel.openFreeMode || Boolean(this._ui.cboxAllRefresh.isCheck))
            {
               this._ui.btnAllRefresh.enabled = !this.botRefreshing && !this._refreshAllByGoldUtilHero;
            }
            this.reRefreshAll();
         }
         this.dispatchEvent(new Event(REFRESH_ANIMATION_END));
      }
      
      private function reRefreshAll() : void
      {
         var proxy:TalksModuleProxy;
         var arr:Array;
         var item:CtrlTalk = null;
         if(!this._refreshAllByGoldUtilHero)
         {
            this.setTalkUIState(1);
            this.setTalkUIState(2);
            this.setTalkUIState(3);
            this._refreshAllFlag = false;
            this._ui.btnAllRefresh.enabled = !this.botRefreshing && !this._refreshAllByGoldUtilHero;
            this.afterClick();
            return;
         }
         this.setTalkUIState(1,false);
         this.setTalkUIState(2,false);
         this.setTalkUIState(3,false);
         proxy = AppFacade.instance.retrieveProxy(TalksModuleProxy.NAME) as TalksModuleProxy;
         arr = [this._ui.getTalkUIByWinId(1),this._ui.getTalkUIByWinId(2),this._ui.getTalkUIByWinId(3)];
         for each(item in arr)
         {
            if(!this._refreshAllByGoldUtilHero || proxy.ifRereshGetSth(item.getAwardName()))
            {
               this.setTalkUIState(1);
               this.setTalkUIState(2);
               this.setTalkUIState(3);
               this._refreshAllFlag = false;
               this._refreshAllByGoldUtilHero = false;
               this.showBotRefreshUI(false);
               this._ui.btnAllRefresh.enabled = !this.botRefreshing && !this._refreshAllByGoldUtilHero;
               this.afterClick();
               return;
            }
         }
         setTimeout(function():void
         {
            dispatchEvent(new TalkEventEvt(TalkEventEvt.REFRESH_ALL,1,"",true,true));
         },500);
      }
      
      private function setTalkUIState(param1:int, param2:Boolean = true) : void
      {
         var _loc3_:CtrlTalk = this._ui.getTalkUIByWinId(param1);
         _loc3_.mcTalkRefresh.stop();
         if(param2)
         {
            _loc3_.btnRefresh.enabled = !this.botRefreshing;
            _loc3_.btnTalk.enabled = !this.botRefreshing;
         }
         _loc3_.ico.visible = true;
         _loc3_.mcTalkRefresh.visible = false;
         _loc3_.mcTalkRefreshOver.visible = true;
         _loc3_.mcTalkRefreshOver.play();
         _loc3_.cc.lblTitle.visible = true;
         _loc3_.lblRewardDes.visible = true;
         _loc3_.setTalkContent(this._talksInfoModel.talkEventMap[param1]);
         this.timers[param1 - 1].reset();
      }
      
      private function onctdClickHandle(param1:MouseEvent) : void
      {
         this._ui.ctd.visible = false;
         this.stopMouse();
      }
      
      private function onOutctdClick(param1:MouseEvent) : void
      {
         this._ui.ctd.visible = false;
         this.stopMouse();
         this.thisStage.removeEventListener(MouseEvent.CLICK,this.onOutctdClick);
      }
      
      private function onRefresh(param1:TalkEventEvt) : void
      {
         dispatchEvent(param1);
      }
      
      public function lockButtones() : void
      {
         var _loc3_:CtrlTalk = null;
         var _loc1_:int = int(this._ui.talkUIRefArr.length);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            _loc3_ = this._ui.talkUIRefArr[_loc2_];
            _loc3_.btnTalk.enabled = false;
            _loc3_.btnRefresh.enabled = false;
            _loc2_++;
         }
      }
      
      public function unlockButtones() : void
      {
         var _loc3_:CtrlTalk = null;
         var _loc1_:int = int(this._ui.talkUIRefArr.length);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            _loc3_ = this._ui.talkUIRefArr[_loc2_];
            _loc3_.btnTalk.enabled = !this.botRefreshing;
            _loc3_.btnRefresh.enabled = !this.botRefreshing;
            _loc2_++;
         }
      }
      
      private function onTalk(param1:TalkEventEvt) : void
      {
         this._ui.ctd.visible = false;
         dispatchEvent(param1);
      }
      
      private function closeAllTalkUI() : void
      {
         var _loc1_:CtrlTalk = null;
         for each(_loc1_ in this._ui.talkUIRefArr)
         {
            _loc1_.isOpen = false;
         }
      }
      
      public function runMouse() : void
      {
         var start:Function = null;
         start = function():void
         {
            mousebmpKey = mousebmpKey == "talkmouse1" ? "talkmouse2" : "talkmouse1";
            ui.ctd.mouseBmp.bitmapData = UIManager.getUISkin(mousebmpKey).bitmapData;
         };
         this.stopMouse();
         this.mouseKey = Core.frameAdv.setInterval(this.mouseFrm,start);
      }
      
      private function stopMouse() : void
      {
         Core.frameAdv.clearForId(this.mouseKey);
         this.mouseKey = 0;
      }
      
      public function get isBotRefresh() : Boolean
      {
         return this.resetAllRefreshCheckBoxChecked();
      }
      
      public function botRefresh(param1:int = -1) : void
      {
         if(param1 == -1)
         {
            dispatchEvent(new TalkEventEvt(TalkEventEvt.REFRESH_ALL));
         }
         else
         {
            dispatchEvent(new TalkEventEvt(TalkEventEvt.REFRESH,param1));
         }
      }
      
      public function showBotRefreshUI(param1:Boolean = true) : void
      {
         if(param1)
         {
            this._botRefreshUI = this._botRefreshUI || UIManager.getUISkin("refresh");
            addChild(this._botRefreshUI);
            this._botRefreshUI.x = 220;
            this._botRefreshUI.y = 180;
         }
         else if(this._botRefreshUI)
         {
            removeChild(this._botRefreshUI);
            this._botRefreshUI = null;
         }
      }
      
      public function enableBtnsByStopBotRefreshing() : void
      {
         var _loc3_:CtrlTalk = null;
         this.botRefreshing = false;
         var _loc1_:int = int(this._ui.talkUIRefArr.length);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            _loc3_ = this._ui.talkUIRefArr[_loc2_];
            _loc3_.btnTalk.enabled = true;
            _loc3_.btnRefresh.enabled = true;
            _loc2_++;
         }
         if(this._ui.cboxAllRefreshTextContainer.visible)
         {
            this._ui.btnAllRefresh.enabled = this.cboxAllRefresh;
         }
         else
         {
            this._ui.btnAllRefresh.enabled = true;
         }
         this.showBotRefreshUI(this.botRefreshing);
      }
      
      public function get refreshAllByGoldUtilHero() : Boolean
      {
         return this._refreshAllByGoldUtilHero;
      }
      
      public function set refreshAllByGoldUtilHero(param1:Boolean) : void
      {
         this._refreshAllByGoldUtilHero = param1;
      }
      
      public function get cboxAllRefresh() : Boolean
      {
         return this._ui.cboxAllRefresh.isCheck;
      }
      
      override public function dispose() : void
      {
         this.ui.pageNav.removeEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChange);
         super.dispose();
         AppFacade.instance.removeMediator(TalksMediator.NAME);
      }
   }
}

