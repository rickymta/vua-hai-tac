package luckylotterymodule.mvc.view
{
   import com.greensock.TweenLite;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.Timer;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.groupwar.GroupWarData;
   import game.mvc.NoticeConst;
   import luckylotterymodule.mvc.model.DataProxy;
   import luckylotterymodule.mvc.model.ServiceProxy;
   import luckylotterymodule.mvc.model.vo.GridVO;
   import luckylotterymodule.mvc.view.components.BatchComp;
   import luckylotterymodule.mvc.view.components.LuckyLotteryComp;
   import luckylotterymodule.mvc.view.utils.GL;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.SwitchButton;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mmo.ui.event.ButtonEvent;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import util.TextStyle;
   
   public class LuckyLotteryMediator extends PirateMediator implements IMediator
   {
      
      public static const NAME:String = "luckylotterymodule.mvc.view.LuckyLotteryMediator";
      
      private var _noteName:String;
      
      private var _noteBody:Object;
      
      private var _dataProxy:DataProxy;
      
      private var _serviceProxy:ServiceProxy;
      
      private var _timer:Timer;
      
      public function LuckyLotteryMediator(param1:LuckyLotteryComp)
      {
         var viewComponent:LuckyLotteryComp = param1;
         super(NAME,viewComponent);
         this._dataProxy = facade.retrieveProxy(DataProxy.NAME) as DataProxy;
         this._serviceProxy = facade.retrieveProxy(ServiceProxy.NAME) as ServiceProxy;
         checkDataAvialable(function():void
         {
            sendNotification(NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_COMMON_READY);
         });
      }
      
      override public function onRemove() : void
      {
         if(this._timer)
         {
            if(this._timer.running)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":this._dataProxy.dataVO.rewardContent.replace("\r\n","\n"),
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
               this._dataProxy.dataVO.rewardContent = null;
            }
            this._timer.reset();
            this._timer.removeEventListener(TimerEvent.TIMER,this._timerHandler);
            this._timer = null;
         }
         if(Boolean(this.comp.batchComp) && Boolean(this.comp.batchComp.hasEventListener(MouseEvent.CLICK)))
         {
            this.comp.batchComp.removeEventListener(MouseEvent.CLICK,this._compMouseEvent);
         }
         this.comp.removeEventListener(MouseEvent.CLICK,this._compMouseEvent);
         super.onRemove();
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_READY,NoticeConst.LUCKY_LOTTERY_UPDATA,NoticeConst.LUCKY_LOTTERY_REWARDS_CLOSE];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         this._noteName = param1.getName();
         this._noteBody = param1.getBody();
         switch(this._noteName)
         {
            case NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_READY:
               this.comp.setTimes(String(this._dataProxy.dataVO.freeRemainingTimes),String(this._dataProxy.dataVO.goldRemainingTimes));
               this.comp.info(this._dataProxy.dataVO.eventTime,StringUtil.substitute(GL.INFO_1,this._dataProxy.dataVO.levelLimit,this._dataProxy.dataVO.firstRewardFreeTimes));
               this.comp.initGrids(this._dataProxy.dataVO.outGrids,this._dataProxy.dataVO.innerGrids,this._dataProxy.dataVO.inner);
               this.comp.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
               break;
            case NoticeConst.LUCKY_LOTTERY_UPDATA:
               this.comp.setTimes(String(this._dataProxy.dataVO.freeRemainingTimes),String(this._dataProxy.dataVO.goldRemainingTimes));
               if(this._dataProxy.dataVO.playGrid)
               {
                  this._playHighlight();
               }
               else
               {
                  this._reward();
               }
               break;
            case NoticeConst.LUCKY_LOTTERY_REWARDS_CLOSE:
               this.comp.setHighlight(this._dataProxy.dataVO.outGrids[0].coordinate,this._dataProxy.dataVO.innerGrids[0].coordinate,this._dataProxy.dataVO.inner);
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
                     case LuckyLotteryComp.BTN_LUCKY:
                        tip = this._dataProxy.luckyCheck(1,this._dataProxy.dataVO.singleGold,false);
                        if(tip)
                        {
                           sendNotification(NoticeConst.POP_TEXT_TIPS,{
                              "text":tip,
                              "textFormat":TextFormatLib.format_0x00FF00_14px
                           });
                        }
                        else if(this._dataProxy.dataVO.freeRemainingTimes)
                        {
                           this._serviceProxy.play();
                           this.comp.btnBox.mouseChildren = false;
                        }
                        else
                        {
                           this._confirmSwitchPOP(function():void
                           {
                              _serviceProxy.play();
                              comp.btnBox.mouseChildren = false;
                           },this.comp,NoticeConst.LUCKY_LOTTERY_UPDATA,StringUtil.substitute(GL.TIP_CONFIRM,this._dataProxy.dataVO.singleGold,"1"));
                        }
                        this.comp.resetLucky(this._dataProxy.dataVO.outGrids[0].coordinate,this._dataProxy.dataVO.innerGrids[0].coordinate,this._dataProxy.dataVO.inner);
                        break;
                     case LuckyLotteryComp.BTN_LUCKY_BATCH:
                        tip = this._dataProxy.luckyCheck(1,this._dataProxy.dataVO.singleGold,true);
                        if(tip)
                        {
                           sendNotification(NoticeConst.POP_TEXT_TIPS,{
                              "text":tip,
                              "textFormat":TextFormatLib.format_0x00FF00_14px
                           });
                        }
                        else
                        {
                           this.comp.openBatchComp(this._dataProxy.dataVO.batch,this._dataProxy.dataVO.singleGold,this._dataProxy.dataVO.freeRemainingTimes,this._dataProxy.dataVO.goldRemainingTimes);
                           if(!this.comp.batchComp.hasEventListener(MouseEvent.CLICK))
                           {
                              this.comp.batchComp.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
                           }
                        }
                        this.comp.resetLucky(this._dataProxy.dataVO.outGrids[0].coordinate,this._dataProxy.dataVO.innerGrids[0].coordinate,this._dataProxy.dataVO.inner);
                        break;
                     case BatchComp.BTN_OPTION_BATCH_COMP:
                        this.comp.batchComp.update(btn as Button,data[1]);
                        break;
                     case BatchComp.BTN_CONFIRM_BATCH_COMP:
                        num = int(this.comp.batchComp.input.text);
                        tip = this._dataProxy.luckyCheck(num,this.comp.batchComp.goldSpend,true);
                        if(tip)
                        {
                           sendNotification(NoticeConst.POP_TEXT_TIPS,{
                              "text":tip,
                              "textFormat":TextFormatLib.format_0x00FF00_14px
                           });
                        }
                        else if(this.comp.batchComp.goldSpend)
                        {
                           this._confirmSwitchPOP(function():void
                           {
                              comp.btnBox.mouseChildren = false;
                              _serviceProxy.showHand(comp.batchComp.goldSpend,num);
                              comp.batchComp.update();
                              comp.batchComp.close();
                           },this.comp,NoticeConst.LUCKY_LOTTERY_UPDATA,StringUtil.substitute(GL.TIP_CONFIRM,this.comp.batchComp.goldSpend,String(num)));
                        }
                        else
                        {
                           this.comp.btnBox.mouseChildren = false;
                           this._serviceProxy.showHand(this.comp.batchComp.goldSpend,num);
                           this.comp.batchComp.update();
                           this.comp.batchComp.close();
                        }
                        break;
                     case BatchComp.BTN_CANCEL_BATCH_COMP:
                        this.comp.batchComp.update();
                        this.comp.batchComp.close();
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
      
      private function _reward() : void
      {
         this.comp.btnBox.mouseChildren = true;
      }
      
      private function _playHighlight() : void
      {
         this._timer = new Timer(0,this._dataProxy.dataVO.playGridNum);
         this._timer.addEventListener(TimerEvent.TIMER,this._timerHandler);
         this._timer.start();
      }
      
      private function _timerHandler(param1:TimerEvent) : void
      {
         var base:int;
         var _removeTC:Function;
         var event:TimerEvent = param1;
         var timer:Timer = event.target as Timer;
         var currentGrid:int = (timer.currentCount - 1) % this._dataProxy.dataVO.playGrid.length;
         var gridVO:GridVO = this._dataProxy.dataVO.playGrid[currentGrid];
         var startAverageGridNum:int = int(this._dataProxy.dataVO.playGridNum / 4);
         var endAverageGridNum:int = startAverageGridNum * 3;
         var coefficient:int = 8;
         if(this._dataProxy.dataVO.playType)
         {
            coefficient = 6;
         }
         else
         {
            coefficient = 2;
         }
         base = coefficient * startAverageGridNum;
         if(timer.currentCount < startAverageGridNum)
         {
            timer.delay = base * 6 - coefficient * timer.currentCount * 4;
         }
         else if(timer.currentCount > endAverageGridNum)
         {
            timer.delay = base + coefficient * (timer.currentCount - endAverageGridNum) * 4;
            if(timer.currentCount == this._dataProxy.dataVO.playGridNum)
            {
               timer.reset();
               timer.removeEventListener(TimerEvent.TIMER,this._timerHandler);
            }
         }
         else
         {
            timer.delay = base;
         }
         this.comp.highlight[this._dataProxy.dataVO.playType].x = gridVO.coordinate.x;
         this.comp.highlight[this._dataProxy.dataVO.playType].y = gridVO.coordinate.y;
         if(!timer.running)
         {
            _removeTC = function():void
            {
               comp.btnBox.mouseChildren = true;
               comp.removeChild(comp.highlightEnd);
               var _loc1_:Point = new Point(comp.x + comp.rewardSlot.parent.x - 40,comp.y + comp.rewardSlot.parent.y - 22);
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":_dataProxy.dataVO.rewardContent.replace("\r\n","\n"),
                  "textFormat":TextFormatLib.format_0x00FF00_14px,
                  "point":_loc1_
               });
               _dataProxy.dataVO.rewardContent = null;
            };
            this.comp.setSingleReward(gridVO.reward);
            this.comp.addHighlightLoop();
            this.comp.addHighlightEnd(gridVO.coordinate.x + 35,gridVO.coordinate.y + 35);
            TweenLite.to(this.comp.highlightEnd,this.comp.highlightEnd.totalFrames / Core.stg.frameRate,{
               "frame":this.comp.highlightEnd.totalFrames,
               "onComplete":_removeTC
            });
         }
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData,MainData.getInstance().groupData];
      }
      
      public function get comp() : LuckyLotteryComp
      {
         return viewComponent as LuckyLotteryComp;
      }
   }
}

