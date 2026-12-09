package discountpromotionsmodule.mvc.view
{
   import discountpromotionsmodule.mvc.model.DataProxy;
   import discountpromotionsmodule.mvc.model.ServiceProxy;
   import discountpromotionsmodule.mvc.model.vo.GoodVO;
   import discountpromotionsmodule.mvc.view.components.DiscountPromotionsComp;
   import discountpromotionsmodule.mvc.view.components.GoodComp;
   import discountpromotionsmodule.mvc.view.components.SendComp;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.data.groupwar.GroupWarData;
   import game.events.PageNavigatorEvent;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.button.SwitchButton;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mmo.ui.event.ButtonEvent;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import util.TextStyle;
   import util.time.TimeManager;
   
   public class DiscountPromotionsMediator extends PirateMediator implements IMediator
   {
      
      public static const NAME:String = "discountpromotionsmodule.mvc.view.DiscountPromotionsMediator";
      
      private var _noteName:String;
      
      private var _noteBody:Object;
      
      private var _dataProxy:DataProxy;
      
      private var _serviceProxy:ServiceProxy;
      
      private var _timer:Timer;
      
      public function DiscountPromotionsMediator(param1:DiscountPromotionsComp)
      {
         super(NAME,param1);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData,MainData.getInstance().bagData,MainData.getInstance().groupData];
      }
      
      override public function onRegister() : void
      {
         this._dataProxy = facade.retrieveProxy(DataProxy.NAME) as DataProxy;
         this._serviceProxy = facade.retrieveProxy(ServiceProxy.NAME) as ServiceProxy;
         checkDataAvialable(function():void
         {
            sendNotification(NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_COMMON_READY);
         });
         this.comp.closeHander = this._close;
      }
      
      override public function onRemove() : void
      {
         this._killTimer();
         if(this.comp.sendComp)
         {
            this.comp.sendComp.removeEventListener(SendComp.EVENT_CONFIRM,this._eventConfirm);
         }
         if(this.comp.pageNav)
         {
            this.comp.pageNav.removeEventListener(PageNavigatorEvent.PAGE_CHANGE,this._pageChange);
         }
         this.comp.removeEventListener(MouseEvent.CLICK,this._compMouseEvent);
         super.onRemove();
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_READY,NoticeConst.DISCOUNT_PROMOTIONS_UPDATE];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         this._noteName = param1.getName();
         this._noteBody = param1.getBody();
         switch(this._noteName)
         {
            case NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_READY:
               this.comp.eventTime(this._dataProxy.dataVO.eventTime);
               this.comp.initPageList(this._dataProxy.dataVO.singlePageShowMax,this._dataProxy.dataVO.totalPages);
               this.comp.currentPageList(this._dataProxy.dataVO.goods,1);
               this.comp.sendComp.addEventListener(SendComp.EVENT_CONFIRM,this._eventConfirm);
               this.comp.pageNav.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this._pageChange);
               this.comp.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
               this._setTimer();
               break;
            case NoticeConst.DISCOUNT_PROMOTIONS_UPDATE:
               this.comp.updateGoodComp(this._noteBody as GoodVO);
         }
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         var _loc2_:Sprite = null;
         var _loc3_:Array = null;
         var _loc4_:String = null;
         var _loc5_:GoodVO = null;
         if(param1.target is Sprite && (param1.target as Sprite).buttonMode)
         {
            _loc2_ = param1.target as Sprite;
            _loc3_ = _loc2_.name.split(TextStyle.CHAR_UNDERLINE);
            switch(param1.type)
            {
               case MouseEvent.CLICK:
                  switch(_loc3_[0])
                  {
                     case DiscountPromotionsComp.BTN_RECHARGE:
                        sendNotification(NoticeConst.CHARGEGOLD_QUEST);
                        break;
                     case GoodComp.BTN_BUY:
                        _loc5_ = (_loc2_.parent as GoodComp).data;
                        _loc4_ = this._dataProxy.openSendCompCheck(_loc5_);
                        if(_loc4_)
                        {
                           sendNotification(NoticeConst.POP_TEXT_TIPS,{
                              "text":_loc4_,
                              "textFormat":TextFormatLib.format_0x00FF00_14px
                           });
                        }
                        else
                        {
                           this.comp.openSendComp(_loc5_,int(MainData.getInstance().bagData.userBag.numItems(700083)));
                        }
                  }
            }
         }
      }
      
      private function _eventConfirm(param1:Event) : void
      {
         var goodVO:GoodVO = null;
         var goodsNum:int = 0;
         var gold:Number = NaN;
         var event:Event = param1;
         goodVO = this.comp.sendComp.data;
         goodsNum = int(this.comp.sendComp.numInput.text);
         gold = Number(this.comp.sendComp.costLableValue.text);
         var tip:String = this._dataProxy.sendCompConfirmCheck(goodVO,goodsNum,gold);
         if(tip)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":tip,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            this.comp.sendComp.close();
         }
         else
         {
            this._confirmSwitchPOP(function():void
            {
               _serviceProxy.buy(goodVO.id,goodsNum,gold);
               comp.sendComp.close();
            },this.comp,SendComp.NAME,StringUtil.substitute("您确定要用 {0} 星辰之辉购买 {1} {2}",gold,goodsNum,goodVO.IItem.name),CloseNoticeFuncNode.NODE_DISCOUNT_PROMOTIONS);
         }
      }
      
      private function _pageChange(param1:PageNavigatorEvent) : void
      {
         this.comp.currentPageList(this._dataProxy.dataVO.goods,this.comp.pageNav.currentPage);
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
      
      private function _timerHandler(param1:TimerEvent) : void
      {
         this._timeRun();
      }
      
      private function _timeRun() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:GoodComp = null;
         var _loc1_:Number = Number(TimeManager.getInstance().getTime());
         if(this._dataProxy.dataVO.eventEndTime < _loc1_)
         {
            this.comp.close();
         }
         else
         {
            this.comp.eventEndTimeCD(TextStyle.formatTime(_loc1_,0,this._dataProxy.dataVO.eventEndTime,false,"",true).split(TextStyle.CHAR_COMMA));
         }
         var _loc4_:* = int(this.comp.list.length - 1);
         while(_loc4_ > -1)
         {
            _loc3_ = this.comp.list[_loc4_];
            if(_loc3_.visible)
            {
               if(_loc3_.data.endTime < _loc1_)
               {
                  this._dataProxy.delGoodVO(_loc3_.data.id);
                  _loc2_ = true;
               }
               else
               {
                  _loc3_.cd.text = TextStyle.formatTime(_loc1_,0,_loc3_.data.endTime,false,"",false,false);
               }
            }
            _loc4_--;
         }
         if(_loc2_)
         {
            this.comp.pageNav.totalPage = this._dataProxy.dataVO.totalPages;
            this.comp.currentPageList(this._dataProxy.dataVO.goods,this.comp.pageNav.currentPage);
         }
      }
      
      private function _setTimer() : void
      {
         if(this._timer == null)
         {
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
      
      private function _close() : void
      {
         this._serviceProxy.leave();
      }
      
      public function get comp() : DiscountPromotionsComp
      {
         return viewComponent as DiscountPromotionsComp;
      }
   }
}

