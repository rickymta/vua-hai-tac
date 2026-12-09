package game.data.gift
{
   import flash.events.TimerEvent;
   import flash.utils.Dictionary;
   import flash.utils.Timer;
   import game.data.BindableData;
   import game.manager.XmlManager;
   import game.net.NetConst;
   import mx.events.PropertyChangeEvent;
   import util.time.TimeManager;
   
   public class GiftGroupData extends BindableData
   {
      
      public var giftList:Dictionary;
      
      public var unregisterGiftList:Array;
      
      private var timer:Timer;
      
      private var _2132305664changeGift:Array;
      
      public function GiftGroupData()
      {
         super();
         this.giftList = new Dictionary();
         this.unregisterGiftList = [];
         this.timer = new Timer(5000);
         this.timer.addEventListener(TimerEvent.TIMER,this.changeTimerHandler);
      }
      
      private function changeTimerHandler(param1:TimerEvent) : void
      {
         var _loc4_:GiftData = null;
         var _loc5_:Number = NaN;
         var _loc2_:int = int(this.unregisterGiftList.length);
         if(_loc2_ > 0)
         {
            _loc5_ = TimeManager.getInstance().getTime();
            if(GiftData(this.unregisterGiftList[_loc2_ - 1]).start_time <= _loc5_)
            {
               _loc4_ = this.unregisterGiftList.pop();
               _loc4_.step = 1;
               _loc4_.begin_time = _loc5_;
               _loc4_.accumulate_time = (_loc5_ - _loc4_.start_time) / 1000;
               this.giftList[_loc4_.id] = _loc4_;
               this.changeGift = [_loc4_,_loc4_.id];
            }
         }
         var _loc3_:int = 0;
         for each(_loc4_ in this.giftList)
         {
            _loc3_++;
            if(TimeManager.getNormalDate(XmlManager.gift[_loc4_.id].@end_time) <= TimeManager.getInstance().getTime())
            {
               this.removeGift(_loc4_.id);
            }
         }
         if(_loc2_ == 0 && _loc3_ == 0)
         {
            this.timer.stop();
         }
      }
      
      public function removeGift(param1:int) : void
      {
         if(!this.giftList[param1])
         {
            return;
         }
         delete this.giftList[param1];
         this.changeGift = [null,param1];
      }
      
      public function getGiftByID(param1:int) : GiftData
      {
         return GiftData(this.giftList[param1]);
      }
      
      override public function get bindalbeProperties() : Array
      {
         return super.bindalbeProperties.concat("changeGift");
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_GET_GIFTINFO;
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         var _loc3_:String = null;
         var _loc4_:GiftData = null;
         var _loc5_:Number = NaN;
         var _loc6_:GiftData = null;
         var _loc2_:int = 0;
         for(_loc3_ in param1)
         {
            _loc4_ = new GiftData(param1[_loc3_]);
            this.giftList[_loc4_.id] = _loc4_;
            _loc2_++;
         }
         for(_loc3_ in XmlManager.gift)
         {
            if(!this.giftList[_loc3_])
            {
               _loc5_ = TimeManager.getNormalDate(String(XmlManager.gift[_loc3_].@start_time));
               _loc6_ = new GiftData({
                  "id":_loc3_,
                  "start_time":_loc5_
               });
               if(_loc5_ >= TimeManager.getInstance().getTime())
               {
                  this.unregisterGiftList.push(_loc6_);
               }
            }
         }
         this.unregisterGiftList = this.unregisterGiftList.sortOn("start_time");
         if(Boolean(this.unregisterGiftList.length) || Boolean(_loc2_))
         {
            this.timer.start();
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get changeGift() : Array
      {
         return this._2132305664changeGift;
      }
      
      public function set changeGift(param1:Array) : void
      {
         var _loc2_:Object = this._2132305664changeGift;
         if(_loc2_ !== param1)
         {
            this._2132305664changeGift = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"changeGift",_loc2_,param1));
            }
         }
      }
   }
}

