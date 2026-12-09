package game.data.group
{
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.Environment;
   import game.data.MainData;
   import game.rooms.RoomsLib;
   import game.rooms.framework.rooms.TrainRoom;
   import game.rooms.framework.templates.Template_TrainRoom;
   import game.xmlParsers.holiday.HolidayActivityManager;
   import util.time.TimeManager;
   
   public class TrainingHeroData extends EventDispatcher
   {
      
      private var _heroData:HeroDetailData;
      
      private var _id:int;
      
      private var _train_start_time:int;
      
      private var _train_mode:Number;
      
      private var _train_last_time:int;
      
      private var _train_end_time:int;
      
      private var _timer:Timer;
      
      public function TrainingHeroData(param1:Object)
      {
         var _loc2_:* = undefined;
         super();
         this._timer = new Timer(1000);
         this._timer.addEventListener(TimerEvent.TIMER,this.timerChange_Handler);
         for(_loc2_ in param1)
         {
            this[_loc2_] = param1[_loc2_];
         }
         this._heroData = MainData.getInstance().groupData.getHeroDataByHeroID(this._id);
      }
      
      private function timerChange_Handler(param1:TimerEvent) : void
      {
         var _loc4_:TrainRoom = null;
         var _loc5_:Number = NaN;
         if(!this._heroData)
         {
            return;
         }
         if(this.isTrainOver())
         {
            this.train_end_time = 0;
            dispatchEvent(new Event("HeroTrainOver"));
         }
         if(this._heroData.level >= MainData.getInstance().groupData.roleModle.level)
         {
            return;
         }
         var _loc2_:int = int(TimeManager.getInstance().getTime() / 1000) - this._train_end_time;
         var _loc3_:int = Environment.HERO_TRAIN_GAP;
         if(_loc2_ % _loc3_ == 0)
         {
            _loc4_ = MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.TRAIN_ROOM) as TrainRoom;
            _loc5_ = Template_TrainRoom(_loc4_.templete).train_param * _loc4_.level * this.train_mode;
            if(HolidayActivityManager.getInstance().isActive() > 0)
            {
               _loc5_ += Math.ceil(_loc5_ * HolidayActivityManager.getInstance().getActiveHoliday().xunlian / 10000);
            }
            this._heroData.exp += _loc5_;
         }
      }
      
      public function get heroData() : HeroDetailData
      {
         return this._heroData;
      }
      
      public function set heroData(param1:HeroDetailData) : void
      {
         this._heroData = param1;
      }
      
      public function get train_start_time() : int
      {
         return this._train_start_time;
      }
      
      public function set train_start_time(param1:int) : void
      {
         var _loc2_:Date = null;
         if(param1 != 0)
         {
            _loc2_ = TimeManager.setTimezoneOffset(param1 * 1000);
            this._train_start_time = _loc2_.time / 1000;
         }
         else
         {
            this._train_start_time = 0;
         }
      }
      
      public function get train_mode() : Number
      {
         return this._train_mode;
      }
      
      public function set train_mode(param1:Number) : void
      {
         this._train_mode = param1;
      }
      
      public function get train_last_time() : int
      {
         return this._train_last_time;
      }
      
      public function set train_last_time(param1:int) : void
      {
         this._train_last_time = param1;
      }
      
      public function get id() : int
      {
         return this._id;
      }
      
      public function set id(param1:int) : void
      {
         this._id = param1;
      }
      
      public function get train_end_time() : int
      {
         return this._train_end_time;
      }
      
      public function set train_end_time(param1:int) : void
      {
         var _loc2_:Date = TimeManager.setTimezoneOffset(param1 * 1000);
         this._train_end_time = _loc2_.time / 1000;
         if(this._train_end_time > TimeManager.getInstance().getTime() / 1000)
         {
            this._timer.reset();
            this._timer.start();
         }
         else
         {
            this._timer.stop();
         }
      }
      
      public function updateTrainHeroModel(param1:int) : void
      {
      }
      
      public function isTrainOver() : Boolean
      {
         return Boolean(int(TimeManager.getInstance().getTime() / 1000) > this._train_end_time);
      }
      
      public function getTrainOverHeroGetExp() : int
      {
         var _loc1_:TrainRoom = MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.TRAIN_ROOM) as TrainRoom;
         var _loc2_:Template_TrainRoom = _loc1_.templete as Template_TrainRoom;
         return this._train_last_time / 60 * _loc2_.train_param * _loc1_.level * this.train_mode;
      }
      
      public function getCurTrainModelName() : String
      {
         var _loc1_:TrainRoom = MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.TRAIN_ROOM) as TrainRoom;
         return _loc1_.getTrainModelNameByModel(_loc1_.getTrainModelByTrainRate(this.train_mode));
      }
      
      public function delEvent() : void
      {
         this._timer.stop();
         this._timer.removeEventListener(TimerEvent.TIMER,this.timerChange_Handler);
         this._timer = null;
      }
   }
}

