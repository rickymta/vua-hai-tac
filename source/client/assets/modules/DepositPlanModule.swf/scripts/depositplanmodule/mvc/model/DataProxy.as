package depositplanmodule.mvc.model
{
   import depositplanmodule.mvc.model.vo.DataVO;
   import depositplanmodule.mvc.model.vo.FundVO;
   import depositplanmodule.mvc.model.vo.HadFundVO;
   import depositplanmodule.mvc.view.utils.GL;
   import flash.events.TimerEvent;
   import flash.utils.Dictionary;
   import flash.utils.Timer;
   import game.Environment;
   import game.data.MainData;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.ModelUtilities;
   import util.TextStyle;
   import util.time.TimeManager;
   
   public class DataProxy extends Proxy implements IProxy
   {
      
      public static const NAME:String = "depositplanmodule.mvc.model.DataProxy";
      
      private var _dataVO:DataVO;
      
      private var _timer:Timer;
      
      public function DataProxy()
      {
         super(NAME);
      }
      
      override public function onRegister() : void
      {
         this._dataVO = new DataVO();
      }
      
      override public function onRemove() : void
      {
         this._killTimer();
         super.onRemove();
      }
      
      public function dataCommonReady() : void
      {
         this._xmlConfig();
      }
      
      private function _xmlConfig() : void
      {
         var _loc2_:XML = null;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc8_:* = 0;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:Array = null;
         var _loc12_:Array = null;
         var _loc13_:FundVO = null;
         var _loc14_:Array = null;
         var _loc1_:XMLList = XmlManager.layIn.children();
         var _loc3_:Number = Number(ModelUtilities.timeArrayToNumber(String(Environment.loadingParams.openDateTime).split("-")));
         var _loc7_:Number = Number(TimeManager.getInstance().getTime());
         _loc8_ = int(_loc1_.length() - 1);
         while(_loc8_ > -1)
         {
            _loc2_ = _loc1_[_loc8_];
            _loc4_ = Number(ModelUtilities.timeStringToNumber(String(_loc2_.@needOpenTime)));
            if(_loc3_ <= _loc4_)
            {
               _loc5_ = Number(ModelUtilities.timeStringToNumber(String(_loc2_.@startTime)));
               _loc6_ = Number(ModelUtilities.timeStringToNumber(String(_loc2_.@closeTime)));
               if(_loc7_ > _loc5_ && _loc7_ < _loc6_)
               {
                  this._dataVO.inEventTime = true;
                  break;
               }
            }
            _loc8_--;
         }
         if(this._dataVO.inEventTime)
         {
            _loc11_ = ModelUtilities.timeStringToArray(String(_loc2_.@startTime));
            _loc12_ = ModelUtilities.timeStringToArray(String(_loc2_.@closeTime));
            this._dataVO.eventTime = StringUtil.substitute(GL.TIME,_loc11_[0],_loc11_[1],_loc11_[2],_loc11_[3],_loc11_[4],_loc11_[5]) + TextStyle.CHAR_HYPHEN + StringUtil.substitute(GL.TIME,_loc12_[0],_loc12_[1],_loc12_[2],_loc12_[3],_loc12_[4],_loc12_[5]);
         }
         else
         {
            _loc8_ = int(_loc1_.length() - 1);
            while(_loc8_ > -1)
            {
               _loc2_ = _loc1_[_loc8_];
               _loc5_ = Number(ModelUtilities.timeStringToNumber(String(_loc2_.@startTime)));
               if(_loc5_ < _loc7_)
               {
                  break;
               }
               _loc8_--;
            }
            this._dataVO.eventTime = GL.EVENT_END;
         }
         this._dataVO.endTime = _loc6_;
         this._dataVO.eventFunds = Vector.<String>(String(_loc2_.@foundationId).split(TextStyle.CHAR_VERTICAL_BARS));
         this._dataVO.max = int(_loc2_.@maxNum);
         this._dataVO.purchasedTip = StringUtil.substitute(GL.HAD_FUND,"<font color=\'#FFFFFF\'>0/" + this._dataVO.max + "</font>");
         if(this._dataVO.funds == null)
         {
            this._dataVO.funds = new Dictionary();
            _loc1_ = XmlManager.foundation.children();
            _loc8_ = int(_loc1_.length() - 1);
            while(_loc8_ > -1)
            {
               _loc2_ = _loc1_[_loc8_];
               _loc13_ = new FundVO();
               _loc13_.id = int(_loc2_.@id);
               _loc13_.gold = Number(_loc2_.@gold);
               _loc13_.vip = int(_loc2_.@vip);
               if(MainData.getInstance().userData.vip < _loc13_.vip)
               {
                  _loc13_.vipNeedGoldTip = StringUtil.substitute(GL.TIP_BUY_VIP,_loc13_.vip);
               }
               _loc13_.vipInfo = "VIP" + _loc13_.vip + GL.CAN_BUY;
               _loc13_.name = String(_loc2_.@name);
               _loc13_.info = String(_loc2_.@info);
               _loc13_.returnAllGold = 0;
               _loc14_ = String(_loc2_.attribute("return")).split(TextStyle.CHAR_COMMA);
               _loc10_ = int(_loc14_.length);
               _loc13_.returnGold = new Vector.<Vector.<Number>>(_loc10_,true);
               _loc9_ = 0;
               while(_loc9_ < _loc10_)
               {
                  _loc13_.returnGold[_loc9_] = Vector.<Number>(String(_loc14_[_loc9_]).split(TextStyle.CHAR_VERTICAL_BARS));
                  _loc13_.returnAllGold += _loc13_.returnGold[_loc9_][1];
                  _loc9_++;
               }
               _loc13_.income = String(int(_loc13_.returnAllGold / _loc13_.gold * 100));
               this._dataVO.funds[String(_loc2_.@id)] = _loc13_;
               _loc8_--;
            }
         }
         sendNotification(NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_READY);
         (facade.retrieveProxy(ServiceProxy.NAME) as ServiceProxy).hadFunds();
         this._setTimer();
      }
      
      public function hadFunds(param1:Object) : void
      {
         var hadFundVO:HadFundVO = null;
         var order:Object = null;
         var key:String = null;
         var data:Object = param1;
         this._dataVO.purchased = 0;
         this._dataVO.hadFunds = new Vector.<HadFundVO>();
         for(key in data)
         {
            hadFundVO = new HadFundVO();
            order = data[key];
            hadFundVO.orderID = key;
            hadFundVO.fund = this._dataVO.funds[order.id];
            hadFundVO.num = order.num;
            this._dataVO.purchased += hadFundVO.num;
            hadFundVO.returned = order.reward - 1;
            hadFundVO.startTime = order.time * 1000;
            this._dataVO.hadFunds[this._dataVO.hadFunds.length] = hadFundVO;
            this._updateHadFund(this._dataVO.hadFunds.length - 1);
         }
         this._dataVO.hadFunds = this._dataVO.hadFunds.sort(function(param1:HadFundVO, param2:HadFundVO):Number
         {
            if(param1.fund.id < param2.fund.id)
            {
               return -1;
            }
            if(param1.fund.id > param2.fund.id)
            {
               return 1;
            }
            return 0;
         });
         this._dataVO.hadFunds = this._dataVO.hadFunds.sort(function(param1:HadFundVO, param2:HadFundVO):Number
         {
            if(param1.startTime < param2.startTime)
            {
               return -1;
            }
            if(param1.startTime > param2.startTime)
            {
               return 1;
            }
            return 0;
         });
         this._dataVO.hadFunds.fixed = true;
         this._dataVO.purchasedTip = StringUtil.substitute(GL.HAD_FUND,"<font color=\'#FFFFFF\'>" + this._dataVO.purchased + "/" + this._dataVO.max + "</font>");
         sendNotification(NoticeConst.DEPOSIT_PLAN_HAD_FUNDS);
      }
      
      private function _updateHadFund(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:Number = NaN;
         var _loc7_:int = 0;
         var _loc2_:HadFundVO = this._dataVO.hadFunds[param1];
         var _loc3_:Number = Number(TimeManager.getInstance().getTime());
         _loc2_.nextCanReturn = 0;
         _loc2_.nextCanReturnInfo = "0";
         _loc2_.nextReturnTime = 0;
         _loc2_.canReturns = new Vector.<int>();
         _loc2_.nowCanReturn = 0;
         _loc2_.returnedGold = 0;
         _loc5_ = int(_loc2_.fund.returnGold.length);
         _loc4_ = 0;
         while(_loc4_ < _loc5_)
         {
            _loc6_ = _loc2_.startTime + _loc2_.fund.returnGold[_loc4_][0] * 86400000;
            if(_loc3_ < _loc6_)
            {
               _loc2_.nextCanReturn = _loc2_.fund.returnGold[_loc4_][1] * _loc2_.num;
               if(_loc3_ > _loc2_.startTime)
               {
                  _loc7_ = int((_loc6_ - _loc3_) / 86400000);
                  if(_loc7_)
                  {
                     _loc2_.nextCanReturnInfo = _loc2_.nextCanReturn + "<font color=\'#FFB932\'>(" + StringUtil.substitute(GL.DAY_AFTER,_loc7_) + ")</font>";
                  }
                  else
                  {
                     _loc2_.nextCanReturnInfo = _loc2_.nextCanReturn + "<font color=\'#FFB932\'>(" + GL.TODAY + ")</font>";
                  }
               }
               _loc2_.nextReturnTime = _loc6_;
               break;
            }
            if(_loc4_ > _loc2_.returned)
            {
               _loc2_.canReturns[_loc2_.canReturns.length] = _loc4_;
               _loc2_.nowCanReturn += _loc2_.fund.returnGold[_loc4_][1] * _loc2_.num;
            }
            else
            {
               _loc2_.returnedGold += _loc2_.fund.returnGold[_loc4_][1] * _loc2_.num;
            }
            _loc4_++;
         }
      }
      
      public function openSendCheck(param1:FundVO) : String
      {
         var _loc2_:String = null;
         if(this._dataVO.purchased >= this._dataVO.max)
         {
            _loc2_ = GL.NUM_NOT_ENOUGH;
         }
         else if(param1.vipNeedGoldTip)
         {
            _loc2_ = param1.vipNeedGoldTip;
         }
         return _loc2_;
      }
      
      public function sendCheck(param1:Number) : String
      {
         var _loc2_:String = null;
         if(param1 > MainData.getInstance().userData.gold_num)
         {
            _loc2_ = GL.GOLD_NOT_ENOUGH;
         }
         return _loc2_;
      }
      
      private function _timerHandler(param1:TimerEvent) : void
      {
         this._timeRun();
      }
      
      private function _timeRun() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Number = NaN;
         var _loc3_:HadFundVO = null;
         var _loc4_:* = 0;
         if(Boolean(this._dataVO.hadFunds) && Boolean(this._dataVO.hadFunds.length))
         {
            _loc2_ = Number(TimeManager.getInstance().getTime());
            _loc4_ = int(this._dataVO.hadFunds.length - 1);
            while(_loc4_ > -1)
            {
               _loc3_ = this._dataVO.hadFunds[_loc4_];
               if(Boolean(_loc2_ > _loc3_.startTime) && Boolean(_loc3_.nextReturnTime) && _loc2_ > _loc3_.nextReturnTime)
               {
                  this._updateHadFund(_loc4_);
                  _loc1_ = true;
               }
               _loc4_--;
            }
            if(_loc1_)
            {
               if(this._dataVO.inEventTime)
               {
                  this._dataVO.inEventTime = false;
                  this._xmlConfig();
               }
               else
               {
                  sendNotification(NoticeConst.DEPOSIT_PLAN_HAD_FUNDS);
               }
               sendNotification(NoticeConst.DEPOSIT_PLAN_ENTER_BTN_EFFECT,true);
            }
         }
      }
      
      private function _setTimer() : void
      {
         if(this._timer == null)
         {
            this._timer = new Timer(1000);
            this._timer.addEventListener(TimerEvent.TIMER,this._timerHandler);
            this._timer.start();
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
      
      public function get dataVO() : DataVO
      {
         return this._dataVO;
      }
   }
}

