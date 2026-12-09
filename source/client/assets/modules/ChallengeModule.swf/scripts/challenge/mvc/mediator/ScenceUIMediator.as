package challenge.mvc.mediator
{
   import challenge.mvc.proxy.ChallengeProxy;
   import challenge.mvc.view.ChallengeNoticeWin;
   import challenge.mvc.view.PointsTopWin;
   import challenge.mvc.view.ScenceUI;
   import challenge.mvc.view.utils.GL;
   import challenge.mvc.view.utils.TextStyle;
   import challenge.mvc.view.utils.TextureName;
   import challenge.xmlParser.ChallengeXMLManager;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.modules.MenuInfo;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.SwitchButton;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mmo.ui.event.ButtonEvent;
   import mmo.ui.event.TabEvent;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class ScenceUIMediator extends PirateMediator implements IMediator
   {
      
      public static const NAME:String = "challenge.mvc.mediator.ScenceUIMediator";
      
      private var _noteName:String;
      
      private var _noteBody:Object;
      
      private var _selectMenu:Array;
      
      private var _challengeProxy:ChallengeProxy;
      
      private var _top:String;
      
      private var _topWin:PointsTopWin;
      
      public function ScenceUIMediator(param1:ScenceUI)
      {
         super(NAME,param1);
      }
      
      override public function onRegister() : void
      {
         this._challengeProxy = facade.retrieveProxy(ChallengeProxy.NAME) as ChallengeProxy;
         this.scenceUI.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
         this.scenceUI.addEventListener(this.scenceUI.EVENT_START,this._nowTimeAndStartTimeSame);
         this.scenceUI.addEventListener(this.scenceUI.EVENT_STAGE_INIT,this._compStageInit);
         this.scenceUI.tabMenu.addEventListener(TabEvent.Tab_IndexChange,this._tabMenuHandler);
         this.scenceUI.situationSC.addEventListener(TextEvent.LINK,this._linkHandler);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.CS_CHALLENGE_ENTER,NoticeConst.CHALLENGE_FRESH_STATE,NoticeConst.CHALLENGE_BATTLEREPLAY,NoticeConst.CHALLENGE_COMP_CD_PLAYBACK,NoticeConst.SC_CHALLENGE_CLEARCD,NoticeConst.SC_CHALLENGE_GETSIGNINFO,NoticeConst.CHALLENGE_FRESH_ALLREPLAY,NoticeConst.CS_CHALLENGE_LEAVE,NoticeConst.CHALLENGE_FRESH_PRIZE_POOL,NoticeConst.CHALLENGE_GET_SELF_ORDER,NoticeConst.CHALLENGE_GET_TOP,NoticeConst.SC_CHALLENGE_GETUSEROLYMPICINFO];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Number = NaN;
         this._noteName = param1.getName();
         this._noteBody = param1.getBody();
         switch(this._noteName)
         {
            case NoticeConst.CS_CHALLENGE_ENTER:
               this._show();
               break;
            case NoticeConst.CHALLENGE_FRESH_STATE:
               this.scenceUI.setTime(0,int(this._noteBody));
               break;
            case NoticeConst.CHALLENGE_BATTLEREPLAY:
               this.scenceUI.setSituation(this._noteBody,MainData.getInstance().userData.uid);
               break;
            case NoticeConst.CHALLENGE_FRESH_ALLREPLAY:
               this.scenceUI.setOldALLSituation(this._noteBody,MainData.getInstance().userData.uid);
               break;
            case NoticeConst.SC_CHALLENGE_GETSIGNINFO:
               _loc3_ = Number(TimeManager.setTimezoneOffset((this._noteBody as Array)[1]).time);
               if(TimeManager.getInstance().getTime() < _loc3_)
               {
                  this.scenceUI.cdTime[0] = TimeManager.getInstance().getTime();
                  this.scenceUI.cdTime[1] = _loc3_;
                  this.scenceUI.setTime(2);
               }
               break;
            case NoticeConst.CHALLENGE_COMP_CD_PLAYBACK:
               sendNotification(NoticeConst.CS_PLAY_BATTLE_RECORD,this._noteBody);
               this.scenceUI.cdTime[0] = TimeManager.getInstance().getTime();
               this.scenceUI.cdTime[1] = this.scenceUI.cdTime[0] + ChallengeXMLManager.instance.getChallengeCD();
               this.scenceUI.setTime(2);
               break;
            case NoticeConst.SC_CHALLENGE_CLEARCD:
               this.scenceUI.removeCD();
               break;
            case NoticeConst.CHALLENGE_FRESH_PRIZE_POOL:
               this.scenceUI.setPrizePool(String(this._noteBody));
               break;
            case NoticeConst.SC_CHALLENGE_GETUSEROLYMPICINFO:
               this.scenceUI.setPointsCurrent(this._noteBody.integral);
               if(this._noteBody.integral)
               {
                  this._challengeProxy.getSelfOrder();
               }
               else
               {
                  this._top = Globalization.getString(GL.NULL);
                  this.scenceUI.setPointsTop(this._top);
               }
               break;
            case NoticeConst.CHALLENGE_GET_SELF_ORDER:
               this._top = String(this._noteBody);
               if(this._top)
               {
                  this.scenceUI.setPointsTop(this._top);
               }
               break;
            case NoticeConst.CHALLENGE_GET_TOP:
               if(this._noteBody is Array)
               {
                  if(this._topWin == null)
                  {
                     this._topWin = new PointsTopWin();
                     PopUpCenter.addPopUp(PointsTopWin.NAME,this._topWin,true,true);
                     this._topWin.addEventListener(this._topWin.EVENT_PAGE_CHANGE,this._topWinPageChange);
                     this._topWin.addEventListener(this._topWin.EVENT_CLOSE,this._topWinClose);
                  }
                  _loc2_ = this._topWin.setRankData(this._noteBody as Array,MainData.getInstance().userData.uid);
                  if(_loc2_)
                  {
                     this._top = String(_loc2_);
                  }
                  if(this._top)
                  {
                     this.scenceUI.setPointsTop(this._top);
                     this._topWin.setMyRankNum(this._top);
                  }
               }
               break;
            case NoticeConst.CS_CHALLENGE_LEAVE:
               this.scenceUI.kill();
         }
      }
      
      private function _topWinClose(param1:Event) : void
      {
         this._topWin.removeEventListener(this._topWin.EVENT_PAGE_CHANGE,this._topWinPageChange);
         this._topWin.removeEventListener(this._topWin.EVENT_CLOSE,this._topWinClose);
         this._topWin = null;
      }
      
      private function _topWinPageChange(param1:Event) : void
      {
         this._challengeProxy.getTop((this._topWin.page.currentPage - 1) * 10,10);
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:ChallengeNoticeWin = null;
         var _loc4_:ConfirmSwitchShowWindow = null;
         if(this._selectMenu)
         {
            MenuInfo.show(this.scenceUI.mouseX,this.scenceUI.mouseY,this._selectMenu[0],[1,2,3,4],this._selectMenu[1]);
            this._selectMenu = null;
         }
         else
         {
            switch(param1.target.name)
            {
               case TextureName.BTN_CD:
                  _loc2_ = ChallengeXMLManager.instance.getClearCDCostGoldByTime(this.scenceUI.cdTime[1] - this.scenceUI.cdTime[2]);
                  if(MainData.getInstance().userData.gold_num < _loc2_)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString(GL.GOLD_NO),
                        "textFormat":TextFormatLib.format_0x00FF00_14px
                     });
                  }
                  else if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.Node_Challenge_Battle))
                  {
                     sendNotification(NoticeConst.CS_CHALLENGE_CLEARCD);
                  }
                  else
                  {
                     _loc4_ = PopUpCenter.getWinByName((facade.retrieveMediator(ChallengeMediator.NAME).getViewComponent() as UISprite).name + "confirmSwitchShowWindow" + NoticeConst.CS_CHALLENGE_CLEARCD) as ConfirmSwitchShowWindow;
                     if(_loc4_)
                     {
                        _loc4_.cbAlertAgain.isCheck = MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.Node_Challenge_Battle);
                     }
                     this._confirmPOP(StringUtil.substitute(Globalization.getString(GL.REMOVE_CD),_loc2_),NoticeConst.CS_CHALLENGE_CLEARCD,CloseNoticeFuncNode.Node_Challenge_Battle,NoticeConst.CS_CHALLENGE_CLEARCD);
                  }
                  break;
               case this.scenceUI.BTN_ENTRY_INFO:
                  _loc3_ = new ChallengeNoticeWin();
                  PopUpCenter.addPopUp(ChallengeNoticeWin.NAME,_loc3_,true,true);
                  break;
               case this.scenceUI.BTN_TOP:
                  this._challengeProxy.getTop(0,10);
            }
         }
      }
      
      private function _confirmPOP(param1:String, param2:String, param3:int, param4:String = "") : void
      {
         var pop:ConfirmSwitchShowWindow = null;
         var dt:Array = null;
         var _check:Function = null;
         var _confirmCallback:Function = null;
         var popTXT:String = param1;
         var note:String = param2;
         var node:int = param3;
         var onlyName:String = param4;
         _check = function():void
         {
            dt = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(node,(pop.cbAlertAgain as SwitchButton).isCheck);
            sendNotification(NoticeConst.CS_SET_COSTNOTICE,dt);
         };
         _confirmCallback = function():void
         {
            sendNotification(note);
         };
         var par:UISprite = facade.retrieveMediator(ChallengeMediator.NAME).getViewComponent() as UISprite;
         pop = PopUpCenter.confirmSwitchShowWin(par,onlyName,popTXT + TextStyle.CHAR_RETURN_WRAP,_confirmCallback,null,0,true);
         (pop.cbAlertAgain as SwitchButton).addEventListener(ButtonEvent.Button_Update,_check);
      }
      
      private function _tabMenuHandler(param1:Event) : void
      {
         this.scenceUI.switchSituation((param1.currentTarget as TabPane).selectedIndex);
      }
      
      private function _linkHandler(param1:TextEvent) : void
      {
         var _loc2_:Array = param1.text.split(TextStyle.CHAR_UNDERLINE);
         if(_loc2_[0] == this.scenceUI.PLAYBACK)
         {
            sendNotification(NoticeConst.CS_PLAY_BATTLE_RECORD,_loc2_[1]);
         }
         else if(_loc2_[0] == this.scenceUI.UID)
         {
            this._selectMenu = [_loc2_[1],_loc2_[2]];
         }
      }
      
      private function _nowTimeAndStartTimeSame(param1:Event) : void
      {
         sendNotification(NoticeConst.CHALLENGE_SIGNTIMESTART);
      }
      
      private function _show() : void
      {
         this.scenceUI.setTime();
         this.scenceUI.setPointsCountdown(Math.abs(TimeManager.getInstance().getDay() - 6) * 86400000 + ChallengeXMLManager.instance.getGameEndTime() + 120000);
         this._challengeProxy.getJackPot();
         this._compStageInit();
      }
      
      private function _compStageInit(param1:Event = null) : void
      {
         if(this.scenceUI.stage)
         {
            this.scenceUI.setBeatDrum();
            this.scenceUI.setGoldAnimation();
         }
      }
      
      public function get scenceUI() : ScenceUI
      {
         return viewComponent as ScenceUI;
      }
   }
}

