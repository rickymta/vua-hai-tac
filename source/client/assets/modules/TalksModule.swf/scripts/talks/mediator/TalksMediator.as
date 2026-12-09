package talks.mediator
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.events.PageNavigatorEvent;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.xmlParsers.user.VIPManager;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.button.CheckBox;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mmo.ui.event.ButtonEvent;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import talks.events.TalkEventEvt;
   import talks.proxy.TalksModuleProxy;
   import talks.ui.CtrlTalk;
   import talks.ui.TalksWindow;
   import util.Globalization;
   
   public class TalksMediator extends PirateMediator
   {
      
      public static const NAME:String = "TalksMediator";
      
      private var _vc:TalksWindow = null;
      
      private var _count1:int = 0;
      
      private var _count2:int = 0;
      
      private var __botRefreshMark:int = 2;
      
      public function TalksMediator(param1:TalksWindow)
      {
         super(NAME,param1);
         this._vc = param1;
         this._vc.addEventListener(TalkEventEvt.REFRESH,this.onRefresh);
         this._vc.addEventListener(TalkEventEvt.TALK,this.onTalk);
         this._vc.addEventListener(TalkEventEvt.REFRESH_ALL,this.onRefreshAll);
         this._vc.addEventListener(TalkEventEvt.REFRESHED,this.onRefreshed);
         this._vc.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChange);
         this._vc.addEventListener(Event.REMOVED_FROM_STAGE,this.onRemovedFromStage);
         this.resetBotRefreshMark();
         this._vc.showHander = this.showHandle;
      }
      
      public function get _botRefreshMark() : int
      {
         return this.__botRefreshMark;
      }
      
      public function set _botRefreshMark(param1:int) : void
      {
         this.__botRefreshMark = param1;
      }
      
      private function onRemovedFromStage(param1:Event) : void
      {
         this._vc.removeEventListener(MouseEvent.CLICK,this.onClick);
      }
      
      private function onRefreshed(param1:TalkEventEvt) : void
      {
         var id:int = 0;
         var event:TalkEventEvt = param1;
         var p:TalksModuleProxy = facade.retrieveProxy(TalksModuleProxy.NAME) as TalksModuleProxy;
         if(Boolean(this._vc.isBotRefresh && !p.canBotRefresh(event.winId) && this._vc.stage) && Boolean(this._botRefreshMark) && event.flag == 0)
         {
            this._vc.botRefreshing = true;
            this._vc.showBotRefreshUI();
            id = int(setTimeout(function():void
            {
               clearTimeout(id);
               if(_vc.isBotRefresh && Boolean(_botRefreshMark))
               {
                  _vc.botRefresh(event.winId);
               }
               else
               {
                  resetBotRefresh();
               }
            },500));
         }
         else
         {
            this.resetBotRefresh();
         }
      }
      
      private function resetBotRefresh() : void
      {
         this._botRefreshMark = 0;
         this._vc.botRefreshing = false;
         this._vc.showBotRefreshUI(this._vc.refreshAllByGoldUtilHero);
         this._vc.enableBtnsByStopBotRefreshing();
         this._vc && this._vc.removeEventListener(MouseEvent.CLICK,this.onClick);
      }
      
      private function showHandle(param1:Object) : void
      {
         this.checkDataAvialable(this.onCheckOk);
      }
      
      private function onCheckOk() : void
      {
         facade.sendNotification(NoticeConst.CS_TALKS_GETUSERTALKSINFO);
      }
      
      private function onPageChange(param1:PageNavigatorEvent) : void
      {
         var _loc2_:TalksModuleProxy = facade.retrieveProxy(TalksModuleProxy.NAME) as TalksModuleProxy;
         this._vc.setHeroHeads(_loc2_.heroIds,param1.currentPage);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData,MainData.getInstance().groupData];
      }
      
      private function isCanNoLimitRefresh() : Boolean
      {
         var _loc1_:TalksModuleProxy = facade.retrieveProxy(TalksModuleProxy.NAME) as TalksModuleProxy;
         return _loc1_.refreshTotalTimes == 0;
      }
      
      private function onRefresh(param1:TalkEventEvt) : void
      {
         var _loc2_:TalksModuleProxy = facade.retrieveProxy(TalksModuleProxy.NAME) as TalksModuleProxy;
         if(!this.isCanNoLimitRefresh() && !_loc2_.talksInfoModel.openFreeMode && _loc2_.talksInfoModel.refreshTimes <= 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("talks.1")});
            this.resetBotRefresh();
            return;
         }
         if(this._vc.isBotRefresh)
         {
            if(_loc2_.autoType == 1 && _loc2_.hasNewHero())
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("talks.31")});
               this.resetBotRefresh();
               return;
            }
         }
         this.refreshAWindow(param1);
      }
      
      private function resetBotRefreshMark() : void
      {
         if(this._vc)
         {
            this._botRefreshMark = 2;
            this._vc.addEventListener(MouseEvent.CLICK,this.onClick);
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         if(--this._botRefreshMark < 0)
         {
            this._botRefreshMark = 0;
         }
         if(this._botRefreshMark == 0)
         {
            param1.currentTarget.removeEventListener(MouseEvent.CLICK,this.onClick);
         }
         if(this._vc.refreshAllByGoldUtilHero)
         {
            this._vc.refreshAllByGoldUtilHero = false;
            this._vc.startStopAllAnimationRefresh();
         }
      }
      
      private function refreshAWindow(param1:TalkEventEvt) : void
      {
         var tui:CtrlTalk = null;
         var e:TalkEventEvt = param1;
         tui = this._vc.ui.getTalkUIByWinId(e.winId);
         var p:TalksModuleProxy = facade.retrieveProxy(TalksModuleProxy.NAME) as TalksModuleProxy;
         if(p.autoType == 1 && tui.mcRingLight70.visible)
         {
            PopUpCenter.confirmWin(Globalization.getString("talks.2"),function():void
            {
               doRefresh(e,tui);
            },null,0,true);
         }
         else
         {
            this.doRefresh(e,tui);
         }
      }
      
      private function doRefresh(param1:TalkEventEvt, param2:CtrlTalk) : void
      {
         var _loc4_:ConfirmSwitchShowWindow = null;
         var _loc3_:TalksModuleProxy = facade.retrieveProxy(TalksModuleProxy.NAME) as TalksModuleProxy;
         if(_loc3_.talksInfoModel.openFreeMode || _loc3_.isFreshOneCloseGoldNotice())
         {
            this.refresh(param1.winId);
         }
         else
         {
            _loc4_ = this.popConfirmSwitchShowWin(_loc3_,param1,param2);
            _loc4_.cbAlertAgain.addEventListener(ButtonEvent.Button_Update,this.onAlertChechBoxClick);
         }
      }
      
      private function popConfirmSwitchShowWin(param1:TalksModuleProxy, param2:TalkEventEvt, param3:CtrlTalk) : ConfirmSwitchShowWindow
      {
         var p:TalksModuleProxy = param1;
         var e:TalkEventEvt = param2;
         var tui:CtrlTalk = param3;
         var message:String = "";
         if(this._vc.isBotRefresh)
         {
            if(p.autoType == 1)
            {
               message = "talks.32";
            }
            else if(p.autoType == 2)
            {
               message = "talks.33";
            }
            else if(p.autoType == 3)
            {
               message = "talks.34";
            }
            else
            {
               message = "talks.3";
            }
         }
         else
         {
            message = "talks.3";
         }
         return PopUpCenter.confirmSwitchShowWin(this._vc,"refresh",StringUtil.substitute(Globalization.getString(message),p.GOLD),function():void
         {
            refresh(e.winId);
         },this._vc.enableBtnsByStopBotRefreshing,0,true);
      }
      
      private function onRefreshAll(param1:TalkEventEvt) : void
      {
         var p:TalksModuleProxy = null;
         var ct1:CtrlTalk = null;
         var ct2:CtrlTalk = null;
         var ct3:CtrlTalk = null;
         var isGoOn:Boolean = false;
         var e:TalkEventEvt = param1;
         p = facade.retrieveProxy(TalksModuleProxy.NAME) as TalksModuleProxy;
         if(!this.isCanNoLimitRefresh() && p.talksInfoModel.refreshTimes < p.count)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("talks.4")});
            this.resetBotRefresh();
            return;
         }
         if(this._vc.isBotRefresh)
         {
            if(p.autoType == 1 && p.hasNewHero())
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("talks.31")});
               this.resetBotRefresh();
               return;
            }
         }
         if(!p.talksInfoModel.openFreeMode && MainData.getInstance().userData.gold_num < p.GOLD * p.count)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("talks.5")});
            this.resetBotRefresh();
         }
         else
         {
            ct1 = this._vc.ui.getTalkUIByWinId(1);
            ct2 = this._vc.ui.getTalkUIByWinId(2);
            ct3 = this._vc.ui.getTalkUIByWinId(3);
            isGoOn = true;
            if(p.autoType == 1 && (ct1.mcRingLight70.visible || ct2.mcRingLight70.visible || ct3.mcRingLight70.visible))
            {
               PopUpCenter.confirmWin(Globalization.getString("talks.2"),function():void
               {
                  _vc.refreshAllByGoldUtilHero = e.refreshAllByGoldUtilHero;
                  _vc.refreshAllFlag = true;
                  doRefreshAll(p,e.confirmFlag);
               },null,0,true);
            }
            else
            {
               this._vc.refreshAllByGoldUtilHero = e.refreshAllByGoldUtilHero;
               this._vc.refreshAllFlag = true;
               this.doRefreshAll(p,e.confirmFlag);
            }
         }
      }
      
      private function doRefreshAll(param1:TalksModuleProxy, param2:Boolean) : void
      {
         var _loc4_:ConfirmSwitchShowWindow = null;
         var _loc3_:Boolean = Boolean(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.Node_Talk_FreshAll));
         if(param1.talksInfoModel.openFreeMode || param1.isFreshAllCloseGoldNotice())
         {
            this.refreshAll();
         }
         else
         {
            if(!param2 || _loc3_)
            {
               this.refreshAll();
               return;
            }
            _loc4_ = this.popConfirmSwitchShowWinForAll(param1);
            if(_loc4_ != null)
            {
               _loc4_.cbAlertAgain.isCheck = false;
               _loc4_.cbAlertAgain.addEventListener(ButtonEvent.Button_Update,this.onAlertChechBoxAllClick);
            }
         }
      }
      
      private function onAlertChechBoxClick(param1:Event) : void
      {
         var _loc2_:Array = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(CloseNoticeFuncNode.Node_Talk_FreshOne,CheckBox(param1.target).isCheck);
         param1.currentTarget.removeEventListener(ButtonEvent.Button_Update,this.onAlertChechBoxClick);
         sendNotification(NoticeConst.CS_SET_COSTNOTICE,_loc2_);
      }
      
      private function onAlertChechBoxAllClick(param1:Event) : void
      {
         var _loc2_:Array = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(CloseNoticeFuncNode.Node_Talk_FreshAll,CheckBox(param1.target).isCheck);
         sendNotification(NoticeConst.CS_SET_COSTNOTICE,_loc2_);
      }
      
      private function popConfirmSwitchShowWinForAll(param1:TalksModuleProxy) : ConfirmSwitchShowWindow
      {
         var p:TalksModuleProxy = param1;
         var message:String = "";
         if(this._vc.isBotRefresh)
         {
            if(p.autoType == 1)
            {
               message = "talks.32";
            }
            else if(p.autoType == 2)
            {
               message = "talks.33";
            }
            else if(p.autoType == 3)
            {
               message = "talks.34";
            }
            else
            {
               message = "talks.3";
            }
         }
         else
         {
            message = "talks.3";
         }
         return PopUpCenter.confirmSwitchShowWin(this._vc,"refresh",StringUtil.substitute(Globalization.getString(message),p.GOLD * p.count),function():void
         {
            refreshAll();
         },this._vc.enableBtnsByStopBotRefreshing,0,true);
      }
      
      private function onTalk(param1:TalkEventEvt) : void
      {
         var _loc2_:TalksModuleProxy = facade.retrieveProxy(TalksModuleProxy.NAME) as TalksModuleProxy;
         if(_loc2_.talksInfoModel.talkTimes > 0)
         {
            this._vc.setCtdInfo(_loc2_.getTalkEventById(_loc2_.getTalkEventIdByWinId(param1.winId)),param1.awardName);
            this._vc.playAnimationRefresh(param1.winId);
            sendNotification(NoticeConst.CS_TALKS_START,param1.winId);
            this._vc.ui.btnAllRefresh.enabled = false;
            this._vc.lockButtones();
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("talks.6")});
         }
      }
      
      private function refresh(param1:int) : void
      {
         var _loc3_:CtrlTalk = null;
         if(this._botRefreshMark < 2)
         {
            this.resetBotRefreshMark();
         }
         var _loc2_:TalksModuleProxy = facade.retrieveProxy(TalksModuleProxy.NAME) as TalksModuleProxy;
         if(!_loc2_.talksInfoModel.openFreeMode && MainData.getInstance().userData.gold_num < _loc2_.GOLD)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("talks.5")});
            _loc3_ = this._vc.ui.getTalkUIByWinId(param1);
            _loc3_.btnRefresh.enabled = true;
            this.resetBotRefresh();
         }
         else
         {
            this._vc.addEventListener(TalksWindow.REFRESH_ANIMATION_END,this.onAnimationEnd);
            this._vc.playAnimationRefresh(param1);
            this.sendNotification(NoticeConst.CS_TALKS_REFRESH,param1);
            this._vc.lockButtones();
            this._vc.ui.btnAllRefresh.enabled = false;
            this._vc.ui.botRefreshHeroCheckBox.enabled = this._vc.ui.botRefreshPrestigeCheckBox.enabled = this._vc.ui.botRefreshGoldCheckBox.enabled = false;
         }
      }
      
      protected function onAnimationEnd(param1:Event) : void
      {
         param1.stopImmediatePropagation();
         this._vc.removeEventListener(TalksWindow.REFRESH_ANIMATION_END,this.onAnimationEnd);
         this.unlockRefreshButtones();
      }
      
      private function refreshAll() : void
      {
         var _loc3_:String = null;
         if(this._botRefreshMark < 2)
         {
            this.resetBotRefreshMark();
         }
         var _loc1_:TalksModuleProxy = facade.retrieveProxy(TalksModuleProxy.NAME) as TalksModuleProxy;
         this._vc.ui.btnAllRefresh.enabled = false;
         this._vc.ui.botRefreshHeroCheckBox.enabled = this._vc.ui.botRefreshPrestigeCheckBox.enabled = this._vc.ui.botRefreshGoldCheckBox.enabled = false;
         var _loc2_:* = _loc1_.talksInfoModel.talkEventMap;
         for(_loc3_ in _loc2_)
         {
            this._vc.playAnimationRefresh(int(_loc3_));
         }
         if(this._vc.refreshAllByGoldUtilHero)
         {
            this._vc.showBotRefreshUI();
         }
         sendNotification(NoticeConst.CS_TALKS_REFRESH_ALL);
      }
      
      override public function onRegister() : void
      {
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_TALKS_GETUSERTALKSINFO,NoticeConst.SC_TALKS_REFRESH,NoticeConst.SC_TALKS_REFRESH_ALL,NoticeConst.SC_TALKS_START,NoticeConst.SC_TALKS_OPENFREEMODE,NoticeConst.SC_TALKS_GETHEROLIST,"delHero"];
      }
      
      override protected function checkDataAvialable(param1:Function) : void
      {
         super.checkDataAvialable(param1);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var p:TalksModuleProxy = null;
         var info:String = null;
         var data:Array = null;
         var currentPage:int = 0;
         var len:int = 0;
         var notification:INotification = param1;
         p = facade.retrieveProxy(TalksModuleProxy.NAME) as TalksModuleProxy;
         var winId:int = -1;
         switch(notification.getName())
         {
            case NoticeConst.SC_TALKS_GETUSERTALKSINFO:
               this._vc.ui.setAllCtrlsVisible(true);
               this._vc.talksInfoModel = p.talksInfoModel;
               this._vc.setTalksUI();
               facade.sendNotification(NoticeConst.CS_TALKS_GETHEROLIST);
               break;
            case NoticeConst.SC_TALKS_REFRESH:
               if(!this.isCanNoLimitRefresh())
               {
                  this._vc.ui.lblRefreshTimes.text = --p.talksInfoModel.refreshTimes + "/" + p.refreshTotalTimes;
               }
               this.refreshWin(int(notification.getBody()),p);
               break;
            case NoticeConst.SC_TALKS_OPENFREEMODE:
               this._vc.setOpenFreeModeUI();
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - VIPManager.instance.getVIPDataByVIP(MainData.getInstance().userData.vip).getFreeFreshGold();
               break;
            case NoticeConst.SC_TALKS_REFRESH_ALL:
               if(!this.isCanNoLimitRefresh())
               {
                  p.talksInfoModel.refreshTimes -= p.count;
                  this._vc.ui.lblRefreshTimes.text = p.talksInfoModel.refreshTimes + "/" + p.refreshTotalTimes;
               }
               this._vc.startStopAllAnimationRefresh();
               break;
            case NoticeConst.SC_TALKS_START:
               this._vc.ui.txtResidueTimes.text = p.talksInfoModel.talkTimes + "/" + XmlManager.topLimit.elements().(@id == 3)[0].@topLimit;
               this._vc.ui.dayAdd.text = StringUtil.substitute(Globalization.getString("talks.36"),p.talkTotalTimes);
               MainData.getInstance().exitTipsData.talkCount = p.talksInfoModel.talkTimes;
               info = "refreshWin id is:" + notification.getBody();
               this.refreshWin(int(notification.getBody()),p,1);
               break;
            case NoticeConst.SC_TALKS_GETHEROLIST:
               data = notification.getBody() as Array;
               this._vc.setHeroHeads(data,1);
               break;
            case "delHero":
               currentPage = int(this._vc.ui.pageNav.currentPage);
               len = int(p.heroIds.length);
               if(len == 0)
               {
                  currentPage = 1;
               }
               else if(this._vc.showNumPerPage * (this._vc.ui.pageNav.currentPage - 1) + 1 > len)
               {
                  currentPage = Math.ceil(len / this._vc.showNumPerPage);
               }
               this._vc.setHeroHeads(p.heroIds,currentPage);
               break;
            default:
               throw new Error("错误的消息名称!");
         }
      }
      
      public function lockRefreshButtones() : void
      {
         this._vc.lockButtones();
         this._vc.ui.btnAllRefresh.enabled = false;
      }
      
      public function unlockRefreshButtones() : void
      {
         this._vc.unlockButtones();
         if(this._vc.ui.cboxAllRefreshTextContainer.visible)
         {
            this._vc.ui.btnAllRefresh.enabled = this._vc.cboxAllRefresh;
         }
         else
         {
            this._vc.ui.btnAllRefresh.enabled = true;
         }
         this._vc.afterClick();
      }
      
      private function refreshWin(param1:int, param2:TalksModuleProxy, param3:int = 0) : void
      {
         this._vc.startStopAnimationRefresh(param1,param2.talksInfoModel.talkEventMap[param1],param3);
      }
   }
}

