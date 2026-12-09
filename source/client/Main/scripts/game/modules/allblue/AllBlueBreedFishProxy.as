package game.modules.allblue
{
   import flash.events.Event;
   import game.data.MainData;
   import game.modules.allblue.constConfig.AllBlueFishConst;
   import game.modules.allblue.dataVO.FishOrderData;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.utils.CountTimer;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.time.TimeManager;
   
   public class AllBlueBreedFishProxy extends Proxy
   {
      
      public static const NAME:String = "game.modules.allblue.AllBlueBreedFishProxy";
      
      private var _orderDataArr:Array = [];
      
      private var _orderTimerArr:Array = [];
      
      public function AllBlueBreedFishProxy(param1:Object = null)
      {
         var _loc3_:FishOrderData = null;
         var _loc4_:CountTimer = null;
         super(NAME,param1);
         var _loc2_:int = 0;
         while(_loc2_ < AllBlueFishConst.ORDER_MAX)
         {
            _loc3_ = new FishOrderData();
            this._orderDataArr.push(_loc3_);
            _loc4_ = new CountTimer();
            this._orderTimerArr.push(_loc4_);
            _loc4_.addEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.onCountTimerComplete);
            _loc2_++;
         }
      }
      
      private function onCountTimerComplete(param1:Event) : void
      {
         sendNotification(NoticeConst.SC_SHOW_FISH_MATURE);
      }
      
      private function setOrderListData() : void
      {
         var _loc3_:Object = null;
         var _loc4_:FishOrderData = null;
         var _loc5_:CountTimer = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc1_:Array = data.fishqueue;
         if(_loc1_ == null)
         {
            return;
         }
         var _loc2_:int = int(_loc1_.length);
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         while(_loc7_ < AllBlueFishConst.ORDER_MAX)
         {
            _loc3_ = _loc1_[_loc7_];
            _loc4_ = this._orderDataArr[_loc7_];
            _loc5_ = this._orderTimerArr[_loc7_];
            _loc5_.stop();
            if(_loc3_.qstatus == 0)
            {
               _loc4_.isOpen = false;
            }
            else
            {
               _loc4_.isOpen = true;
               _loc4_.status = _loc3_.fstatus;
               if(_loc3_.fstatus == AllBlueFishConst.ORDER_BREEDING)
               {
                  _loc4_.endTime = _loc3_.etime;
                  _loc8_ = TimeManager.getInstance().getTime() / 1000;
                  _loc9_ = _loc4_.endTime;
                  if(_loc9_ - _loc8_ > 0)
                  {
                     _loc5_.start(_loc9_ - _loc8_);
                  }
               }
               else if(_loc3_.fstatus == AllBlueFishConst.ORDER_MATURE)
               {
                  _loc6_++;
               }
            }
            _loc7_++;
         }
         if(_loc6_ > 0)
         {
            sendNotification(NoticeConst.SC_SHOW_FISH_MATURE);
         }
         else
         {
            sendNotification(NoticeConst.SC_HIDE_FISH_MATURE);
         }
      }
      
      public function stopAllTimer() : void
      {
         var _loc2_:CountTimer = null;
         var _loc1_:int = 0;
         while(_loc1_ < AllBlueFishConst.ORDER_MAX)
         {
            _loc2_ = this._orderTimerArr[_loc1_];
            _loc2_.stop();
            _loc1_++;
         }
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_WILL_FISH,this.onWilledBack);
      }
      
      public function getMyFishInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_WILL_FISH,this.onWilledBack);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GET_FISH_ORDER_INFO_TOWNIN,this.getOrderInfoBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_FISH_ORDER_INFO_TOWNIN,new SocketCallback(NetConst.RE_GET_FISH_ORDER_INFO_TOWNIN));
      }
      
      private function getOrderInfoBack(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GET_FISH_ORDER_INFO_TOWNIN,this.getOrderInfoBack);
         if(param1.data.ret == "ok")
         {
            setData(param1.data);
            this.setOrderListData();
         }
      }
      
      private function onWilledBack(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:FishOrderData = null;
         var _loc7_:CountTimer = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         if(param1.data.ret == "ok")
         {
            _loc2_ = param1.data.res;
            _loc3_ = int(_loc2_.uid);
            _loc4_ = MainData.getInstance().userData.uid;
            if(_loc3_ == _loc4_)
            {
               _loc5_ = int(_loc2_.queueId);
               _loc6_ = this._orderDataArr[_loc5_] as FishOrderData;
               _loc7_ = this._orderTimerArr[_loc5_] as CountTimer;
               _loc8_ = 1800;
               _loc6_.endTime -= _loc8_;
               _loc9_ = TimeManager.getInstance().getTime() / 1000;
               if(_loc6_.endTime - _loc9_ <= 0)
               {
                  sendNotification(NoticeConst.SC_SHOW_FISH_MATURE);
                  _loc7_.stop();
               }
               else
               {
                  _loc7_.start(_loc6_.endTime - _loc9_);
               }
            }
         }
      }
   }
}

