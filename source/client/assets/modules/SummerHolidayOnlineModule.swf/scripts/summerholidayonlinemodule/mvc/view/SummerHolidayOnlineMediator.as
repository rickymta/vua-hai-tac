package summerholidayonlinemodule.mvc.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.data.groupwar.GroupWarData;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.button.SwitchButton;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mmo.ui.event.ButtonEvent;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import summerholidayonlinemodule.mvc.model.DataProxy;
   import summerholidayonlinemodule.mvc.model.ServiceProxy;
   import summerholidayonlinemodule.mvc.view.components.RewardComp;
   import summerholidayonlinemodule.mvc.view.components.SummerHolidayOnlineComp;
   import summerholidayonlinemodule.mvc.view.utils.GL;
   import util.TextStyle;
   import util.time.TimeManager;
   
   public class SummerHolidayOnlineMediator extends PirateMediator implements IMediator
   {
      
      public static const NAME:String = "summerholidayonlinemodule.mvc.view.SummerHolidayOnlineMediator";
      
      private var _noteName:String;
      
      private var _noteBody:Object;
      
      private var _dataProxy:DataProxy;
      
      private var _serviceProxy:ServiceProxy;
      
      private var _timer:Timer;
      
      private var _closeTime:Vector.<Number>;
      
      public function SummerHolidayOnlineMediator(param1:SummerHolidayOnlineComp)
      {
         super(NAME,param1);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData,MainData.getInstance().groupData];
      }
      
      override public function onRegister() : void
      {
         this._dataProxy = facade.retrieveProxy(DataProxy.NAME) as DataProxy;
         this._serviceProxy = facade.retrieveProxy(ServiceProxy.NAME) as ServiceProxy;
         this._dataProxy.dataVO.show = true;
         checkDataAvialable(function():void
         {
            sendNotification(NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_COMMON_READY);
         });
      }
      
      override public function onRemove() : void
      {
         this._killTimer();
         this._dataProxy.dataVO.show = false;
         this.comp.removeEventListener(MouseEvent.CLICK,this._compMouseEvent);
         super.onRemove();
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_READY,NoticeConst.SUMMER_HOLIDAY_ONLINE_REWARD,NoticeConst.SUMMER_HOLIDAY_ONLINE_REWARD_ALL,NoticeConst.SUMMER_HOLIDAY_ONLINE_TITLE_STATE,NoticeConst.SUMMER_HOLIDAY_ONLINE_REWARD_ENABLED,NoticeConst.SUMMER_HOLIDAY_ONLINE_CD];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         this._noteName = param1.getName();
         this._noteBody = param1.getBody();
         switch(this._noteName)
         {
            case NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_READY:
               this.comp.eventTime(this._dataProxy.dataVO.eventTime);
               this.comp.initReward(this._dataProxy.dataVO.rewards,MainData.getInstance().groupData.roleModle.level);
               this._updateTitleState();
               this.comp.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
               this._setTimer();
               break;
            case NoticeConst.SUMMER_HOLIDAY_ONLINE_REWARD:
               this.comp.list[this._noteBody].updateRewarded(this._dataProxy.dataVO.rewards[this._noteBody]);
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":this._dataProxy.dataVO.rewards[this._noteBody].info,
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
               break;
            case NoticeConst.SUMMER_HOLIDAY_ONLINE_REWARD_ALL:
               this._updateTitleState();
               this.comp.updateRewarded(this._dataProxy.dataVO.rewards);
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":this._noteBody,
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
               break;
            case NoticeConst.SUMMER_HOLIDAY_ONLINE_TITLE_STATE:
               this._updateTitleState();
               break;
            case NoticeConst.SUMMER_HOLIDAY_ONLINE_REWARD_ENABLED:
               this.comp.list[this._dataProxy.dataVO.nowGrade].updateRewarded(this._dataProxy.dataVO.rewards[this._dataProxy.dataVO.nowGrade]);
               break;
            case NoticeConst.SUMMER_HOLIDAY_ONLINE_CD:
               this.comp.updateCD(TextStyle.formatTime(this._dataProxy.dataVO.nowGradeOnlineTime,0,this._dataProxy.dataVO.nextGradeTime,false,"",false,false));
         }
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         var btn:Sprite = null;
         var data:Array = null;
         var tip:String = null;
         var num:int = 0;
         var event:MouseEvent = param1;
         if(event.target is Sprite && (event.target as Sprite).buttonMode)
         {
            btn = event.target as Sprite;
            data = btn.name.split(TextStyle.CHAR_UNDERLINE);
            switch(event.type)
            {
               case MouseEvent.CLICK:
                  switch(data[0])
                  {
                     case SummerHolidayOnlineComp.BTN_RECEIVE_ALL:
                        if(this._dataProxy.dataVO.nowGrade + 1 == this._dataProxy.dataVO.rewardAll.length)
                        {
                           this._serviceProxy.rewardAll(0);
                        }
                        else
                        {
                           num = this._dataProxy.dataVO.rewardAll[this._dataProxy.dataVO.nowGrade + 1];
                           tip = this._dataProxy.sendCheck(num);
                           if(tip)
                           {
                              sendNotification(NoticeConst.POP_TEXT_TIPS,{
                                 "text":tip,
                                 "textFormat":TextFormatLib.format_0x00FF00_14px
                              });
                           }
                           else
                           {
                              this._confirmSwitchPOP(function():void
                              {
                                 _serviceProxy.rewardAll(num);
                              },this.comp,NAME,StringUtil.substitute(GL.CONFIRM,num),CloseNoticeFuncNode.NODE_SUMMER_HOLIDAY_ONLINE);
                           }
                        }
                        break;
                     case RewardComp.BTN_RECEIVE:
                        this._serviceProxy.reward((btn.parent as RewardComp).rewardVO.index);
                  }
            }
         }
      }
      
      private function _confirmSwitchPOP(param1:Function, param2:Sprite, param3:String, param4:String, param5:int = 0) : void
      {
         var pop:ConfirmSwitchShowWindow = null;
         var dt:Array = null;
         var callback:Function = param1;
         var par:Sprite = param2;
         var unique:String = param3;
         var content:String = param4;
         var node:int = param5;
         if(Boolean(node) && Boolean(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(node)) || Boolean(GroupWarData.getNotConfirm(unique)))
         {
            callback();
         }
         else
         {
            pop = PopUpCenter.getWinByName(par.name + PopUpCenter.CONFIRM_SWITCH_SHOW_WINDOW + unique) as ConfirmSwitchShowWindow;
            if(Boolean(node) && Boolean(pop))
            {
               pop.cbAlertAgain.isCheck = MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(node);
            }
            pop = PopUpCenter.confirmSwitchShowWin(par,unique,content + TextStyle.CHAR_RETURN_WRAP,callback,null,0,true);
            if(node)
            {
               (pop.cbAlertAgain as SwitchButton).addEventListener(ButtonEvent.Button_Update,function():void
               {
                  dt = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(node,(pop.cbAlertAgain as SwitchButton).isCheck);
                  sendNotification(NoticeConst.CS_SET_COSTNOTICE,dt);
               });
            }
            else
            {
               (pop.cbAlertAgain as SwitchButton).addEventListener(ButtonEvent.Button_Update,function():void
               {
                  if(!pop.isAlertAgain)
                  {
                     GroupWarData.notConfirm[GroupWarData.notConfirm.length] = unique;
                  }
               });
               if(!pop.isAlertAgain)
               {
                  callback();
               }
            }
         }
      }
      
      private function _updateTitleState() : void
      {
         if(this._dataProxy.dataVO.nextGradeTime == -1)
         {
            this.comp.updateTitleState(2);
         }
         else if(this._dataProxy.dataVO.nextGradeTime == 0)
         {
            this.comp.updateTitleState(1);
         }
         else
         {
            this.comp.updateTitleState(0);
         }
      }
      
      private function _timerHandler(param1:TimerEvent) : void
      {
         this._timeRun();
      }
      
      private function _timeRun() : void
      {
         var _loc1_:Number = Number(TimeManager.getInstance().getTime());
         if(_loc1_ > this._closeTime[0] && _loc1_ < this._closeTime[1])
         {
            this.comp.close();
         }
      }
      
      private function _setTimer() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:Date = null;
         if(this._timer == null)
         {
            this._closeTime = new Vector.<Number>(2,true);
            _loc1_ = Number(TimeManager.getInstance().getTime());
            _loc2_ = new Date();
            _loc2_.setTime(_loc1_);
            _loc2_.setHours(3,59,59,0);
            this._closeTime[0] = _loc2_.time;
            _loc2_.setHours(4,0,0,0);
            this._closeTime[1] = _loc2_.time;
            this._timer = new Timer(1000);
            this._timer.addEventListener(TimerEvent.TIMER,this._timerHandler);
            this._timer.start();
            this._timeRun();
         }
      }
      
      private function _killTimer() : void
      {
         if(this._timer)
         {
            this._timer.reset();
            this._timer.removeEventListener(TimerEvent.TIMER,this._timerHandler);
            this._timer = null;
         }
      }
      
      public function get comp() : SummerHolidayOnlineComp
      {
         return viewComponent as SummerHolidayOnlineComp;
      }
   }
}

