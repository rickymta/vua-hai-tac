package roulettewheelmodule.mvc.view
{
   import com.greensock.TweenLite;
   import com.greensock.easing.Cubic;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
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
   import roulettewheelmodule.mvc.model.DataProxy;
   import roulettewheelmodule.mvc.model.ServiceProxy;
   import roulettewheelmodule.mvc.model.vo.RewardVO;
   import roulettewheelmodule.mvc.view.components.BatchComp;
   import roulettewheelmodule.mvc.view.components.GoodsComp;
   import roulettewheelmodule.mvc.view.components.LogsComp;
   import roulettewheelmodule.mvc.view.components.RouletteWheelComp;
   import roulettewheelmodule.mvc.view.utils.GL;
   import util.TextStyle;
   
   public class RouletteWheelMediator extends PirateMediator implements IMediator
   {
      
      public static const NAME:String = "roulettewheelmodule.mvc.view.RouletteWheelMediator";
      
      private var _noteName:String;
      
      private var _noteBody:Object;
      
      private var _dataProxy:DataProxy;
      
      private var _serviceProxy:ServiceProxy;
      
      private var _tweenLite:TweenLite;
      
      public function RouletteWheelMediator(param1:RouletteWheelComp)
      {
         super(NAME,param1);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData,MainData.getInstance().groupData,MainData.getInstance().bagData];
      }
      
      override public function onRegister() : void
      {
         this._dataProxy = facade.retrieveProxy(DataProxy.NAME) as DataProxy;
         this._serviceProxy = facade.retrieveProxy(ServiceProxy.NAME) as ServiceProxy;
         checkDataAvialable(function():void
         {
            sendNotification(NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_COMMON_READY);
            facade.removeCommand(NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_COMMON_READY);
         });
      }
      
      override public function onRemove() : void
      {
         if(this._tweenLite)
         {
            this._tweenLite.kill();
            this._rewardEnd();
         }
         this.comp.removeEventListener(MouseEvent.CLICK,this._compMouseEvent);
         this.comp.batchComp.removeEventListener(MouseEvent.CLICK,this._compMouseEvent);
         this.comp.batchComp.input.removeEventListener(Event.CHANGE,this._changeNumHandler);
         this.comp.panReward.removeEventListener(MouseEvent.MOUSE_OVER,this._compMouseEvent);
         this.comp.panReward.removeEventListener(MouseEvent.MOUSE_OUT,this._compMouseEvent);
         super.onRemove();
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_READY,NoticeConst.ROULETTE_WHEEL_REWARD,NoticeConst.ROULETTE_WHEEL_LOG];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Number = NaN;
         this._noteName = param1.getName();
         this._noteBody = param1.getBody();
         switch(this._noteName)
         {
            case NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_READY:
               this._dataProxy.initAnimation(this.comp.panReward.numChildren);
               _loc2_ = 0;
               if(this._dataProxy.dataVO.lastRewardID)
               {
                  _loc2_ = this._dataProxy.dataVO.equalAngles[this._dataProxy.stopIndex(this._dataProxy.dataVO.lastRewardID)];
               }
               this.comp.initCompData(this._dataProxy.dataVO.eventTime,this._dataProxy.dataVO.exchangeGood[2],int(this._dataProxy.dataVO.exchangeGood[1]),this._dataProxy.dataVO.myLevelRewards,this._dataProxy.dataVO.info,this._dataProxy.dataVO.levelsRewardsPreview[this._dataProxy.dataVO.myLevelsIndex],_loc2_);
               this.comp.updateTimes(this._dataProxy.exchangeGoodTXT(),this._dataProxy.lastFreeTimesTXT(),this._dataProxy.lastGoldTimesTXT());
               this.comp.updateNext(this._dataProxy.dataVO.lastMultiple);
               this.comp.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
               this.comp.batchComp.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
               this.comp.batchComp.input.addEventListener(Event.CHANGE,this._changeNumHandler);
               this.comp.panReward.addEventListener(MouseEvent.MOUSE_OVER,this._compMouseEvent);
               this.comp.panReward.addEventListener(MouseEvent.MOUSE_OUT,this._compMouseEvent);
               break;
            case NoticeConst.ROULETTE_WHEEL_REWARD:
               if(this._dataProxy.dataVO.rewardType == 1)
               {
                  this._play(this._dataProxy.dataVO.equalAngles[this._dataProxy.stopIndex(this._dataProxy.dataVO.rewardOne.id)]);
               }
               else
               {
                  this._rewardEnd(true);
               }
               break;
            case NoticeConst.ROULETTE_WHEEL_LOG:
               PopUpCenter.addPopUp(LogsComp.NAME,new LogsComp(String(this._noteBody)),true,true);
         }
      }
      
      private function _rewardEnd(param1:Boolean = false) : void
      {
         PopUpCenter.addPopUp(GoodsComp.NAME,new GoodsComp(this._dataProxy.dataVO.rewardTXT,this._dataProxy.dataVO.rewardGoods),true,true);
         this.comp.updateNext(this._dataProxy.dataVO.lastMultiple);
         this.comp.updateTimes(this._dataProxy.exchangeGoodTXT(),this._dataProxy.lastFreeTimesTXT(),this._dataProxy.lastGoldTimesTXT());
         this.comp.luckBTNS(true);
         if(param1)
         {
            this.comp.pan.rotation = this._dataProxy.dataVO.equalAngles[this._dataProxy.stopIndex(this._dataProxy.dataVO.rewardOne.id)];
         }
      }
      
      private function _changeNumHandler(param1:Event) : void
      {
         this._dataProxy.check(int(this.comp.batchComp.input.text));
         this.comp.batchComp.update(this._dataProxy.dataVO.totalTimes,this._dataProxy.dataVO.freeTimes,this._dataProxy.dataVO.goodsTimes,this._dataProxy.dataVO.goldTimes,this._dataProxy.dataVO.needGoodsNum,this._dataProxy.dataVO.needGold,this._dataProxy.dataVO.exchangeGood[2]);
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         var tip:String = null;
         var num:int = 0;
         var btn:DisplayObject = null;
         var rewardVO:RewardVO = null;
         var point:Point = null;
         var event:MouseEvent = param1;
         if(event.target is DisplayObject)
         {
            btn = event.target as DisplayObject;
            switch(event.type)
            {
               case MouseEvent.CLICK:
                  switch(btn.name)
                  {
                     case RouletteWheelComp.BTN_LUCKY_LOG:
                        this._serviceProxy.luckyLog();
                        break;
                     case RouletteWheelComp.BTN_LUCKY:
                        tip = this._dataProxy.check(1);
                        if(tip)
                        {
                           sendNotification(NoticeConst.POP_TEXT_TIPS,{
                              "text":tip,
                              "textFormat":TextFormatLib.format_0x00FF00_14px
                           });
                        }
                        else if(this._dataProxy.dataVO.singleType == 0)
                        {
                           this.comp.luckBTNS(false);
                           this._serviceProxy.lucky(1);
                        }
                        else if(this._dataProxy.dataVO.singleType == 1)
                        {
                           PopUpCenter.confirmWin(StringUtil.substitute(GL.ROULETTEWHEEL_14,this._dataProxy.dataVO.needGoodsNum,"<font color=\'#4590f7\'>" + this._dataProxy.dataVO.exchangeGood[2] + "</font>",1),function():void
                           {
                              comp.luckBTNS(false);
                              _serviceProxy.lucky(1);
                           },null,0,true);
                        }
                        else if(this._dataProxy.dataVO.singleType == 2)
                        {
                           this._confirmSwitchPOP(function():void
                           {
                              comp.luckBTNS(false);
                              _serviceProxy.lucky(1);
                           },this.comp,NAME + this._dataProxy.dataVO.singleType,StringUtil.substitute(GL.ROULETTEWHEEL_13,this._dataProxy.dataVO.needGold,1),CloseNoticeFuncNode.NODE_ROULETTE_WHEEL);
                        }
                        break;
                     case RouletteWheelComp.BTN_LUCKY_BATCH:
                        tip = this._dataProxy.check(this._dataProxy.dataVO.batchMax);
                        if(this._dataProxy.dataVO.totalTimes)
                        {
                           this.comp.batchComp.update(this._dataProxy.dataVO.totalTimes,this._dataProxy.dataVO.freeTimes,this._dataProxy.dataVO.goodsTimes,this._dataProxy.dataVO.goldTimes,this._dataProxy.dataVO.needGoodsNum,this._dataProxy.dataVO.needGold,this._dataProxy.dataVO.exchangeGood[2]);
                           PopUpCenter.addPopUp(BatchComp.NAME,this.comp.batchComp,true,true);
                        }
                        else
                        {
                           sendNotification(NoticeConst.POP_TEXT_TIPS,{
                              "text":tip,
                              "textFormat":TextFormatLib.format_0x00FF00_14px
                           });
                        }
                        break;
                     case BatchComp.BTN_CONFIRM:
                        num = int(this.comp.batchComp.input.text);
                        this.comp.batchComp.update(this._dataProxy.dataVO.totalTimes,this._dataProxy.dataVO.freeTimes,this._dataProxy.dataVO.goodsTimes,this._dataProxy.dataVO.goldTimes,this._dataProxy.dataVO.needGoodsNum,this._dataProxy.dataVO.needGold,this._dataProxy.dataVO.exchangeGood[2]);
                        if(this._dataProxy.dataVO.lastFreeTimes < this._dataProxy.dataVO.totalTimes)
                        {
                           if(this._dataProxy.dataVO.goldTimes)
                           {
                              this._confirmSwitchPOP(function():void
                              {
                                 comp.luckBTNS(false);
                                 _serviceProxy.lucky(num);
                              },this.comp,NAME + "batchgold",this.comp.batchComp.tip.text,CloseNoticeFuncNode.NODE_ROULETTE_WHEEL);
                           }
                           else
                           {
                              PopUpCenter.confirmWin(this.comp.batchComp.tip.text,function():void
                              {
                                 comp.luckBTNS(false);
                                 _serviceProxy.lucky(num);
                              },null,0,true);
                           }
                        }
                        else
                        {
                           this.comp.luckBTNS(false);
                           this._serviceProxy.lucky(num);
                        }
                  }
                  break;
               case MouseEvent.MOUSE_OVER:
                  if(btn.parent == this.comp.panReward)
                  {
                     rewardVO = this._dataProxy.dataVO.myLevelRewards[this.comp.panReward.getChildIndex(btn)];
                     if(rewardVO)
                     {
                        point = btn.localToGlobal(new Point(0,0));
                        this.comp.updateTip(rewardVO.levelName,rewardVO.tip,point.x - this.comp.x,point.y - this.comp.y);
                     }
                  }
            }
         }
         if(Boolean(this.comp) && event.type != MouseEvent.MOUSE_OVER)
         {
            this.comp.updateTip();
         }
      }
      
      private function _play(param1:Number) : void
      {
         var onFinishTween:Function = null;
         var angle:Number = param1;
         onFinishTween = function():void
         {
            _tweenLite = null;
            if(Boolean(comp) && Boolean(_dataProxy))
            {
               _rewardEnd();
            }
         };
         var targetAngle:Number = this._dataProxy.dataVO.rounds * 360 + angle;
         this._tweenLite = TweenLite.to(this.comp.pan,3,{
            "rotation":targetAngle,
            "ease":Cubic.easeInOut,
            "onComplete":onFinishTween
         });
      }
      
      private function _confirmSwitchPOP(param1:Function, param2:Sprite, param3:String, param4:String, param5:int = 0, param6:Function = null) : void
      {
         var pop:ConfirmSwitchShowWindow = null;
         var dt:Array = null;
         var callback:Function = param1;
         var par:Sprite = param2;
         var unique:String = param3;
         var content:String = param4;
         var node:int = param5;
         var noCallback:Function = param6;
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
            pop = PopUpCenter.confirmSwitchShowWin(par,unique,content + TextStyle.CHAR_RETURN_WRAP,callback,noCallback,0,true);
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
      
      public function get comp() : RouletteWheelComp
      {
         return viewComponent as RouletteWheelComp;
      }
   }
}

