package game.modules.guildClub
{
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.modules.guildClub.proxy.GuildClubProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import util.time.ITimeManager;
   import util.time.TimeManager;
   
   public class FeastUtil
   {
      
      private static var _feastTime:Number;
      
      private static var _isInitTimer:Boolean;
      
      private static var _feastCountTimer:Timer = new Timer(0,0);
      
      public function FeastUtil()
      {
         super();
      }
      
      private static function timerComplete(param1:Event) : void
      {
         _feastTime = 0;
         _feastCountTimer.stop();
         AppFacade.instance.sendNotification(NoticeConst.GUILD_BANQUETREADY);
      }
      
      public static function get feastTime() : Number
      {
         return _feastTime;
      }
      
      private static function initTimer() : void
      {
         if(!_isInitTimer)
         {
            _isInitTimer = true;
            _feastCountTimer.addEventListener(TimerEvent.TIMER,timerComplete);
         }
      }
      
      public static function setFeastTime(param1:Number) : void
      {
         var _loc2_:Number = NaN;
         initTimer();
         _feastTime = TimeManager.setTimezoneOffset(param1 * 1000).time;
         _feastCountTimer.stop();
         if(_feastTime > 0)
         {
            _loc2_ = _feastTime + 5 * 60 * 1000 - TimeManager.getInstance().getTime();
            if(_loc2_ > 0)
            {
               _feastCountTimer.delay = _loc2_;
               _feastCountTimer.start();
            }
            else
            {
               _feastTime = 0;
            }
         }
         AppFacade.instance.sendNotification(NoticeConst.GUILD_BANQUETREADY);
      }
      
      public static function getConfigFeastTime(param1:Number) : Number
      {
         param1 *= 1000;
         var _loc2_:ITimeManager = TimeManager.getInstance();
         var _loc3_:Date = new Date(_loc2_.getYear(),_loc2_.getMonth(),_loc2_.getDate(),4,0,0);
         var _loc4_:Date = new Date();
         _loc4_.time = _loc3_.getTime() + 24 * 60 * 60 * 1000;
         if(param1 > _loc3_.time && param1 < _loc4_.time)
         {
            return param1;
         }
         return 0;
      }
      
      public static function isSetWillStart(param1:Number) : Boolean
      {
         if(isAlreadyFeast(param1) && TimeManager.getInstance().getTime() / 1000 < param1)
         {
            return true;
         }
         return false;
      }
      
      public static function isAlreadyFeast(param1:Number) : Boolean
      {
         param1 *= 1000;
         var _loc2_:ITimeManager = TimeManager.getInstance();
         var _loc3_:Date = new Date(_loc2_.getYear(),_loc2_.getMonth(),_loc2_.getDate(),4,0,0);
         if(_loc2_.getTime() < _loc3_.getTime())
         {
            _loc3_.time -= 24 * 60 * 60 * 1000;
         }
         var _loc4_:Date = new Date();
         _loc4_.time = _loc3_.getTime() + 24 * 60 * 60 * 1000;
         if(param1 > _loc3_.time && param1 < _loc4_.time)
         {
            return true;
         }
         return false;
      }
      
      public static function todayIsAlready(param1:Number) : Boolean
      {
         var _loc2_:Boolean = isAlreadyFeast(param1);
         GuildClubProxy.isAlready = _loc2_;
         return _loc2_;
      }
      
      public static function handlerDate(param1:Date) : void
      {
      }
   }
}

